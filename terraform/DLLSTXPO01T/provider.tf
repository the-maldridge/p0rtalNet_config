terraform {
  required_providers {
    ios = {
      source = "the-maldridge/ios"
    }
  }
}

# Logs in with a key from the SSH agent.
provider "ios" {
  host      = local.address
  username  = "maldridge"
  ssh_agent = true
  # Changes stay in the running config until this is true.
  save_config = false
}
