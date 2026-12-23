
pipeline {

    agent any

    stages {

        stage('Checkout') {
            steps {
                echo 'Downloading source code from GitHub'
                checkout scm
            }
        }

        stage('Check Docker') {
            steps {
                sh 'docker --version'
            }
        }

        stage('Build Docker Image') {
            steps {
                echo 'Building Java Docker image'

                sh 'docker build -t java-hello-app:latest .'
            }
        }

        stage('Deploy Container') {
            steps {
                echo 'Deploying Java application'

                sh '''
                    docker rm -f java-hello-container || true

                    docker run --name java-hello-container \
                        java-hello-app:latest
                '''
            }
        }

    }

}
