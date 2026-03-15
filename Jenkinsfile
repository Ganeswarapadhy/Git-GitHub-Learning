pipeline {
    agent any
    stages {
        stage('Checkout') {
            steps { checkout scm }
        }
        stage('Security Scan (SAST)') {
            steps {
                // Bandit scans Python code for security issues
                sh 'pip install bandit && bandit -r app.py'
            }
        }
        stage('Docker Build') {
            steps {
                sh 'docker build -t flask-hello-world:latest .'
            }
        }
        stage('Vulnerability Scan (Trivy)') {
            steps {
                // Scans the Docker image for CVEs
                sh 'trivy image flask-hello-world:latest'
            }
        }
        stage('Deploy') {
    steps {
        script {
            // Force remove the old container so the new one can take Port 5000
            sh 'docker rm -f flask_app || true' 
            
            // Run the fresh build
            sh 'docker run -d -p 5000:5000 --name flask_app dev_sec_ops_practical:latest'
        }
    }
}
        }
    }
}