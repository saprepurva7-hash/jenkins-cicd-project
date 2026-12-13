
pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                echo 'Building Docker image...'
                bat 'docker build -t my-devops-website .'
            }
        }

        stage('Test') {
            steps {
                echo 'Testing Docker image...'
                bat 'docker image inspect my-devops-website'
            }
        }

        stage('Deploy') {
            steps {
                echo 'Deploying website...'

                script {
                    bat(returnStatus: true,
                        script: 'docker rm -f my-website')

                    bat 'docker run -d --name my-website -p 8082:80 my-devops-website'
                }
            }
        }
    }

    post {
        success {
            echo 'Docker CI/CD Pipeline completed successfully!'
        }
        failure {
            echo 'Pipeline failed!'
        }
    }
}
