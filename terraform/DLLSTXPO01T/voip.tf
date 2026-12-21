resource "ios_voice_service_voip" "this" {
  fax_protocol = "none"
}

resource "ios_voice_class_codec" "trunk" {
  tag = 10
  preferences = {
    1 = "clear-channel"
    2 = "g711ulaw"
  }
}

resource "ios_voice_translation_rule" "strip3" {
  tag = 201
  rules = {
    1 = "/^.../ //"
  }
}

resource "ios_voice_translation_rule" "strip6" {
  tag = 202
  rules = {
    1 = "/^....../ //"
  }
}

resource "ios_voice_translation_profile" "outbound_4d" {
  name   = "scdp_outbound_4d"
  called = ios_voice_translation_rule.strip3.tag
}

resource "ios_voice_translation_profile" "outbound_4d_only" {
  name   = "scdp_outbound_4d_only"
  called = ios_voice_translation_rule.strip6.tag
}

resource "ios_application_service" "coldline" {
  name = "coldline"
  url  = "flash:/apps/coldline.tcl"
  paramspaces = {
    english = {
      index    = "1"
      location = "flash:/media/en/"
    }
  }
}

resource "ios_application_service" "anac" {
  name = "anac"
  url  = "flash:/apps/anac.tcl"
  paramspaces = {
    english = {
      index    = "1"
      location = "flash:/media/en/"
    }
  }
}

resource "ios_application_service" "catfacts" {
  name = "catfacts"
  url  = "flash:/apps/catfacts.tcl"
}

resource "ios_voice_port" "fxs0" {
  port               = "1/0/0"
  output_attenuation = 0
}

resource "ios_voice_port" "fxs1" {
  port               = "1/0/1"
  output_attenuation = 0
}

resource "ios_dial_peer_pots" "fxs0" {
  tag                 = 3000
  destination_pattern = "3000"
  port                = ios_voice_port.fxs0.port
}

resource "ios_dial_peer_pots" "fxs1" {
  tag                 = 3001
  destination_pattern = "3001"
  port                = ios_voice_port.fxs1.port
}

resource "ios_dial_peer_pots" "carrier" {
  tag                 = 1000
  destination_pattern = "1..."
  port                = ios_voice_port.carrier.port
  forward_digits      = "all"
}

resource "ios_dial_peer_pots" "tandem_2" {
  tag                 = 2000
  destination_pattern = "2..."
  port                = ios_voice_port.tandem.port
  forward_digits      = "all"
}

resource "ios_dial_peer_pots" "tandem_7" {
  tag                 = 7000
  destination_pattern = "7..."
  port                = ios_voice_port.tandem.port
  forward_digits      = "all"
}

resource "ios_dial_peer_voip" "trmgel_east" {
  tag                          = 1222000
  description                  = "SCDP-INT-H323: PRIMARY TRUNK TRMGEL-EAST"
  translation_profile_outgoing = ios_voice_translation_profile.outbound_4d.name
  huntstop                     = true
  destination_pattern          = "222......."
  session_target               = "ipv4:172.27.127.17"
  voice_class_codec            = ios_voice_class_codec.trunk.tag
}

resource "ios_dial_peer_voip" "gewt" {
  tag                          = 1222415
  description                  = "SDCP-INT-H323: PRIMARY TRUNK GEWT"
  translation_profile_outgoing = ios_voice_translation_profile.outbound_4d_only.name
  huntstop                     = true
  destination_pattern          = "222415...."
  session_target               = "ipv4:10.12.30.1"
  voice_class_codec            = ios_voice_class_codec.trunk.tag
}

resource "ios_dial_peer_voip" "anac" {
  tag                 = 3999
  outbound_service    = ios_application_service.anac.name
  destination_pattern = "3999"
  session_target      = "loopback:rtp"
}

resource "ios_dial_peer_voip" "catfacts" {
  tag                 = 3998
  outbound_service    = ios_application_service.catfacts.name
  destination_pattern = "3998"
  session_target      = "loopback:rtp"
}

resource "ios_dial_peer_voip" "coldline" {
  tag                 = 3997
  outbound_service    = ios_application_service.coldline.name
  destination_pattern = "3997"
  session_target      = "loopback:rtp"
}
