locals {
  # In OpenSSH format; the provider turns them into what the router keeps.
  ssh_keys = {
    theGibson = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQC9KC4FQ9SR0LOiZPAeNbiW2bpWHUdACkfMkmZoyuSGRdNazMwOFu3X5UR08if7uVIwbQItMDauxEP8H2zq/ChcOl5ZDbPO9EhIFZmnRCGHB2YtaMeT+w43zbLrnA9FC3Z3wNsNvqzerwaF2nmb1RNaJzLdzEj6dx+rqnPfk2FZj3v0Lgl+A2UAqK0W+uK+l/sS0vMTlWVdTKZuOgmu1nLt3ljeFVYOqWcaeqN+oIOargVA+4yas+N1YTAtNp6ShLqhIaNQS03kXSqHROFT6u5U4Aub7ryQPVyYasriW8dvxWQ41FZ26GcBPL1isMq348Ljgk7W5enGaDc7Xpmy8OMR maldridge@theGibson"
    deepblue  = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCVWhY4BxUVQ1V0xlOTOvVC8nGvZNvjmX4hm2vXWDDuP5ZrULUecc9AZJbnXBeum5eO35STwJfGrHu+g9ffahLNK4zWlyTA1761ZeQn3RKUL8j5ic+d5GAuRzP8/9qb0keRpA8Kp4UAX/CI3604xb4pVXuIVEAYyn1ELXPl/wxk7/His43vbBx63n5F/82AFC6NnTkZINQCc/vDG8WBoxaqLNtxkAJ5WU+yOuuzkg2qEhGsabIvVWA2tnPNNQlNB8ZiNt/ZDYnZ4PcOS05rhUxrjIhNbtfNZYCtMicYupUnmCOGoWnWS/TKh9U9F2ymfiM3M3KlWRyIugVde5HcH4AB maldridge@deepblue"
  }
}

resource "ios_ssh_pubkey" "maldridge" {
  for_each = local.ssh_keys

  username   = ios_user.maldridge.name
  public_key = each.value
}
