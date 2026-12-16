resource "ios_logging" "this" {
  discriminators = {
    # Drops messages about the chassis fans of severity 3.
    FAN = {
      severity  = "drops 3"
      facility  = "drops FAN"
      mnemonics = "drops FAN"
    }
  }

  buffered = {
    size          = 100000
    discriminator = "FAN"
  }

  console = { discriminator = "FAN" }
  monitor = { discriminator = "FAN" }
}
