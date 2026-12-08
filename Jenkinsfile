pipeline {
    agent any

    triggers { pollSCM('H/5 * * * *') }

    options {
        disableConcurrentBuilds()
        timestamps()
        timeout(time: 15, unit: 'MINUTES')
    }

    environment {
        COMPOSE_PROJECT_NAME = 'proyecto-ci-jenkins'
    }

    stages {
        stage('Obtener codigo') {
            steps {
                checkout scm
                sh 'git log -1 --oneline'
            }
        }
        stage('Verificar herramientas') {
            steps {
                sh 'docker --version'
                sh 'docker compose version'
            }
        }
        stage('Construir y probar') {
            steps {
                sh 'bash ci/validar.sh'
            }
        }
    }
}
