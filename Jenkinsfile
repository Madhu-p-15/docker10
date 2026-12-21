

pipeline {
    agent any

    environment {
        REGISTRY = "localhost:5000"
        IMAGE_NAME = "abh-app"
        DOCKER = "C:\\Users\\STUDENT\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin\\docker.exe"
    }

    stages {

        stage('1. Checkout Code') {
            steps {
                checkout scm
            }
        }

        stage('2. Application Build & Test') {
            steps {
                bat 'C:\\Users\\STUDENT\\AppData\\Local\\Programs\\Python\\Python314\\python.exe first.py'
            }
        }

        stage('3. Verify Docker') {
            steps {
                bat "\"${DOCKER}\" --version"
            }
        }

        stage('4. Build & Tag Docker Image') {
            steps {
                bat "\"${DOCKER}\" build -t ${REGISTRY}/${IMAGE_NAME}:${BUILD_NUMBER} ."
            }
        }

        stage('5. Push Image to Registry') {
            steps {
                bat "\"${DOCKER}\" push ${REGISTRY}/${IMAGE_NAME}:${BUILD_NUMBER}"
            }
        }

        stage('6. Verify Docker Image') {
            steps {
                bat "\"${DOCKER}\" images"
            }
        }
    }

    post {
        success {
            echo "SUCCESS: Docker image built and pushed to local registry!"
            echo "Image: ${REGISTRY}/${IMAGE_NAME}:${BUILD_NUMBER}"
        }

        failure {
            echo "FAILED: Check Jenkins Console Output."
        }
    }
}
