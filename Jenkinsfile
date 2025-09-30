pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                git 'https://github.com/soezayyarlin/day5'
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    docker.build("nginx-motivation")
                }
            }
        }

        stage('Run Container') {
            steps {
                script {
                    // Stop any previous container
                    sh 'docker rm -f nginx-motivation || true'
                    // Run new container
                    sh 'docker run -d -p 8080:80 --name nginx-motivation nginx-motivation'
                }
            }
        }
    }
}

