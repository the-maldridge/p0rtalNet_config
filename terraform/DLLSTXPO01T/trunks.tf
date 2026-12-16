resource "ios_card_type" "wic0" {
  type    = "t1"
  slot    = 0
  subslot = 0
}

resource "ios_card_type" "wic1" {
  type    = "t1"
  slot    = 0
  subslot = 1
}

resource "ios_card_type" "wic2" {
  type    = "t1"
  slot    = 0
  subslot = 2
}

# No select: the router runs on its own clock.
resource "ios_network_clock" "this" {
  participate = ["slot 1", "wic 0", "wic 1", "wic 2", "wic 3", "aim 0"]
}

resource "ios_isdn_switch_type" "this" {
  switch_type = "primary-5ess"
}

# Changing the timeslots of a controller makes its PRI anew: only what is
# written here comes back.
resource "ios_controller_t1" "carrier" {
  controller          = "0/0/0"
  description         = "T1 to DLLSTXRN01DS0"
  cablelength         = "short 110"
  pri_group_timeslots = "1-24"

  depends_on = [ios_card_type.wic0, ios_network_clock.this]
}

resource "ios_controller_t1" "tandem" {
  controller          = "0/0/1"
  description         = "T1 Tie to SneakyNet Tandem"
  clock_source        = "internal"
  cablelength         = "short 110"
  pri_group_timeslots = "1-4,24"

  depends_on = [ios_card_type.wic0, ios_network_clock.this]
}

resource "ios_controller_t1" "wic1" {
  controller  = "0/1/0"
  cablelength = "long 0db"

  depends_on = [ios_card_type.wic1]
}

resource "ios_controller_t1" "wic2" {
  controller  = "0/2/0"
  cablelength = "long 0db"

  depends_on = [ios_card_type.wic2]
}

resource "ios_controller_t1" "wic3" {
  controller = "0/3/0"
}

resource "ios_isdn_interface" "carrier" {
  interface        = "Serial${ios_controller_t1.carrier.controller}:23"
  description      = "PRI to DLLSTXRN01DS0"
  switch_type      = "primary-ni"
  protocol_emulate = "network"
  incoming_voice   = "voice"
  calling_name     = true
  negotiate_bchan  = true
  cdp              = false

  depends_on = [ios_isdn_switch_type.this]
}

resource "ios_isdn_interface" "tandem" {
  interface        = "Serial${ios_controller_t1.tandem.controller}:23"
  switch_type      = "primary-ni"
  protocol_emulate = "network"
  incoming_voice   = "voice"
  calling_name     = false
  negotiate_bchan  = false
  cdp              = false

  depends_on = [ios_isdn_switch_type.this]
}

resource "ios_voice_port" "carrier" {
  port = "${ios_controller_t1.carrier.controller}:23"

  depends_on = [ios_isdn_interface.carrier]
}

resource "ios_voice_port" "tandem" {
  port = "${ios_controller_t1.tandem.controller}:23"

  depends_on = [ios_isdn_interface.tandem]
}
