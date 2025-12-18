This project is created for learning and practicing Terraform with Microsoft Azure.

What the project does:
- Creates an Azure Resource Group
- Creates a Virtual Network and Subnet
- Configures a Network Security Group allowing HTTP (port 80)
- Provisions a Linux Virtual Machine (Ubuntu 22.04)
- Uses cloud-init (custom_data) to:
    - Install Nginx automatically
    - Deploy a custom HTML page
- Exposes the application via a Public IP
- Added SSH key authentication for the VM access

Prerequisites:
- Terraform ~> 1.9.0
- Azure CLI (authenticated)
- Azure subscription

How to deploy:
1) terraform init
2) terraform plan
3) terraform apply

How to access the application:
1) Get the Public IP by running "terraform output"
2) Open the app in a browser by using "http://<PUBLIC-IP>

How to access the VM via SSH from your workstation:
1) Generate a private/public SSH key and edit the needed fields in the code accordingly
2) Get the Public IP by running "terraform output"
3) Run "ssh -i <LOCATION OF PRIVATE KEY> <USER>@<PUBLIC_IP>"


Cleanup:
- To remove all Azure resources run "terraform destroy" 