pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                echo 'Ecommerce source code checked out'
            }
        }

        stage('Build') {
            steps {
                sh 'mvn clean package -DskipTests'
            }
        }

        stage('Docker Build') {
            steps {
                sh 'docker build -t sujan200226/ecommerce:latest .'
            }
        }
    }
}
