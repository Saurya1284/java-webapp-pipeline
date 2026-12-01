pipeline {
    agent any

    tools {
        jdk 'JDK25'
    }

    stages {
        stage('Checkout') {
            steps {
                echo 'Source code checked out from GitHub'
            }
        }

        stage('Build') {
            steps {
                bat 'mvn clean package'
            }
        }

        stage('Docker Build') {
            steps {
                bat 'docker build -t java-webapp-pipeline:1.0 .'
            }
        }

        stage('Docker Push') {
            steps {
                echo 'Docker image will be pushed here'
            }
        }

        stage('Deploy') {
            steps {
                echo 'Application will be deployed to Kubernetes'
            }
        }
    }
}
