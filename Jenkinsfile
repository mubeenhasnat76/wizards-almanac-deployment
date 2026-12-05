pipeline {
    agent any

    parameters {
        string(
            name: 'APP_VERSION',
            defaultValue: '1.0.0',
            description: 'Version tag for the application Docker image'
        )
    }

    environment {
        IMAGE_NAME = 'wizard-almanac'
        COMPOSE_PROJECT_NAME = 'devops-1-qadput-starter'
    }

    stages {
        stage('Validate Version') {
            steps {
                script {
                    if (!(params.APP_VERSION ==~ /^\d+\.\d+\.\d+$/)) {
                        error('Invalid version. Use format X.Y.Z, e.g. 1.0.0')
                    }
                }
                echo "Application version: ${params.APP_VERSION}"
            }
        }

        stage('Build Docker Image') {
            steps {
                sh """
                    docker build \
                        --build-arg APP_VERSION=${params.APP_VERSION} \
                        -t ${IMAGE_NAME}:${params.APP_VERSION} \
                        ./app
                """
            }
        }

        stage('Deploy with Docker Compose') {
            steps {
                withEnv(["APP_VERSION=${params.APP_VERSION}"]) {
                    sh """
                        docker compose -p ${COMPOSE_PROJECT_NAME} up -d
                    """
                }
            }
        }

        stage('Verify Deployment') {
            steps {
                sh 'docker compose -p devops-1-qadput-starter ps'
                echo "Deployment completed for version ${params.APP_VERSION}"
            }
        }
    }

    post {
        success {
            echo 'Wizard Almanac deployment successful!'
        }
        failure {
            echo 'Pipeline failed. Check the stage logs.'
        }
    }
}
