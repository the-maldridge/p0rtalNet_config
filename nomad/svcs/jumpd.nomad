job "jumpd" {
  type = "service"

  datacenters = ["CONTROL"]
  region      = "debon"
  namespace   = "default"

  group "jumpd" {
    count = 1

    network {
      mode     = "cni/dmz"
      hostname = "p0rtalNet-bastion"

      # The router's DHCP lease, and with it the inbound SSH port
      # forward, is keyed on this address.
      cni {
        args = {
          IgnoreUnknown = "true"
          MAC           = "02:00:00:01:00:01"
        }
      }

      dns {
        servers = ["192.168.21.1"]
      }
    }

    # Holds the host key, which clients remember.
    volume "jumpd_data" {
      type      = "host"
      source    = "jumpd_data"
      read_only = false
    }

    restart {
      attempts = 3
      interval = "10m"
      delay    = "15s"
      mode     = "delay"
    }

    task "app" {
      driver = "docker"

      config {
        image = "ghcr.io/the-maldridge/jumpd:v0.1.0"
        args  = ["-config", "/local/jumpd.yml"]
      }

      volume_mount {
        volume      = "jumpd_data"
        destination = "/var/lib/jumpd"
      }

      # A limit also bounds what a known leak in the SSH library can
      # consume before the task is restarted.
      resources {
        cpu    = 200
        memory = 256
      }

      # Destinations are matched as typed, before name resolution.  The
      # router only lets the DMZ reach the management and residential
      # networks.
      template {
        data = yamlencode({
          destinations = {
            workstations = [
              "theGibson.dal.michaelwashere.net:22",
            ]
          }
          users = {
            maldridge = {
              keys = [
                "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQC9KC4FQ9SR0LOiZPAeNbiW2bpWHUdACkfMkmZoyuSGRdNazMwOFu3X5UR08if7uVIwbQItMDauxEP8H2zq/ChcOl5ZDbPO9EhIFZmnRCGHB2YtaMeT+w43zbLrnA9FC3Z3wNsNvqzerwaF2nmb1RNaJzLdzEj6dx+rqnPfk2FZj3v0Lgl+A2UAqK0W+uK+l/sS0vMTlWVdTKZuOgmu1nLt3ljeFVYOqWcaeqN+oIOargVA+4yas+N1YTAtNp6ShLqhIaNQS03kXSqHROFT6u5U4Aub7ryQPVyYasriW8dvxWQ41FZ26GcBPL1isMq348Ljgk7W5enGaDc7Xpmy8OMR maldridge@theGibson maldridge@theGibson",
                "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCVWhY4BxUVQ1V0xlOTOvVC8nGvZNvjmX4hm2vXWDDuP5ZrULUecc9AZJbnXBeum5eO35STwJfGrHu+g9ffahLNK4zWlyTA1761ZeQn3RKUL8j5ic+d5GAuRzP8/9qb0keRpA8Kp4UAX/CI3604xb4pVXuIVEAYyn1ELXPl/wxk7/His43vbBx63n5F/82AFC6NnTkZINQCc/vDG8WBoxaqLNtxkAJ5WU+yOuuzkg2qEhGsabIvVWA2tnPNNQlNB8ZiNt/ZDYnZ4PcOS05rhUxrjIhNbtfNZYCtMicYupUnmCOGoWnWS/TKh9U9F2ymfiM3M3KlWRyIugVde5HcH4AB maldridge@deepblue maldridge@deepblue",
              ]
              destinations = ["workstations"]
            }
          }
        })
        destination = "local/jumpd.yml"
      }
    }
  }
}
