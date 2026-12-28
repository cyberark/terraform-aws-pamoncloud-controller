variable "allowed_ssh_cidr" {
  description = "CIDR blocks allowed for SSH inbound access. Must not be 0.0.0.0/0."
  type        = list(string)
  default     = ["10.0.0.0/8"]
}

variable "key_name" {
  description = "EC2 key pair name"
  type        = string
  default     = "PAMonCloud-KP"
}

variable "s3_bucket_name" {
  description = "Name for the S3 bucket containing the BYOI zip"
  type        = string
}

variable "s3_file_name" {
  description = "BYOI zip file name to be downloaded from S3"
  type        = string
  default     = "PAM_Self-Hosted_on_AWS.zip"
}

# The default is the digest of packer_1.13.1_linux_amd64.zip, matching PACKER_VERSION
# in files/userdata.sh.tpl. Change both together, taking the new digest from
# https://releases.hashicorp.com/packer/<version>/packer_<version>_SHA256SUMS
variable "packer_sha256" {
  description = "SHA-256 hex digest of the Packer zip (see https://releases.hashicorp.com/packer/1.13.1/packer_1.13.1_SHA256SUMS)"
  type        = string
  default     = "c3401da41a47d51e2ef3e78a76f625c753b6f19e81681e4cdc3bc6e6f8c699c0"
}
