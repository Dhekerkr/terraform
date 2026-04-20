# Projet Terraform AWS — Application PHP Articles

## Description

Ce projet a pour objectif de déployer, avec **Terraform**, une infrastructure AWS pour une **application web PHP** connectée à une base de données relationnelle.

L’application permet d’ajouter des articles via un formulaire web, puis de les stocker dans une base de données **MariaDB/MySQL** hébergée sur **Amazon RDS**.

L’architecture réalisée suit le principe d’une infrastructure **hautement disponible**, avec séparation entre réseau public et privé, répartition du trafic, montée en charge automatique et base de données hébergée dans des sous-réseaux privés.

En complément, le projet prévoit l’intégration de **Amazon SES (Simple Email Service)** afin de permettre l’envoi d’un email lors de certaines actions applicatives, comme l’ajout d’un nouvel article.

---

## Objectifs du projet

Les objectifs principaux de ce travail sont les suivants :

- déployer une infrastructure AWS avec **Terraform**
- organiser le code Terraform en **modules**
- héberger une application **PHP**
- connecter l’application à une base **RDS**
- utiliser une architecture avec :
  - **VPC**
  - **subnets publics et privés**
  - **Internet Gateway**
  - **NAT Gateway**
  - **Application Load Balancer**
  - **Auto Scaling Group**
  - **EC2**
  - **RDS**
  - **S3**
  - **CloudWatch**
- ajouter un service AWS supplémentaire : **Amazon SES**

---

## Architecture du projet

L’architecture repose sur les éléments suivants :

- un **VPC** dédié
- **2 subnets publics** pour les composants exposés
- **2 subnets privés** pour les serveurs applicatifs et la base
- une **Internet Gateway** pour l’accès Internet des subnets publics
- une **NAT Gateway** pour permettre aux instances privées d’accéder à Internet
- un **Application Load Balancer (ALB)** pour répartir le trafic HTTP
- un **Auto Scaling Group (ASG)** pour gérer automatiquement plusieurs instances EC2
- des **instances EC2** pour exécuter l’application PHP
- une base **Amazon RDS MariaDB**
- un bucket **Amazon S3** pour stocker les fichiers de l’application
- des **alarmes CloudWatch** pour déclencher le scale in / scale out
- le service **Amazon SES** pour l’envoi d’emails

---

## Services AWS utilisés

### 1. Amazon VPC
Le VPC permet d’isoler le réseau de l’infrastructure.  
Il contient les sous-réseaux publics et privés nécessaires à l’architecture.

### 2. Public Subnets
Les subnets publics hébergent les ressources exposées, notamment :
- l’**Application Load Balancer**
- la **NAT Gateway**

### 3. Private Subnets
Les subnets privés hébergent :
- les **instances EC2**
- la **base de données RDS**

Cela améliore la sécurité en évitant d’exposer directement ces ressources à Internet.

### 4. Internet Gateway
Elle permet l’accès Internet aux ressources placées dans les subnets publics.

### 5. NAT Gateway
Elle permet aux instances privées d’accéder à Internet sans être exposées publiquement.

### 6. Application Load Balancer (ALB)
Le Load Balancer reçoit les requêtes des utilisateurs et les distribue vers les instances EC2 disponibles.

### 7. Auto Scaling Group (ASG)
L’ASG permet d’avoir plusieurs instances EC2 et d’adapter automatiquement leur nombre selon la charge.

### 8. Amazon EC2
Les instances EC2 exécutent :
- Apache / HTTP Server
- PHP
- l’application web

### 9. Amazon RDS
RDS héberge la base de données **MariaDB** utilisée par l’application pour stocker les articles.

### 10. Amazon S3
S3 est utilisé pour stocker les fichiers sources de l’application avant leur déploiement sur les instances EC2.

### 11. Amazon CloudWatch
CloudWatch est utilisé pour superviser l’utilisation CPU et déclencher les politiques d’auto scaling.

### 12. Amazon SES
Amazon SES a été choisi comme service complémentaire pour permettre l’envoi d’emails depuis l’application.

Exemple d’usage prévu :
- envoyer un email lorsqu’un nouvel article est ajouté
- notifier l’administrateur ou l’utilisateur
- illustrer l’intégration d’un service AWS simple dans une application web

---

## Structure du projet

Le projet est organisé en modules Terraform comme demandé :

```text
.
├── modules/
│   ├── alb_asg/
│   ├── cloudwatch_cpu_alarms/
│   ├── ec2_role_allow_s3/
│   ├── rds/
│   ├── s3/
│   └── vpc/
├── src/
├── keys/
├── vars.tf
├── main.tf
├── outputs.tf
├── terraform.tfvars
├── README.md
└── .gitignore