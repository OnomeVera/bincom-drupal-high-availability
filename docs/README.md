# Highly Available Drupal Application on AWS

### BINCOM ACADEMY – DevOps / Infrastructure & Cloud Engineering Assessment

**Project:** Infrastructure Automation and Deployment of a Highly Available Drupal Application Across Multiple AWS Availability Zones.

**Author:** Onome Vera Oviero

**Role:** DevOps Engineer | Cloud Engineer | Infrastructure Automation

---

## 1. Project Overview

This project demonstrates the design, provisioning, deployment, automation, monitoring and management of a highly available Drupal web application hosted on Amazon Web Services (AWS).

The infrastructure is provisioned using **Terraform**, while **Ansible** automates server configuration and application deployment.

The application is designed to operate across multiple AWS Availability Zones, using an Application Load Balancer to distribute incoming traffic between application servers.

Amazon RDS provides managed MySQL database services, while Amazon EFS provides shared storage for Drupal files across application servers.

Docker and Docker Compose support application containerization and local development, while GitHub Actions automates continuous integration and deployment.

Prometheus, Grafana and Amazon CloudWatch provide infrastructure monitoring, metrics collection and operational visibility.

### Project Objectives

- Provision cloud infrastructure using Terraform.
- Deploy infrastructure across at least two Availability Zones.
- Configure multiple Drupal application servers.
- Implement managed MySQL database services.
- Configure load balancing and automatic scaling.
- Automate server configuration using Ansible.
- Containerize the application using Docker.
- Implement CI/CD using GitHub Actions.
- Monitor infrastructure and application performance.
- Demonstrate high availability, fault tolerance and disaster recovery.

---

## 2. Architecture Overview

The solution follows a multi-tier AWS architecture designed to improve availability, scalability, security and maintainability.

### Infrastructure Components

| Component | AWS Service / Technology | Purpose |
|---|---|---|
| Cloud Provider | AWS | Cloud infrastructure |
| Infrastructure as Code | Terraform | Automated provisioning |
| Configuration Management | Ansible | Server configuration |
| Networking | Amazon VPC | Network isolation |
| Availability | Multiple Availability Zones | Fault tolerance |
| Compute | Amazon EC2 | Drupal application servers |
| Load Balancing | Application Load Balancer | Traffic distribution |
| Auto Scaling | EC2 Auto Scaling | Automatic capacity management |
| Database | Amazon RDS MySQL | Managed database |
| Shared Storage | Amazon EFS | Shared Drupal files |
| Web Server | Apache | HTTP request handling |
| Application | Drupal | Content management system |
| Runtime | PHP | Application execution |
| Containerization | Docker | Application packaging |
| Local Development | Docker Compose | Multi-container development |
| CI/CD | GitHub Actions | Automated workflows |
| Monitoring | Prometheus | Metrics collection |
| Visualization | Grafana | Monitoring dashboards |
| Cloud Monitoring | Amazon CloudWatch | AWS metrics and logs |
| Version Control | Git and GitHub | Source code management |

### Architecture Diagram

The intended traffic flow is:

```text
                   INTERNET USERS
                         |
                         |
                 APPLICATION LOAD
                     BALANCER
                         |
              -----------------------
              |                     |
         AVAILABILITY ZONE A   AVAILABILITY ZONE B
              |                     |
          EC2 SERVER 1           EC2 SERVER 2
              |                     |
              -----------+----------
                         |
                  DRUPAL APPLICATION
                         |
              -----------------------
              |                     |
          AMAZON RDS             AMAZON EFS
          MYSQL DATABASE         SHARED FILES
              |
         AUTOMATED BACKUPS
```

Additional infrastructure services include:

- Amazon VPC.
- Public and private subnets.
- Internet Gateway.
- Route tables.
- Security groups.
- EC2 Auto Scaling Group.
- CloudWatch monitoring and logging.

---

## 3. Repository Structure

