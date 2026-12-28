{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "AllowEC2ReadOnlyDescribe",
      "Effect": "Allow",
      "Action": [
        "ec2:DescribeInstances",
        "ec2:DescribeInstanceStatus",
        "ec2:DescribeInstanceTypeOfferings",
        "ec2:DescribeImages",
        "ec2:DescribeSnapshots",
        "ec2:DescribeTags",
        "ec2:DescribeRegions",
        "ec2:DescribeVpcs",
        "ec2:DescribeSubnets",
        "ec2:DescribeSecurityGroups",
        "ec2:DescribeVolumes",
        "ec2:DescribeAvailabilityZones",
        "ec2:DescribeKeyPairs",
        "ec2:GetPasswordData"
      ],
      "Resource": "*"
    },
    {
      "Sid": "AllowRunInstancesOwnedCompute",
      "Effect": "Allow",
      "Action": "ec2:RunInstances",
      "Resource": [
        "arn:${partition}:ec2:*:*:instance/*",
        "arn:${partition}:ec2:*:*:network-interface/*"
      ],
      "Condition": {
        "StringEquals": {
          "aws:RequestTag/${ownership_tag_key}": "${ownership_tag_value}"
        }
      }
    },
    {
      "Sid": "AllowRunInstancesSupportingResources",
      "Effect": "Allow",
      "Action": "ec2:RunInstances",
      "Resource": [
        "arn:${partition}:ec2:*::image/*",
        "arn:${partition}:ec2:*::snapshot/*",
        "arn:${partition}:ec2:*:*:key-pair/*",
        "arn:${partition}:ec2:*:*:security-group/*",
        "arn:${partition}:ec2:*:*:subnet/*",
        "arn:${partition}:ec2:*:*:placement-group/*",
        "arn:${partition}:ec2:*:*:volume/*"
      ]
    },
    {
      "Sid": "AllowCreateTemporaryBuildResources",
      "Effect": "Allow",
      "Action": [
        "ec2:CreateKeyPair",
        "ec2:CreateSecurityGroup",
        "ec2:CreateVolume"
      ],
      "Resource": [
        "arn:${partition}:ec2:*:*:key-pair/*",
        "arn:${partition}:ec2:*:*:security-group/*",
        "arn:${partition}:ec2:*:*:volume/*"
      ],
      "Condition": {
        "StringEquals": {
          "aws:RequestTag/${ownership_tag_key}": "${ownership_tag_value}"
        }
      }
    },
    {
      "Sid": "AllowCreateSecurityGroupInVpc",
      "Effect": "Allow",
      "Action": "ec2:CreateSecurityGroup",
      "Resource": "arn:${partition}:ec2:*:*:vpc/*"
    },
    {
      "Sid": "AllowCreateImageFromOwnedInstance",
      "Effect": "Allow",
      "Action": "ec2:CreateImage",
      "Resource": "arn:${partition}:ec2:*:*:instance/*",
      "Condition": {
        "StringEquals": {
          "aws:ResourceTag/${ownership_tag_key}": "${ownership_tag_value}"
        }
      }
    },
    {
      "Sid": "AllowCreateSnapshotOfOwnedVolume",
      "Effect": "Allow",
      "Action": "ec2:CreateSnapshot",
      "Resource": "arn:${partition}:ec2:*:*:volume/*",
      "Condition": {
        "StringEquals": {
          "aws:ResourceTag/${ownership_tag_key}": "${ownership_tag_value}"
        }
      }
    },
    {
      "Sid": "AllowCreateImageAndSnapshotArtifacts",
      "Effect": "Allow",
      "Action": [
        "ec2:CreateImage",
        "ec2:CreateSnapshot"
      ],
      "Resource": [
        "arn:${partition}:ec2:*::image/*",
        "arn:${partition}:ec2:*::snapshot/*"
      ],
      "Condition": {
        "StringEquals": {
          "aws:RequestTag/${ownership_tag_key}": "${ownership_tag_value}"
        }
      }
    },
    {
      "Sid": "AllowCreateTagsOnCreateOnly",
      "Effect": "Allow",
      "Action": "ec2:CreateTags",
      "Resource": "*",
      "Condition": {
        "StringEquals": {
          "ec2:CreateAction": [
            "RunInstances",
            "CreateImage",
            "CreateSnapshot",
            "CreateVolume",
            "CreateSecurityGroup",
            "CreateKeyPair"
          ]
        }
      }
    },
    {
      "Sid": "AllowAuthorizeIngressOnOwnedSecurityGroup",
      "Effect": "Allow",
      "Action": "ec2:AuthorizeSecurityGroupIngress",
      "Resource": "arn:${partition}:ec2:*:*:security-group/*",
      "Condition": {
        "StringEquals": {
          "aws:ResourceTag/${ownership_tag_key}": "${ownership_tag_value}"
        }
      }
    },
    {
      "Sid": "AllowCreateSecurityGroupRules",
      "Effect": "Allow",
      "Action": "ec2:AuthorizeSecurityGroupIngress",
      "Resource": "arn:${partition}:ec2:*:*:security-group-rule/*"
    },
    {
      "Sid": "AllowMutateOwnedResources",
      "Effect": "Allow",
      "Action": [
        "ec2:TerminateInstances",
        "ec2:StopInstances",
        "ec2:DeleteKeyPair",
        "ec2:DeleteSecurityGroup",
        "ec2:DeleteVolume",
        "ec2:DeleteSnapshot",
        "ec2:DeregisterImage",
        "ec2:CopyImage",
        "ec2:ModifyImageAttribute",
        "ec2:ModifySnapshotAttribute"
      ],
      "Resource": "*",
      "Condition": {
        "StringEquals": {
          "aws:ResourceTag/${ownership_tag_key}": "${ownership_tag_value}"
        }
      }
    },
    {
      "Sid": "AllowKMSCreateGrantForEC2",
      "Effect": "Allow",
      "Action": "kms:CreateGrant",
      "Resource": "*",
      "Condition": {
        "StringLike": {
          "kms:ViaService": "ec2.*.amazonaws.com"
        },
        "Bool": {
          "kms:GrantIsForAWSResource": "true"
        }
      }
    },
    {
      "Sid": "AllowKMSUseViaEC2",
      "Effect": "Allow",
      "Action": [
        "kms:DescribeKey",
        "kms:GenerateDataKey*",
        "kms:ReEncryptTo",
        "kms:ReEncryptFrom"
      ],
      "Resource": "*",
      "Condition": {
        "StringLike": {
          "kms:ViaService": "ec2.*.amazonaws.com"
        }
      }
    },
    {
      "Sid": "AllowS3Read",
      "Effect": "Allow",
      "Action": [
        "s3:GetObject"
      ],
      "Resource": "arn:${partition}:s3:::${s3_bucket_name}/${s3_file_name}"
    }
  ]
}
