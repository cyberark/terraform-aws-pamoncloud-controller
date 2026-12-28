# CyberArk PAMonCloud Controller

## Overview  
Welcome to the **CyberArk PAMonCloud Controller Terraform Module** repository! This project provides a tool to simplify the deployment of **PAMonCloud Controller node**, which includes everything you need in order to run PAMonCloud BYOI on **Amazon Web Services (AWS)**. It consists the required software installed, as well as permissions delegated from an IAM Instance Profile. The controller node is Amazon Linux 2023 based.

## Prerequisites  
Before using these modules, ensure you have the following:  
- **Terraform** installed  
- AWS account with necessary permissions for deploying resources  
- A valid **PAM_Self-Hosted_on_AWS.zip** file containing the BYOI solution  

Instructions for downloading the **PAM_Self-Hosted_on_AWS.zip** file can be found [here](https://docs.cyberark.com/pam-self-hosted/latest/en/content/pas%20cloud/images.htm#CreateyourAMIs). It should be uploaded to an S3 bucket, the deployment will ask for the S3 bucket & names in order to upload it to the controller.

## Usage

Below is an example usage of this Terraform module:

```hcl
module "pamoncloud_controller" {
  source = "cyberark/pamoncloud-controller/aws"

  instance_type     = "m5.xlarge"
  vpc_cidr          = "172.31.0.0/16"
  subnet_cidr       = "172.31.1.0/24"
  allowed_ssh_cidr  = ["3.5.7.9/32", "2.4.6.8/32"]
  key_name          = "my-key"
  s3_bucket_name    = "my-s3-bucket"
  s3_file_name      = "PAM_Self-Hosted_on_AWS.zip"
}
```

## Examples

See [`examples`](/examples) directory for working examples to reference.

## Resource ownership tag

The controller's instance profile can only terminate, snapshot, share or delete EC2 resources that carry an ownership tag, and can only use KMS keys through EC2. The tag defaults to `PAMonCloud-Controller = <controller VPC ID>`, which is unique per deployment.

Userdata writes `/etc/profile.d/pamoncloud-packer.sh`, which exports `PKR_VAR_aws_tags` so that Packer stamps the tag on the key pair, security group, network interfaces, instance, snapshots and resulting AMI as it creates them.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](https://github.com/hashicorp/terraform) | >= 1.9.8, <= 1.13.5 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](https://github.com/hashicorp/terraform-provider-aws) | 5.73.0 |

## Modules

No modules.

## Inputs

| Name | Description | Type | Default |
|------|-------------|------|---------|
| <a name="input_instance_type"></a> [instance\_type](#input\_instance\_type) | EC2 instance type for the controller node | `string` | `"m5.large"` |
| <a name="input_vpc_cidr"></a> [vpc\_cidr](#input\_vpc\_cidr) | CIDR block for the VPC | `string` | `"10.0.0.0/16"` |
| <a name="input_subnet_cidr"></a> [subnet\_cidr](#input\_subnet\_cidr) | CIDR block for the subnet | `string` | `"10.0.1.0/24"` |
| <a name="input_allowed_ssh_cidr"></a> [allowed\_ssh\_cidr](#input\_allowed\_ssh\_cidr) | CIDR blocks allowed for SSH inbound access. Must be a specific allow-list; do not use 0.0.0.0/0 in production. | `list(string)` | `["10.0.0.0/8"]` |
| <a name="input_key_name"></a> [key\_name](#input\_key\_name) | EC2 key pair name | `string` | n/a |
| <a name="input_s3_bucket_name"></a> [s3\_bucket\_name](#input\_s3\_bucket\_name) | Name for the S3 bucket containing the BYOI zip | `string` | n/a |
| <a name="input_s3_file_name"></a> [s3\_file\_name](#input\_s3\_file\_name) | BYOI zip file name to be downloaded from S3 | `string` | n/a |
| <a name="input_ebs_kms_key_id"></a> [ebs\_kms\_key\_id](#input\_ebs\_kms\_key\_id) | KMS key ID or ARN for root EBS encryption. Leave empty to use the default aws/ebs key. | `string` | `""` |
| <a name="input_packer_sha256"></a> [packer\_sha256](#input\_packer\_sha256) | SHA-256 hex digest of the Packer zip to be downloaded in userdata. Defaults to the digest of the pinned Packer version. | `string` | `"c3401da41a47d51e2ef3e78a76f625c753b6f19e81681e4cdc3bc6e6f8c699c0"` |
| <a name="input_ownership_tag_key"></a> [ownership\_tag\_key](#input\_ownership\_tag\_key) | Tag key used to scope the controller's EC2 / KMS mutating actions to resources it owns. | `string` | `"PAMonCloud-Controller"` |
| <a name="input_ownership_tag_value"></a> [ownership\_tag\_value](#input\_ownership\_tag\_value) | Tag value paired with ownership\_tag\_key. Leave null to derive a value unique to this deployment from the controller's VPC ID, so that one controller cannot act on another controller's resources in the same account. | `string` | `null` |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_instance_public_ip"></a> [instance\_public\_ip](#output\_instance\_public\_ip) | Controller's instance public IP address. |
| <a name="output_instance_public_dns"></a> [instance\_public\_dns](#output\_instance\_public\_dns) | Controller's instance public DNS. |
| <a name="output_instance_id"></a> [instance\_id](#output\_instance\_id) | Controller's instance ID. |

## Resources

### Retrieve information about a resource (post deployment)
You can use the `terraform state show` command followed by: `module.<module_name>.<resource_name>`  
Example: `terraform state show 'module.pamoncloud_controller.aws_instance.ec2_instance'`  
For list objects, you can use `terraform state list` to get all objects within the list.

#### **EC2 Instances**
| Resource                              | Description                                    |
|---------------------------------------|------------------------------------------------|
| `aws_instance.ec2_instance`           | Component EC2 instance resource.               |

#### **IAM Resources**
| Resource                                                    | Description                                                 |
|-------------------------------------------------------------|-------------------------------------------------------------|
| `aws_iam_instance_profile.instance_profile`                 | IAM instance profile for the EC2 instance.                  |
| `aws_iam_policy.instance_policy`                            | IAM policy for the EC2 instance.                            |
| `aws_iam_role.instance_role`                                | IAM role for the EC2 instance.                              |
| `aws_iam_role_policy_attachment.instance_policy_attachment` | IAM role policy attachment for the EC2 instance.            |

#### **Networking Resources**
| Resource                                          | Description                                                 |
|---------------------------------------------------|-------------------------------------------------------------|
| `aws_internet_gateway.gw`                         | Internet gateway for the VPC.                               |
| `aws_route_table.public`                          | Route table for the public subnet.                          |
| `aws_route_table_association.public`              | Route table association for the public subnet.              |
| `aws_security_group.instance_sg`                  | Security group for the EC2 instance.                        |
| `aws_subnet.public`                               | Public subnet for the VPC.                                  |
| `aws_vpc.main`                                    | Main VPC for the deployment.                                |

#### **Miscellaneous**
| Resource                                          | Description                                                 |
|---------------------------------------------------|-------------------------------------------------------------|
| `data.aws_ami.latest_amazon_linux`                | Base Amazon Linux AMI used for controller creation.         |
| `data.aws_ec2_instance_type_offerings.supported_azs` | Availability zones offering the requested instance type.    |
| `data.aws_partition.current`                      | AWS partition data source.                                  |

<!-- END_TF_DOCS -->

## Documentation  
- [Examples](/examples): Ready-to-use examples.  

## Licensing  
This repository is subject to the following licenses:  
- **Terraform templates**: Licensed under the Apache License, Version 2.0 ([LICENSE](LICENSE)).  

## Contributing  
We welcome contributions! Please see our [Contributing Guidelines](CONTRIBUTING.md) for more details.  

## About  
CyberArk is a global leader in **Identity Security**, providing powerful solutions for managing privileged access. Learn more at [www.cyberark.com](https://www.cyberark.com).  