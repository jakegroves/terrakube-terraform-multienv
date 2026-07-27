terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

resource "random_pet" "this" {
  length = 3

  keepers = {
    # forces a new value on every apply, not just on first create/replace
    always_run = timestamp()
  }
}
