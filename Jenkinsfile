pipeline {
  agent any

  environment {
    REGISTRY = "docker.io/my-org"
    IMAGE_NAME = "online-boutique-frontend"
    KUBECONFIG = "${env.WORKSPACE}/.kube/config"
  }

  stages {
    stage('Checkout') {
      steps {
        checkout scm
      }
    }

    stage('Build') {
      steps {
        script {
          sh 'docker build -t ${REGISTRY}/${IMAGE_NAME}:latest ./src/frontend'
        }
      }
    }

    stage('Unit Test') {
      parallel {
        stage('Go Tests') {
          steps {
            sh 'cd src/shippingservice && go test ./...'
          }
        }
        stage('C# Tests') {
          steps {
            sh 'dotnet test src/cartservice/'
          }
        }
      }
    }

    stage('Push Image') {
      when {
        expression { env.BRANCH_NAME == 'main' }
      }
      steps {
        sh 'docker push ${REGISTRY}/${IMAGE_NAME}:latest'
      }
    }

    stage('Deploy to Kubernetes') {
      steps {
        sh 'kubectl apply -f k8s/deployment.yaml'
      }
    }
  }

  post {
    always {
      echo 'Pipeline finished.'
    }
  }
}
