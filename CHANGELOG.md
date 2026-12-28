# CyberArk PAMonCloud Controller Release Notes
The PAMonCloud Controller Terraform module deploys a controller node with preinstalled required software to use PAMonCloud BYOI solution.

## [PAMonCloud Controller v1.2.0] (28.12.2026)

### Fixed
- The controller gets a public IP again, so it can download packages on first boot. In v1.1.0 the setup could not complete.
- The subnet is placed in an availability zone that offers the selected instance type.
- `/tmp` on the controller is 4 GB (was 600 MB), enough for the current installation files.
- The setup checks for the `packer-scripts` folder after it extracts the BYOI zip, so it no longer reports a false extraction failure.
- The example is back in `examples/simple`, where it can find the module again.

### Security
- The controller's IAM policy now allows changes only to resources that carry the controller's ownership tag. New optional inputs: `ownership_tag_key` and `ownership_tag_value`. Run builds in a shell that has `PKR_VAR_aws_tags` set (the controller sets it at login).
- The Packer download is checked against its SHA-256 digest before it is used. New optional input: `packer_sha256`.

### Upgrade notes
- Use a BYOI toolkit that tags what it creates: the latest patch of 14.2 or later. Toolkits for 14.0 and earlier do not, so the new IAM policy refuses their builds.
- Create a new controller when you upgrade, because the setup script runs only on the first boot: copy your files off the old controller, then run `terraform apply -replace=module.<name>.aws_instance.ec2_instance`.

## [PAMonCloud Controller v1.0.0] (1.3.2025)

### Added
- First Release of PAMonCloud Controller. This release of the PAMonCloud controller node deployment tool includes everything you need to run PAMonCloud BYOI.