```text
bincom-drupal-high-availability/
│
├── terraform/
│   ├── providers.tf
│   ├── variables.tf
│   ├── main.tf
│   ├── networking.tf
│   ├── security.tf
│   ├── compute.tf
│   ├── database.tf
│   ├── storage.tf
│   ├── outputs.tf
│   └── terraform.tfvars.example
│
├── ansible/
│   ├── ansible.cfg
│   ├── inventory.aws_ec2.yml
│   ├── requirements.yml
│   ├── playbooks/
│   │   ├── site.yml
│   │   └── deploy.yml
│   └── templates/
│       ├── apache-drupal.conf.j2
│       └── settings.php.j2
│
├── docker/
│   ├── Dockerfile
│   └── docker-compose.yml
│
├── app/
│   └── README.md
│
├── monitoring/
│   ├── docker-compose.yml
│   ├── prometheus/
│   │   └── prometheus.yml
│   └── grafana/
│       ├── dashboards/
│       └── provisioning/
│
├── tests/
│   └── smoke-test.sh
│
├── .github/
│   └── workflows/
│       └── ci-cd.yml
│
├── docs/
│   ├── architecture.md
│   ├── deployment.md
│   ├── testing.md
│   ├── presentation.md
│   └── screenshots/
│
├── .gitignore
└── README.md
```

---

## 4. Prerequisites

The following tools are required to reproduce the project:

| Tool | Purpose |
|---|---|
| AWS Account | Cloud infrastructure |
| Terraform | Infrastructure provisioning |
| AWS CLI | AWS resource management |
| Ansible | Configuration automation |
| Docker | Containerization |
| Docker Compose | Local development |
| Git | Version control |
| GitHub Account | Source control and CI/CD |
| Python 3 | Ansible runtime |
| VS Code | Development environment |

Recommended operating environment:

- Windows 11 with WSL2 Ubuntu, or Linux.
- Ubuntu 24.04 LTS.
- Terraform 1.6 or later.
- AWS CLI v2.
- Ansible.
- Docker Desktop or Docker Engine.

---

## 5. AWS Infrastructure Provisioning with Terraform

Terraform provisions the required AWS infrastructure.

### Resources Provisioned

1. Virtual Private Cloud (VPC).
2. Public application subnets across two Availability Zones.
3. Private database subnets across two Availability Zones.
4. Internet Gateway.
5. Route tables.
6. Security groups.
7. EC2 Launch Template.
8. EC2 Auto Scaling Group.
9. Application Load Balancer.
10. Target Group and Listener.
11. Amazon RDS MySQL.
12. Amazon EFS.
13. EFS mount targets.
14. Auto Scaling policies.
15. CloudWatch log group.

### Configuration

Navigate to the Terraform directory:

```bash
cd terraform
```

Initialize Terraform:

```bash
terraform init
```

Format the configuration:

```bash
terraform fmt -recursive
```

Validate the configuration:

```bash
terraform validate
```

Review the infrastructure plan:

```bash
terraform plan
```

Provision the infrastructure:

```bash
terraform apply
```

Retrieve the Application Load Balancer DNS name:

```bash
terraform output -raw alb_dns_name
```

### Infrastructure Configuration

Sensitive values should be supplied securely through variables or a secret-management system.

Do not commit:

- AWS access keys.
- Database passwords.
- Private SSH keys.
- Terraform state files.
- Sensitive `.tfvars` files.

For production use, configure an encrypted remote Terraform backend with state locking.

---

## 6. Server Configuration with Ansible

Ansible automates the configuration of the Drupal application servers.

### Configuration Tasks

- Discover EC2 instances dynamically using AWS inventory.
- Update Ubuntu packages.
- Install Apache.
- Install PHP and required PHP extensions.
- Install Composer.
- Install Drupal.
- Configure Apache virtual hosts.
- Configure the MySQL database connection.
- Mount Amazon EFS.
- Configure Drupal file permissions.
- Restart and enable Apache.

### Install Ansible Dependencies

```bash
ansible-galaxy collection install -r requirements.yml
```

### Verify Dynamic Inventory

```bash
ansible-inventory --graph
```

### Test Server Connectivity

```bash
ansible role_drupal-app -m ping
```

### Execute the Configuration Playbook

```bash
ansible-playbook playbooks/site.yml
```

The playbook is designed to configure all discovered application servers.

---

## 7. Drupal Application

Drupal is deployed as the web application.

### Application Components

- Apache HTTP Server.
- PHP runtime.
- Drupal CMS.
- MySQL database.
- Shared EFS file storage.

### Application Requirements

- Drupal application code must be available on every application server.
- Database credentials must be securely configured.
- Application servers must connect to the managed RDS database.
- Uploaded files must be stored in shared EFS storage.
- Application health checks must return HTTP 200.

