pipeline {
    agent any
    
    environment {
    DOCKERHUB_USERNAME = 'saurya019'
    }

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
                 bat 'docker build -t %DOCKERHUB_USERNAME%/java-webapp-pipeline:1.0 .'
            }
        }

        stage('Docker Push') {
            steps {
                withCredentials([usernamePassword(
            credentialsId: 'dockerhub-creds',
            usernameVariable: 'DOCKER_USER',
            passwordVariable: 'DOCKER_PASS'
        )]) {
            bat 'docker login -u %DOCKER_USER% -p %DOCKER_PASS%'
            bat 'docker push %DOCKERHUB_USERNAME%/java-webapp-pipeline:1.0'
        }
            }
        }

      stage('Kubernetes Check') {
          steps {
              withCredentials([file(
              credentialsId: 'kubeconfig',
              variable: 'KUBECONFIG'
        )]) {
            bat 'kubectl version --client'
            bat 'kubectl get nodes'
         }
      }
  }

       stage('Deploy to Kubernetes') {
    steps {
        withCredentials([file(
            credentialsId: 'kubeconfig',
            variable: 'KUBECONFIG'
        )]) {
            bat 'kubectl apply -f k8s/deployment.yaml'
            bat 'kubectl apply -f k8s/service.yaml'
            bat 'kubectl rollout status deployment/java-webapp'
        }
    }
}

        stage('Verify Deployment') {
    steps {
        withCredentials([file(
            credentialsId: 'kubeconfig',
            variable: 'KUBECONFIG'
        )]) {
            bat 'kubectl get deployments'
            bat 'kubectl get pods'
            bat 'kubectl get services'
        }
    }
}

stage('Application Test') {
    steps {
        withCredentials([file(
            credentialsId: 'kubeconfig',
            variable: 'KUBECONFIG'
        )]) {
            script {
                bat 'start /B kubectl port-forward service/java-webapp-service 8082:8080'
                sleep 5
                bat 'curl -f http://localhost:8082'
            }
        }
    }
}     
   
        stage('Deploy') {
            steps {
                echo 'Application will be deployed to Kubernetes'
            }
        }
    }
}
