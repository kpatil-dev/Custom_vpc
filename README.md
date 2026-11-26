Custom AWS VPC using Terraform

Project Overview

This project focuses on building a custom Virtual Private Cloud (VPC) on AWS using Terraform.

The objective was to understand AWS networking fundamentals by creating public and private network segments across two Availability Zones, configuring routing and security rules, and deploying EC2 instances in both subnets.

A Bastion Host architecture was also implemented to access the private EC2 instance through the public EC2 instance.

Architecture

The infrastructure consists of:

One custom VPC (10.0.0.0/16)

One public subnet (10.0.1.0/24) in ap-south-1a

One private subnet (10.0.2.0/24) in ap-south-1b

One Internet Gateway

Separate public and private route tables

Public and private Security Groups

One public EC2 instance

One private EC2 instance

AWS Services and Tools

Amazon VPC

Amazon EC2

Internet Gateway

Route Tables

Security Groups

AWS Key Pair

Terraform

AWS CLI

Linux / WSL

Git and GitHub

Network Configuration

Public Subnet

Located in ap-south-1a.

Connected to the Internet Gateway through a public route table.

Configured to assign public IPv4 addresses to launched instances.

Hosts the public EC2 instance.

SSH access is restricted to an authorized public IP address.

Private Subnet

Located in ap-south-1b.

Does not have a direct route to the Internet Gateway.

Hosts the private EC2 instance.

Does not assign a public IPv4 address.

Allows SSH access from the public EC2 Security Group.

Bastion Host Connectivity

A Bastion Host architecture was implemented to access the private EC2 instance.

Connection flow:

Local Machine → Public EC2 → Private EC2

SSH agent forwarding was used to access the private instance without copying the private SSH key onto the public EC2 instance.

Terraform Implementation

Terraform was used to provision and manage the infrastructure.

The configuration includes:

AWS provider configuration

Input variables

VPC and subnet resources

Internet Gateway

Route tables and subnet associations

Security Groups

EC2 instances

Terraform outputs

Testing and Verification

The following were verified:

Successful creation of the custom VPC and subnets across two Availability Zones.

Correct public and private route table associations.

Public EC2 instance received a public IP.

Private EC2 instance did not receive a public IP.

Successful SSH connection from the local machine to the public EC2 instance.

Successful SSH connection from the public EC2 instance to the private EC2 instance.

Private EC2 instance had no direct internet access without a NAT Gateway.

Design Decisions

Used two Availability Zones to distribute the public and private subnets.

Used separate public and private route tables.

Did not configure a NAT Gateway to avoid additional costs.

Used separate Security Groups for public and private EC2 instances.

Used a Bastion Host to demonstrate controlled access to private infrastructure.

What I Learned

Through this project, I gained practical experience with:

Terraform resource definitions and references.

AWS VPC networking.

Public and private subnet configuration.

Availability Zone placement.

Route tables and Internet Gateway.

Security Group rules and network access control.

EC2 deployment using Terraform.

SSH connectivity and Bastion Host architecture.

Infrastructure verification using AWS CLI.

Deployment

To deploy this infrastructure:

terraform init
terraform fmt
terraform validate
terraform plan
terraform apply

To remove the lab infrastructure after use:

terraform destroy

---------------------
