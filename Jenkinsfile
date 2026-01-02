pipeline {
    agent any
    stages {
        stage('Checkout') {
            steps {
                // Poniżej wstaw swój URL i ID poświadczeń z oryginalnego projektu [cite: 127]
                git credentialsId: 'gitlab-creds', url: 'http://192.168.1.173:8080/root/repo.git'
            }
        }
        stage('Test & Coverage') {
            steps {
                echo '>>> Uruchamianie testów z analizą Code Coverage...'
                // Uruchomienie pytest z modułem cov.
                // --cov=kalkulator : sprawdza pokrycie w pliku kalkulator.py
                // --cov-fail-under=80 : failuje pipeline, jeśli pokrycie < 80%
                sh 'pytest --cov=kalkulator --cov-report term-missing --cov-fail-under=80'
            }
        }
        stage('Deploy') {
            when {
                // Uruchom tylko jeśli testy przeszły pomyślnie [cite: 138]
                expression { currentBuild.result == null || currentBuild.result == 'SUCCESS' }
            }
            steps {
                sh './deploy.sh'
            }
        }
    }
}
