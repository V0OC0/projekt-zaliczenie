pipeline {
    agent any
    stages {
        stage('Checkout') {
            steps {
                git credentialsId: 'gitlab-creds', url: 'http://192.168.1.30:8929/root/testy-projekt.git'
            }
        }
        stage('Test & Coverage') {
            steps {
                echo '>>> Tworzenie wirtualnego środowiska Python (Best Practice)...'
                sh 'python3 -m venv venv'
                
                echo '>>> Instalacja zależności w izolowanym środowisku...'
                sh './venv/bin/pip install pytest pytest-cov'
                
                echo '>>> Uruchamianie testów z analizą Code Coverage...'
                sh './venv/bin/pytest --cov=kalkulator --cov-report term-missing --cov-fail-under=80'
            }
        }
        stage('Deploy') {
            when {
                expression { currentBuild.result == null || currentBuild.result == 'SUCCESS' }
            }
            steps {
                sh './deploy.sh'
            }
        }
    }
}
