variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "m5.large"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  description = "Subnet CIDR block"
  type        = string
  default     = "10.0.1.0/24"
}

variable "allowed_ssh_cidr" {
  description = "CIDR blocks allowed for SSH inbound access. Must be a specific allow-list; do not use 0.0.0.0/0 in production."
  type        = list(string)
  default     = ["10.0.0.0/8"]
  validation {
    condition     = !contains(var.allowed_ssh_cidr, "0.0.0.0/0")
    error_message = "allowed_ssh_cidr must not include 0.0.0.0/0. Provide a specific CIDR allow-list."
  }
}

variable "key_name" {
  description = "EC2 key pair name"
  type        = string
}

variable "s3_bucket_name" {
  description = "Name for the S3 bucket containing the BYOI zip"
  type        = string
}

variable "s3_file_name" {
  description = "BYOI zip file name to be downloaded from S3"
  type        = string
}

# Tag-based scoping for the controller's EC2 / KMS policy.
variable "ownership_tag_key" {
  description = "Tag key used to scope the controller's EC2 / KMS actions to resources it owns."
  type        = string
  default     = "PAMonCloud-Controller"
}

variable "ownership_tag_value" {
  description = "Tag value paired with ownership_tag_key. Leave null to derive a value unique to this deployment from the controller's VPC ID."
  type        = string
  default     = null
}

variable "ebs_kms_key_id" {
  description = "KMS key ID or ARN for root EBS encryption. Leave empty to use the default aws/ebs key."
  type        = string
  default     = ""
}

# The default is the digest of packer_1.13.1_linux_amd64.zip, matching PACKER_VERSION
# in files/userdata.sh.tpl. Change both together, taking the new digest from
# https://releases.hashicorp.com/packer/<version>/packer_<version>_SHA256SUMS
variable "packer_sha256" {
  description = "SHA-256 hex digest of the Packer zip to be downloaded in userdata. See https://releases.hashicorp.com/packer/1.13.1/packer_1.13.1_SHA256SUMS for the expected value."
  type        = string
  default     = "c3401da41a47d51e2ef3e78a76f625c753b6f19e81681e4cdc3bc6e6f8c699c0"
  validation {
    condition     = can(regex("^[0-9a-f]{64}$", var.packer_sha256))
    error_message = "packer_sha256 must be a lowercase 64-character hex SHA-256 digest."
  }
}