### Health Check

The application exposes a health endpoint:

```text
/health
```

This endpoint is used by the Application Load Balancer to determine whether an application server is healthy.

---

## 8. Containerization with Docker

Docker provides a consistent application environment.

### Docker Components

- Drupal application container.
- MySQL database container.
- Persistent Docker volumes.
- Docker networking.

### Build the Docker Image

```bash
cd docker

docker compose build
```

### Start the Application

```bash
docker compose up -d
```

### Verify Running Containers

```bash
docker ps
```

### Access the Application

```text
http://localhost:8080
```

### View Container Logs

```bash
docker compose logs
```

### Stop the Application

```bash
docker compose down
```

Docker Compose is used for local development and testing. The AWS EC2 deployment is managed separately.

---

## 9. Continuous Integration and Continuous Deployment

GitHub Actions automates the software delivery process.

### Pipeline Stages

1. Source code checkout.
2. Terraform formatting and validation.
3. Ansible syntax validation.
4. Docker image build.
5. Automated tests.
6. Docker image publishing.
7. Staging deployment.
8. Staging smoke tests.
9. Manual production approval.
10. Production deployment.

### Workflow Location

```text
.github/workflows/ci-cd.yml
```

### Pipeline Trigger

The pipeline is triggered by:

- Pushes to the main branch.
- Pull requests targeting the main branch.
- Manual workflow dispatch.

### CI/CD Security

GitHub Actions should authenticate to AWS using OpenID Connect (OIDC), with restricted IAM permissions.

Docker Hub credentials should be stored in GitHub repository secrets.

Production deployment should require an approval gate.

---

## 10. Monitoring and Logging

Monitoring provides operational visibility into the infrastructure and application.

### Monitoring Technologies

**Amazon CloudWatch**

Used for monitoring AWS resources, including:

- EC2 CPU utilization.
- RDS database performance.
- Application Load Balancer request counts.
- HTTP error responses.
- Auto Scaling activities.
- Application logs.

**Prometheus**

Used to collect and store metrics from monitored servers and services.

**Grafana**

Used to visualize metrics and build monitoring dashboards.

### Key Metrics

| Metric | Description |
|---|---|
| CPU Utilization | Processor usage |
| Memory Utilization | RAM consumption |
| Disk Utilization | Available storage |
| Request Rate | Incoming HTTP requests |
| Response Time | Application latency |
| HTTP Error Rate | Failed requests |
| Database Connections | Active database connections |
| Database Latency | Database response time |
| Load Balancer Health | Healthy and unhealthy targets |

### Alerting

The monitoring solution should generate alerts for:

- High CPU utilization.
- High memory usage.
- Low disk space.
- Database connection failures.
- Unhealthy application servers.
- Increased HTTP 5xx errors.

---

## 11. High Availability and Fault Tolerance

The infrastructure is designed to minimize downtime and maintain application availability.

### Multi-AZ Deployment

Application servers are distributed across at least two Availability Zones.

### Load Balancing

The Application Load Balancer distributes incoming HTTP requests between healthy application servers.

### Auto Scaling

The EC2 Auto Scaling Group maintains a minimum of two application servers and can scale out according to configured policies.

### Database Availability

Amazon RDS provides managed MySQL database services and automated backups.

Multi-AZ database deployment can be enabled for automatic database failover.

### Shared Storage

Amazon EFS provides shared storage for Drupal uploaded files, allowing application servers to access the same content.

### Disaster Recovery

Recovery strategies include:

- Automatic replacement of failed EC2 instances.
- Load balancing across healthy application servers.
- RDS automated backups.
- Database restoration procedures.
- EFS backup and recovery.
- Application rollback procedures.

---

## 12. Testing and Validation

Testing is performed to verify the reliability and correctness of the infrastructure.

### Terraform Validation

```bash
terraform fmt -check -recursive
terraform validate
terraform plan
```

### Ansible Validation

```bash
ansible-inventory --graph

ansible role_drupal-app -m ping

ansible-playbook playbooks/site.yml --syntax-check
```

### Docker Validation

```bash
docker compose up -d

docker ps

docker compose logs
```

### Application Smoke Test

```bash
chmod +x tests/smoke-test.sh

./tests/smoke-test.sh http://YOUR-LOAD-BALANCER-DNS
```

