
pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                echo 'Building website...'
                bat 'docker build -t my-devops-website .'
            }
        }

        stage('Test') {
            steps {
                echo 'Testing website...'
                bat 'docker image inspect my-devops-website'
            }
        }

        stage('Deploy') {
            steps {
                echo 'Deploying website...'
                bat '''
                docker rm -f my-website || exit /b 0
                docker run -d -p 8082:80 --name my-website my-devops-website
                '''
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
