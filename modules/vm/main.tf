resource "azurerm_network_interface" "nic" {


for_each = var.vms


name = "${each.key}-nic"

location = var.location

resource_group_name = var.rg_name


ip_configuration {

name="internal"

subnet_id = var.subnet_ids[each.key]

private_ip_address_allocation="Dynamic"

}

}

resource "azurerm_linux_virtual_machine" "vm"{


for_each = var.vms


name = each.key


resource_group_name = var.rg_name

location = var.location


size = each.value.size


network_interface_ids=[
azurerm_network_interface.nic[each.key].id
]


admin_username="azureuser"


admin_password="Password@123"


disable_password_authentication=false


os_disk{

caching="ReadWrite"

storage_account_type="Standard_LRS"

}



source_image_reference {

publisher="Canonical"

offer="0001-com-ubuntu-server-jammy"

sku="22_04-lts"

version="latest"

}


}
