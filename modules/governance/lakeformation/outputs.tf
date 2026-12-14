output "admin_arns"{
	description ="Configured Lake Formation Administrators"
	value = aws_lakeformation_data_lake_settings.this.admins
}