### High Availability Tests

The following scenarios should be demonstrated:

1. Accessing Drupal through the Application Load Balancer.
2. Confirming that both application servers are healthy.
3. Testing traffic distribution.
4. Terminating one application server and observing automatic replacement.
5. Confirming application availability during server replacement.
6. Verifying shared file access across application servers.
7. Verifying database connectivity.
8. Testing database backup and restoration.
9. Verifying CI/CD pipeline execution.
10. Confirming monitoring dashboards and alerts.

Test results and screenshots should be documented in the `docs/` directory.

---

## 13. Security Considerations

Security is an important part of the architecture.

The project incorporates the following security practices:

- Database instances are not publicly accessible.
- Database access is restricted to application servers.
- SSH access is restricted to the administrator's IP during the initial lab deployment.
- Sensitive credentials are excluded from Git.
- Terraform state files are excluded from source control.
- Database storage encryption is enabled.
- GitHub Actions secrets are used for sensitive CI/CD credentials.
- AWS IAM permissions should follow least-privilege principles.
- Production deployments should use HTTPS.
- AWS Systems Manager should be preferred over public SSH access.
- GitHub Actions should use OIDC for AWS authentication.

---

## 14. Cost Management

AWS resources may incur charges while running.

Cost management measures include:

- Using appropriately sized EC2 instances.
- Using suitable RDS instance classes.
- Monitoring AWS spending with budgets and alerts.
- Avoiding unnecessary NAT Gateway deployment.
- Limiting CloudWatch log retention.
- Destroying unused infrastructure after testing.

To remove Terraform-managed resources after testing:

```bash
terraform destroy
```

Always verify that backups or important project evidence have been retained before destroying resources.

---

## 15. Screenshots and Evidence

Project evidence will be stored in:

```text
docs/screenshots/
```

Recommended evidence:

| Screenshot | Evidence |
|---|---|
| Terraform Apply | Successful provisioning |
| AWS VPC | Network architecture |
| Subnets | Multi-AZ networking |
| EC2 Console | Application servers |
| ALB Target Group | Healthy application targets |
| RDS Console | Managed database |
| EFS Console | Shared storage |
| Ansible Output | Configuration automation |
| Drupal Homepage | Application deployment |
| Docker Containers | Containerization |
| GitHub Actions | CI/CD execution |
| Prometheus | Metrics collection |
| Grafana | Monitoring dashboards |
| Auto Scaling | Fault tolerance demonstration |

---

## 16. Project Deliverables

| Deliverable | Description |
|---|---|
| Terraform | AWS infrastructure provisioning |
| Ansible | Application server configuration |
| Dockerfile | Application containerization |
| Docker Compose | Local development |
| GitHub Actions | CI/CD workflows |
| Prometheus | Metrics collection |
| Grafana | Monitoring dashboards |
| CloudWatch | AWS monitoring and logging |
| Documentation | Architecture and deployment guides |
| Presentation | Technical project demonstration |

---

## 17. Future Improvements

Potential enhancements include:

- Deploying Drupal containers to Amazon EKS.
- Implementing HTTPS with AWS Certificate Manager.
- Introducing AWS Secrets Manager.
- Implementing centralized logging with the ELK stack.
- Implementing automated blue-green or canary deployments.
- Integrating vulnerability scanning into CI/CD.
- Implementing cross-region disaster recovery.
- Automating Drupal installation and database migrations.
- Implementing infrastructure security scanning.
- Introducing Terraform reusable modules and separate staging/production environments.

---

## 18. Conclusion

This project demonstrates the practical application of DevOps and Cloud Engineering principles through infrastructure automation, configuration management, containerization, continuous delivery, monitoring and high availability.

By combining Terraform, Ansible, AWS, Docker, GitHub Actions, Prometheus and Grafana, the solution establishes an automated and scalable foundation for hosting a Drupal application.

The project also demonstrates the importance of infrastructure reliability, security, observability, cost management and disaster recovery in modern cloud environments.

---

## Author

**Onome Vera Oviero**

DevOps Engineer | Cloud Engineer | Infrastructure Automation

GitHub: https://github.com/OnomeVera

LinkedIn: https://linkedin.com/in/onome-oviero

**BINCOM ACADEMY – DevOps/Infrastructure & Cloud Engineering Assessment**