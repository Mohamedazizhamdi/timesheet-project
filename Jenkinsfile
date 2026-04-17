pipeline {
    agent any

    tools {
        maven 'Maven'
    }

    stages {

        stage('GIT') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/Mohamedazizhamdi/timesheet-project.git'
            }
        }

        stage('COMPILATION') {
            steps {
                sh 'mvn clean compile'
            }
        }

        stage('ANALYSIS') {
            steps {
                sh '''
                    mvn sonar:sonar \
                    -Dsonar.projectKey=timesheet \
                    -Dsonar.host.url=http://localhost:9000 \
                    -Dsonar.login=TON_TOKEN
                '''
            }
        }
    }
}

