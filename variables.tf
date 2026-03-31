variable "filename" {
  default     = "pets.tx"
  type        = string
  description = "The path to  a local file"
}

variable "content" {
  default     = "Joe hates Pets, especially domestic ones"
  type        = string
  description = "The content of the file"
}

variable "file_content" {
  type = map(string)
  default = {
    "statement1" = "Joe hates Pets, especially domestic ones"
    "statement2" = "John likes Pets, especially domestic ones"
  }
}

variable "file_permission" {
  default     = "0777"
  type        = string
  description = "The permissions of the file"
}

variable "prefix" {
  default     = ["Mr", "Mrs", "Sir"]
  type        = list(string)
  description = "The prefix to be set"
}

variable "separator" {
  default = "."
}

variable "length" {
  default = "5"
}

variable "numbers" {
  default = [1, 2, 3]
  type    = list(number)
}

variable "cats" {
  default = {
    "color" = "brown",
    "name"  = "mr Miyagi"
  }
  type = map(string)
}


variable "pet_count" {
  default = {
    "dogs"  = 4
    "cats"  = 5
    "ducks" = 6
  }
  type = map(number)
}

variable "fruit" {
  default = ["Apple", "Mango", "Banana"]
  type    = set(string)
}


variable "age" {
  default = [20, 21, 22]
  type    = set(number)
}

variable "firewall" {
  default = {
    name                = "fw-prod-01"
    location            = "eastus"
    resource_group_name = "rg-network-prod"
    sku_name            = "AZFW_VNet"
    sku_tier            = "Standard"

    ip_configurations = [
      {
        name                 = "fw-ipconfig"
        subnet_id            = "/subscriptions/xxx/.../subnets/AzureFirewallSubnet"
        public_ip_address_id = "/subscriptions/xxx/.../publicIPAddresses/fw-pip"
      }
    ]

    network_rules = [{
      name                  = "allow-dns"
      source_addresses      = ["10.0.0.0/16"]
      destination_addresses = ["8.8.8.8"]
      destination_ports     = ["53"]
      protocols             = ["UDP"]
    }]

    application_rules = [
      {
        name             = "allow-web"
        source_addresses = ["10.0.1.0/24"]
        target_fqdns     = ["example.com"]
        protocol = {
          type = "Http"
          port = 80
        }
      }
    ]
  }

  type = object({
    name                = string
    location            = string
    resource_group_name = string
    sku_name            = string
    sku_tier            = string

    ip_configurations = list(object({
      name                 = string
      subnet_id            = string
      public_ip_address_id = string
    }))

    network_rules = list(object({
      name                  = string
      source_addresses      = list(string)
      destination_addresses = list(string)
      destination_ports     = list(string)
      protocols             = list(string)
    }))

    application_rules = list(object({
      name             = string
      source_addresses = list(string)
      target_fqdns     = list(string)
      protocol = object({
        type = string
        port = number
      })
    }))

  })
}

variable "user" {
  default = ["Joshua Ombasa", 234556, "App Administrator"]
  type    = tuple([string, number, string])
}
