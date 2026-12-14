variable "name_prefix"{
	description ="Naming prefix [organization-environment-domain]"
	type = string
}

variable "key_user_arns"{
	description= "Principals allowed to read/write to the Glue Data Catalog,ie having: [kms:Encrypt,kms:Decrypt]"
	type = list(string)
	default = [] 
}


variable "kms_deletion_window_in_days" {
	description = "KMS Key deletion waiting period"
	type = number 
	default = 30
}

variable "tags"{
	description = "Tags applied to all resources"
	type =map(string)
	default = {}
}