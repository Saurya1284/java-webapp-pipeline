# Java WebApp Pipeline

A Java web application built using Maven and deployed using
Docker, Jenkins, and Kubernetes.

## Technologies
- Java 25
- Apache Maven 3.9.12
- Jakarta Servlet API
- Apache Tomcat 11
- Docker
- Jenkins
- Kubernetes

## Build the Application

Run:

mvn clean package

The WAR file is generated inside the target directory.

## Docker

Build the image:

docker build -t java-webapp-pipeline:1.0 .

Run the container:

docker run -d -p 8081:8080 java-webapp-pipeline:1.0

Access the application:

http://localhost:8081

## Project Structure

- src/: Java source code and web resources
- pom.xml: Maven configuration
- Dockerfile: Docker image configuration
- Jenkinsfile: CI/CD pipeline
- k8s/: Kubernetes manifests
