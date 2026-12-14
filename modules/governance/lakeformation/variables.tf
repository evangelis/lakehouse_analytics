variable "admin_arns" {
	description = "Lake Formation DL administrators. Principals must already exist (include principal running OpenTofu"
	type = list(string)
	validation{
		condition = length(var.admin_arns) >0
		error_message = "At least one LF Administrator is required"
	}
}

variable "read_only_admin_arns" {
	description = "Optional read-only LF administrators"
	type = list(string)
	default = []
}
