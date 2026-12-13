
pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                echo 'Building the website...'
                echo 'Website build completed!'
            }
        }

        stage('Test') {
            steps {
                echo 'Testing the website...'
                echo 'Website test completed!'
            }
        }

        stage('Deploy') {
            steps {
                echo 'Deploying the website...'
                echo 'Website deployed successfully!'
            }
        }
    }

    post {
        success {
            echo 'Congratulations! CI/CD Pipeline Successful!'
        }
        failure {
            echo 'Pipeline Failed!'
        }
    }
}
