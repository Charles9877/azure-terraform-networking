# 1. Define the Provider
provider "azurerm" {
  features {}
}

# 2. Create a Resource Group
resource "azurerm_resource_group" "project" {
  name     = "Charles-network"
  location = "southafricanorth"
}

# 3. Create a Virtual Network
resource "azurerm_virtual_network" "vnet" {
  name                = "Charles-vnet"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.project.location
  resource_group_name = azurerm_resource_group.project.name
}

# 4. Create a Subnet for Web Servers
resource "azurerm_subnet" "web_subnet" {
  name                 = "web-tier-subnet"
  resource_group_name  = azurerm_resource_group.project.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}

# 5. CREATE THE FIREWALL (Network Security Group)
resource "azurerm_network_security_group" "nsg" {
  name                = "web-firewall"
  location            = azurerm_resource_group.project.location
  resource_group_name = azurerm_resource_group.project.name

  # Rule: Allow Web Traffic (Port 80)
  security_rule {
    name                       = "AllowHTTP"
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

# 6. Link the Firewall to our Subnet
resource "azurerm_subnet_network_security_group_association" "link" {
  subnet_id                 = azurerm_subnet.web_subnet.id
  network_security_group_id = azurerm_network_security_group.nsg.id
}