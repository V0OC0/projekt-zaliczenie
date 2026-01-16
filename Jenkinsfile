pipeline {
    agent any
    stages {
        stage('Checkout') {
            steps {
                // To jest Twój aktualny, działający adres (z portem 8929):
                git credentialsId: 'gitlab-creds', url: 'http://192.168.1.30:8929/root/testy-projekt.git'
            }
        }
        stage('Test & Coverage') {
            steps {
                echo '>>> Instalacja zaleznosci'
                sh 'pip install pytest pytest-cov'
                
                echo '>>> Uruchamianie testów z analizą Code Coverage'
                // To jest wymóg na 5.0:
                sh 'pytest --cov=kalkulator --cov-report term-missing --cov-fail-under=80'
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
