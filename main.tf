module "vnet" {
  source              = "./modules/vnet"
  resource_group_name = var.resource_group_name
  location            = var.location
  vnet_name           = "studycraft-vnet"
  address_space       = "10.0.0.0/16"
  subnet_name         = "studycraft-subnet-1"
  subnet_prefix       = "10.0.1.0/24"
}

module "nsg" {
  source              = "./modules/nsg"
  nsg_name            = "studycraft-nsg"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags = {
    project = "studycraft"
  }
  ingress_rules = [
    {
      priority                   = 100
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "22"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    },
    {
      priority                   = 110
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "80"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  ]
  egress_rules = [
    {
      priority                   = 100
      protocol                   = "*"
      source_port_range          = "*"
      destination_port_range     = "*"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  ]
}

module "vm" {
  source              = "./modules/vm"
  resource_group_name = var.resource_group_name
  location            = var.location
  vm_name             = "studycraft-server"
  vm_size             = "Standard_B2s"
  subnet_id           = module.vnet.subnet_id
  public_ip_name      = "studycraft-public-ip"
  nic_name            = "studycraft-nic"
  admin_username      = var.admin_username
  ssh_public_key = file("/home/tejal/DevOps/studycraft-Azure-Infra/private-key.pub")
  public_ip_allocation = "Static"
  os_disk_size_gb = 30
  nsg_id              = module.nsg.nsg_id
  source_image_id = var.source_image_id
}
