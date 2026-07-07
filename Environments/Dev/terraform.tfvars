rg-name = {
  rg1 = {
    name     = "dxb-rg"
    location = "uaenorth"
  }
  rg2 = {
    name     = "omn-rg"
    location = "uaenorth"
  }
}

vnet-name = {
  vnet1 = {
    name                = "dxb-vnet"
    resource_group_name = "dxb-rg"
    location            = "uaenorth"
    address_space       = ["10.0.0.0/16"]
  }
  vnet2 = {
    name                = "omn-vnet"
    resource_group_name = "omn-rg"
    location            = "uaenorth"
    address_space       = ["10.0.0.0/16"]
  }

}
map-subnet = {
  sub1 = {
    name                 = "dxb-sub"
    resource_group_name  = "dxb-rg"
    virtual_network_name = "dxb-vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
  sub2 = {
    name                 = "omn-sub"
    resource_group_name  = "omn-rg"
    virtual_network_name = "omn-vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

map-pip = {
  pip1 = {
    name                = "dxb-pip"
    resource_group_name = "dxb-rg"
    location            = "uaenorth"
    allocation_method   = "Static"
  }

  pip2 = {
    name                = "omn-pip"
    resource_group_name = "omn-rg"
    location            = "uaenorth"
    allocation_method   = "Static"
  }
}

map-nic = {
  nic1 = {
    name                 = "dev-nic1"
    resource_group_name  = "dxb-rg"
    location             = "uaenorth"
    pip                  = "pip1"
    subnet               = "dxb-sub"
    virtual_network_name = "dxb-vnet"
  }
  nic2 = {
    name                 = "dev-nic2"
    resource_group_name  = "omn-rg"
    location             = "uaenorth"
    pip                  = "pip2"
    subnet               = "omn-sub"
    virtual_network_name = "omn-vnet"
  }
}
map-vm = {
  vm1 = {
     admin_username = "amal998"
    admin_password       = "Password@123"
    name                 = "dxb-vm"
    resource_group_name  = "dxb-rg"
    location             = "uaenorth"
    size                 = "Standard_E2ds_v6"
    nic_name             = "dxb-nic"
    subnet_name          = "dxb-sub"
    virtual_network_name = "dxb-vnet"
    nic_key =  "nic1"
  }
  vm2 = {
    admin_username = "amal998"
    admin_password       = "Password@123"
    name                 = "omn-vm"
    resource_group_name  = "omn-rg"
    location             = "uaenorth"
    size                 = "Standard_E2ds_v6"
    nic_name             = "omn-nic"
    subnet_name          = "omn-sub"
    virtual_network_name = "omn-vnet"
     nic_key =  "nic2"
  }
}


