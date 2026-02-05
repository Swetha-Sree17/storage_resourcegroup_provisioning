resource_group_name = "rg-tf-backend"
location            = "eastus"

storage_accounts = {   # this is the map
  "dev" = {            #this is the key
    name = "sttfdev01" # this is the value
  }
  "prod" = {
    name = "sttfprod01"

  }
}


# here this key is the number of resources and the value is their actual config used for each key
