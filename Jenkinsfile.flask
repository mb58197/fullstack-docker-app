pipeline {
    agent any

    environment {
        APP_DIR = '/var/www/apps/flask-backend'
    }

    stages {
        stage('Pull Code') {
            steps {
                dir("${APP_DIR}") {
                    git branch: 'main', url: 'https://github.com/mb58197/fullstack-docker-app'
                }
            }
        }
        stage('Install Dependencies') {
            steps {
                dir("${APP_DIR}") {
                    sh '''
                        python3 -m venv venv
                        . venv/bin/activate
                        pip install -r requirements.txt
                    '''
                }
            }
        }
        stage('Test') {
            steps {
                dir("${APP_DIR}") {
                    sh '. venv/bin/activate && python3 -m py_compile app.py'
                }
            }
        }
        stage('Restart Flask App') {
            steps {
                sh 'pm2 restart flask-backend'
            }
        }
    }
}
