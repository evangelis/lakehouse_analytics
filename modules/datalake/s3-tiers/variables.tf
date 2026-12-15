variable "name_prefix"{
	description = "Naming prefix [organization-environment-domain]"
	type = string

}

variable "role_arns"{
	description ="Platform Role ARNs keyd by type :[data_admin,data_engineer,data_user,glue_etl]"
	type = map(string)
}


variable "zone_access"{
	description = <<-EOT
	  Direct S3 (data-plane) access per tier as lists of role keys.
	  data_user is intentionally absent :users reach data only through :Athena/Redshift + LF,
      never directly through s3 access (bypassing LF)
	EOT 
	type = map(object({
		read = list(string)
		write =list(string)
	}))
	default = {
		raw = {
			read= ["data_admin","data_engineer","glue_etl"]
			write = ["data_admin",data_engineer"]
		}
		transformed ={
			read = ["data_admin","data_engineer","glue_etl"]
			write = ["data_admin","glue_etl"]
		}

		curated ={
			read = ["data_admin","data_engineer","glue_etl"]
			write = []
		}
	}
	validation{
		condition =
		error_message  = "zone_access keys must be a"
	}
}

variable "tier_lifecycle"{
	description = "Optional per-tier storage lifecycle,keyed by tier"
	type = map(object({
		transition_to_ia_days= Optional(number)
		transition_to_glacier_days= Optional(number)
		expiration_days =Optional(number)
	}))
	default = {}
}


variable "iam_propagation_delay"{
	description = ""
	type = 
}


variable "noncurrent_version_retention_days"{
	description = "Days after which noncurrent object versions expire"
	type = number 
	default = 90
}


variable "register_with_lake_formation"{
	description = "Whether to register each bucket as an aws LF data location.Creates a dedicated registration Role"
	type = bool
	default = true
}


variable "kms_deletion_window_in_days"{
	description = "KMS key deletion waiting period"
	type = number
	default = 30
}


variable "force_destroy"{
	description = "Allow destroying buckets that still contain objects"
	type = bool
	default = false
}


variable "tags"{
	description = "Tags applied to all resources"
	type = map(string)
	default = {}
}


