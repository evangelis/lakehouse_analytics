### Account/Region Singleton : one encryption setting per Glue DC

data "aws_caller_identity" "current" {}
data "aws_partition" "current" {}

locals{
	account_id = data.aws_caller_identity.current.account_id
	partition =data.aws_partition.current.partition
}


data "aws_iam_policy_document" "kms"{
	statement{
		sid = "EnableIAMPolicies"
		actions = ["kms:*"]
		resources =["*"]

		principals{
			type = "AWS"
			identifiers=[""]
		}
	}

	dynamic "statement"{
		for_each = 
	}
}


resource "aws_kms_key" "catalog"{
	description = ""
	enable_key_rotation=true
	deletion_window_in_days=var.kms_deletion_window_in_days
	policy = data.aws_iam_policy_document.kms.json

	tags = merge(var.tags, {Name = "${var.name_prefix}-glue-catalog"})
}

resource "awa_kms_alias" "catalog"{
	name = "alias/${var.name_prefix}-glue-catalog"
	target_key_id = aws_kms_key.catalog.key_id
}

resource "aws_glue_data_catalog_encryption_settings" "this"{
	catalog_id = local.account_id
	data_catalog_encryption_settings{
		encryption_at_rest{
			catalog_encryption_mode="SSE-KMS"
			sse_aws_kms_key_id = aws_kms_key.catalog.arn
		}
		connection_password_encryption{
			return_connection_password_encrypted = true
			aws_kms_key_id = aws_kms_key.catalog.arn
		}
	}
} 