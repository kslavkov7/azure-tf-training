resource "azurerm_resource_group" "training-rg" {
  name     = var.resource-group-name
  location = var.location
}

resource "azurerm_network_security_group" "training-sg" {
  name                = var.sg-name
  location            = azurerm_resource_group.training-rg.location
  resource_group_name = azurerm_resource_group.training-rg.name

  security_rule {
    name                       = "Inbound80-Allow"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_virtual_network" "training-vn" {
  name                = var.v-net-name
  location            = azurerm_resource_group.training-rg.location
  resource_group_name = azurerm_resource_group.training-rg.name
  address_space       = ["10.0.0.0/16"]
}

resource "azurerm_subnet" "training-subnet" {
  name                 = var.subnet-name
  resource_group_name  = azurerm_resource_group.training-rg.name
  virtual_network_name = azurerm_virtual_network.training-vn.name
  address_prefixes     = ["10.0.1.0/24"]
}

resource "azurerm_subnet_network_security_group_association" "subnet-sg" {
  subnet_id                 = azurerm_subnet.training-subnet.id
  network_security_group_id = azurerm_network_security_group.training-sg.id
}

resource "azurerm_network_interface" "training-nic" {
  name                = var.network-interface-name
  location            = azurerm_resource_group.training-rg.location
  resource_group_name = azurerm_resource_group.training-rg.name

  ip_configuration {
    public_ip_address_id          = azurerm_public_ip.training-ip.id
    name                          = "ipconfig1"
    subnet_id                     = azurerm_subnet.training-subnet.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_public_ip" "training-ip" {
  name                = var.public-ip-name
  location            = azurerm_resource_group.training-rg.location
  resource_group_name = azurerm_resource_group.training-rg.name
  allocation_method   = "Static"
}
