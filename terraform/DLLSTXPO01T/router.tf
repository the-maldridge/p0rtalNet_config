# DLLSTXPO01T: Cisco 2821, IOS 15.1(4)M12a, written from its running
# config of 2026-12-15 so that the first plan changes nothing.
#
# Not covered here:
#   - the password of the local user, which is only on the router
#   - the unused analog voice ports (1/1/*, 2/0/*): they have no settings
#   - ip cef, ip source-route, multilink, dot11 syslog, voice-card,
#     mgcp profile, gatekeeper, license, redundancy, control-plane,
#     isdn encapsulation and `no cdp enable` of the PRIs (defaults),
#     line aux 0

locals {
  # GigabitEthernet0/0 takes its address from DHCP: this is the one it had
  # on 2026-12-15 (see ~/.ssh/config).
  address = "192.168.20.4"
}

resource "ios_hostname" "this" {
  hostname = "DLLSTXPO01T"
}

resource "ios_interface" "mgmt" {
  interface    = "GigabitEthernet0/0"
  ipv4_address = "dhcp"
  duplex       = "auto"
  speed        = "auto"
}

resource "ios_interface" "unused" {
  interface    = "GigabitEthernet0/1"
  ipv4_address = "none"
  shutdown     = true
  duplex       = "auto"
  speed        = "auto"
}

resource "ios_management_services" "this" {
  ssh_version                = 2
  ssh_timeout                = 60
  ssh_authentication_retries = 2
  scp_server                 = true
  http_server                = false
  https_server               = false
}

# `secret 5`: only the router has the hash, so secret_hash stays unset.
resource "ios_user" "maldridge" {
  name      = "maldridge"
  privilege = 15
}

resource "ios_services" "this" {
  password_encryption = true
  timestamps_log      = "datetime msec"
  timestamps_debug    = "datetime msec"
}

resource "ios_scheduler" "this" {
  interrupt_time = 20000
  process_time   = 1000
}

resource "ios_pki_token" "default" {
  token           = "default"
  removal_timeout = 0
}
