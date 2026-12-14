output "kms_key_arn"{
	description ="KMS key encrypting the Glue Data Catalog"
	value = aws_kms_key.catalog.arn
}

output "kms_key_id"{
	description ="KMS Key ID encrypting the Glue Data Catalog"
	value =aws_kms_key.catalog.key_id
}

output "kms_alias_name"{
	description = "KMS key alias "
	value = aws_kms_alias.catalog.name
}