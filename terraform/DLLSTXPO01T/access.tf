# Who may log in, and as what. The provider refuses a change here that
# would lock it out, but only over SSH: it does not check the console.
#
# Not changed: the vty lines give privilege 15 to everyone who gets in.
# With `authorization exec default local` the user's own level should
# count anyway, but that is unproven for key logins here.

# Replaces the cleartext `enable password`, which the provider removes.
variable "enable_secret_hash" {
  type        = string
  sensitive   = true
  description = "openssl passwd -1 -salt \"$(openssl rand -hex 2)\""
}

resource "ios_enable_secret" "this" {
  secret_hash = var.enable_secret_hash
}

resource "ios_aaa" "this" {
  authentication_login = {
    default = ["local"]
    console = ["local"]
  }
  authorization_exec = {
    default = ["local", "none"]
  }
  authorization_console = true

  depends_on = [ios_user.maldridge]
}

resource "ios_line" "console" {
  line  = "con 0"
  speed = 115200
  # Without a list the console lets anyone in.
  login_authentication = "console"

  depends_on = [ios_aaa.this]
}

resource "ios_line" "vty" {
  line            = "vty 0 4"
  privilege_level = 15
  transport_input = ["ssh"]

  depends_on = [ios_aaa.this]
}
