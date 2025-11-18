pipeline {
  agent any

  environment {
    REGION = "ap-south-1"
    ECR_URI = "<AWS_ACCOUNT_ID>.dkr.ecr.${env.REGION}.amazonaws.com/3tier-eks"
    IMAGE = "3tier-eks"
    KUBE_CLUSTER = "3tier-eks"
  }

  stages {
    stage('Checkout') {
      steps { git url: 'https://github.com/<you>/<repo>.git', branch: 'main' }
    }

    stage('Build & Tag') {
      steps {
        sh 'docker build -t $IMAGE ./3tier-eks-app'
        sh 'docker tag $IMAGE:latest $ECR_URI:latest'
      }
    }

    stage('Login & Push to ECR') {
      steps {
        withCredentials([usernamePassword(credentialsId: 'AWS_CREDENTIALS', usernameVariable: 'AWS_ID', passwordVariable: 'AWS_SECRET')]) {
          sh '''
            aws ecr get-login-password --region $REGION | docker login --username AWS --password-stdin $ECR_URI
            docker push $ECR_URI:latest
          '''
        }
      }
    }

    stage('Deploy to EKS') {
      steps {
        sh '''
          aws eks update-kubeconfig --name $KUBE_CLUSTER --region $REGION
          kubectl set image deployment/php-app php-app=$ECR_URI:latest --record || kubectl apply -f k8s/
        '''
      }
    }
  }
}
