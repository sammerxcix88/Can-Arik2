## Automated VPC, EC2, and Security Groups Deployment with Terraform 
Objective
In this project, I used Terraform to automate the deployment of AWS infrastructure, including a custom Virtual Private Cloud (VPC), subnets, security groups, and EC2 instances. The goal was to eliminate manual configuration, ensure repeatability, and follow infrastructure-as-code best practices.

## Steps Taken 
1. Setting up Terraform and AWS provider
I organized my project into the following structure
![alt text](<Screenshots/Screenshot 2025-12-02 192434.png>)

2. ## Step 2: Writing main.tf 
In the main.tf file, I defined the core infrastructure resources. 
![alt text](<Screenshots/main.tf.png>)

- aws_vpc.main: I created the primary Virtual Private Cloud that defines the network boundary and IP address range for all resources.
- aws_subnet.public_subnet: I Provisioned a public subnet within the VPC to host resources that require internet access.
- aws_internet_gateway.igw: I attached an internet gateway to the VPC, enabling outbound internet connectivity.
- aws_route_table.public_rt: I defined routing rules that direct internet-bound traffic from the subnet to the internet gateway.
- aws_security_group.web_sg: This acts as a virtual firewall controlling inbound (SSH/HTTP) and outbound traffic for the EC2 instance.
- aws_instance: This Launches an EC2 instance inside the subnet and associates it with the defined security group for controlled access.

3. ## Step 3: Writing Variables.tf
In this file, i defined reusable variables to make the configuration fit for purpose and flexible
![alt text](<Screenshots/variables.tf.png>)

4. ## Step 4: Writing Outputs.tf
I used outputs.tf to display useful information after deployment
![alt text](<Screenshots/Screenshot 2026-04-09 185911.png>)

5. ## Step 5: Terraform Initialization, Terraform Plan and Terraform Apply
I first initiated terraform to download required providers, then went ahead to generate an execution plan using Terraform plan. After reviewing, I applied the conguration and after confirmation, terraform provisioned all resources

![alt text](<Screenshots/Screenshot 2025-12-02 204451.png>)
![alt text](<Screenshots/Screenshot 2025-12-02 210003.png>)
![alt text](<Screenshots/Screenshot 2025-12-02 210025.png>)

6. ## Step 6: Verification 
Aftet deployment i verified all the requirements per project

VPC was created
![alt text](<Screenshots/Screenshot 2025-12-02 210606.png>)


Subnet was active
![alt text](<Screenshots/Screenshot 2025-12-02 210732.png>)


Security group rules were applied
![alt text](<Screenshots/Screenshot 2025-12-02 210845.png>)


EC2 instance was running
![alt text](<Screenshots/Screenshot 2025-12-02 210417.png>)


After all this steps, I also tested the instance using SSH and confirmed connectivity.

In Summary; in delivering this project, I successfully automated the deployment of AWS infrastructure using Terraform. I created a scalable and reusable configuration that provisions a VPC, subnet, security groups, and EC2 instance. This project strengthened my understanding of cloud infrastructure automation and best practices.