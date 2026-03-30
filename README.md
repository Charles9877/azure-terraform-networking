# ☁️ Azure Secure Networking with Terraform

## 📌 Project Overview
This project demonstrates **Infrastructure as Code (IaC)** by deploying a secure, automated networking environment in Microsoft Azure. It solves the real-world problem of setting up a "Secure Gate" for cloud applications.

## 🏗️ Architecture Components
* **Resource Group:** Logical container for the Smart Campus project.
* **Virtual Network (VNet):** Private 10.0.0.0/16 address space.
* **Subnet:** Dedicated tier for web services.
* **Network Security Group (NSG):** Firewall rules allowing only Port 80 (HTTP) traffic.
* **Public IP & NIC:** Infrastructure ready to host a live web server.

## 🛠️ How to Run
1. `az login`
2. `terraform init`
3. `terraform plan`
4. `terraform apply`