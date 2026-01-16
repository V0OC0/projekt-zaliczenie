pipeline {
    agent any
    stages {
        stage('Checkout') {
            steps {
                git credentialsId: 'gitlab-creds', url: 'http://192.168.1.30.8929/root/testy-projekt.git'
            }
        }
	stage('Test & Coverage') {
            steps {
                echo 'Instalacja zaleznosci'
                sh 'pip install pytest pytest-cov'
                
                echo 'Uruchamianie testów z analizą Code Coverage'
                // --cov-fail-under=80 failuje pipeline, jeśli pokrycie < 80%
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
