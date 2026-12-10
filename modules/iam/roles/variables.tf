variable "name_prefix"{
	description = "Naming prefix [organization-environemnt-domain]"
	type = string
}

variable "max_session_duration"{
	description = "Max session duration for the IAM Roles"
	type = number 
	default = 3600
}
variable "permissions_boundary_arn"{
	description = ""
	type = 
}

variable "role_names"{
	description = "Role names keyed by role type :[data_admin,data_engineer,data_user,glue_etl]"
	type = map(string)
	validation{
		condition = toset(keys(var.role_names)) == toset(["data_admin","data_engineer","data_user","glue_etl"])
		error_message= "role_names must contain exactly these keys: data_admin,data_engineer,data_user,glue_etl"
	}
}

variable "trusted_principal_arns"{
	description = "Principals (eg SSO /IdP Roles allowed to assume the human Roles"
	type = list(string)
	default= []
}

variable "tags"{
	description = "Tags applied to all resources"
	type = map(string)
	default = {}
}

