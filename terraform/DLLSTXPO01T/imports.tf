# The router was configured before this workspace was. These take over what
# is there; once it is in the state they do nothing.

import {
  to = ios_hostname.this
  id = "DLLSTXPO01T"
}

import {
  to = ios_interface.mgmt
  id = "GigabitEthernet0/0"
}

import {
  to = ios_interface.unused
  id = "GigabitEthernet0/1"
}

import {
  to = ios_management_services.this
  id = "management-services"
}

import {
  to = ios_user.maldridge
  id = "maldridge"
}

import {
  to = ios_services.this
  id = "services"
}

import {
  to = ios_scheduler.this
  id = "scheduler"
}

import {
  to = ios_pki_token.default
  id = "default"
}

import {
  to = ios_aaa.this
  id = "aaa"
}

import {
  to = ios_line.console
  id = "con 0"
}

import {
  to = ios_line.vty
  id = "vty 0 4"
}

import {
  to = ios_logging.this
  id = "logging"
}

import {
  to = ios_ssh_pubkey.maldridge["theGibson"]
  id = "maldridge 491839E9A7665E5DDDDC22E9EE7948A7"
}

import {
  to = ios_ssh_pubkey.maldridge["deepblue"]
  id = "maldridge 5BA95C9C786BF2F0FAAD22DE0CBA7098"
}

import {
  to = ios_card_type.wic0
  id = "0/0"
}

import {
  to = ios_card_type.wic1
  id = "0/1"
}

import {
  to = ios_card_type.wic2
  id = "0/2"
}

import {
  to = ios_network_clock.this
  id = "network-clock"
}

import {
  to = ios_isdn_switch_type.this
  id = "primary-5ess"
}

import {
  to = ios_controller_t1.carrier
  id = "0/0/0"
}

import {
  to = ios_controller_t1.tandem
  id = "0/0/1"
}

import {
  to = ios_controller_t1.wic1
  id = "0/1/0"
}

import {
  to = ios_controller_t1.wic2
  id = "0/2/0"
}

import {
  to = ios_controller_t1.wic3
  id = "0/3/0"
}

import {
  to = ios_isdn_interface.carrier
  id = "Serial0/0/0:23"
}

import {
  to = ios_isdn_interface.tandem
  id = "Serial0/0/1:23"
}

import {
  to = ios_voice_port.carrier
  id = "0/0/0:23"
}

import {
  to = ios_voice_port.tandem
  id = "0/0/1:23"
}

import {
  to = ios_voice_port.fxs0
  id = "1/0/0"
}

import {
  to = ios_voice_port.fxs1
  id = "1/0/1"
}

import {
  to = ios_voice_service_voip.this
  id = "voice-service-voip"
}

import {
  to = ios_voice_class_codec.trunk
  id = "10"
}

import {
  to = ios_voice_translation_rule.strip3
  id = "201"
}

import {
  to = ios_voice_translation_rule.strip6
  id = "202"
}

import {
  to = ios_voice_translation_profile.outbound_4d
  id = "scdp_outbound_4d"
}

import {
  to = ios_voice_translation_profile.outbound_4d_only
  id = "scdp_outbound_4d_only"
}

import {
  to = ios_application_service.coldline
  id = "coldline"
}

import {
  to = ios_application_service.anac
  id = "anac"
}

import {
  to = ios_application_service.catfacts
  id = "catfacts"
}

import {
  to = ios_dial_peer_pots.fxs0
  id = "3000"
}

import {
  to = ios_dial_peer_pots.fxs1
  id = "3001"
}

import {
  to = ios_dial_peer_pots.carrier
  id = "1000"
}

import {
  to = ios_dial_peer_pots.tandem_2
  id = "2000"
}

import {
  to = ios_dial_peer_pots.tandem_7
  id = "7000"
}

import {
  to = ios_dial_peer_voip.trmgel_east
  id = "1222000"
}

import {
  to = ios_dial_peer_voip.gewt
  id = "1222415"
}

import {
  to = ios_dial_peer_voip.anac
  id = "3999"
}

import {
  to = ios_dial_peer_voip.catfacts
  id = "3998"
}

import {
  to = ios_dial_peer_voip.coldline
  id = "3997"
}
