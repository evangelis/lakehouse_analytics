#Account/Region singleton 

resource "aws_lakeformation_data_lake_settings" "this"{
	admins = var.admin_arns
	read_only_admins = var.read_only_admin_arns
}