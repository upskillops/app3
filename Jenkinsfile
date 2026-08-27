pipeline {
    agent any

    parameters {
        string(name: 'APP_VERSION', defaultValue: '0.0', description: 'Version received from orchestrator')
    }

    stages {
        stage('Checkout') {
            steps {
                echo 'Simulated checkout for app3'
            }
        }

        stage('Update JSON') {
            steps {
                sh """
                    APP_VERSION="${APP_VERSION}" python3 -c '
import json
import os

version = os.environ["APP_VERSION"]

with open("config.json", "r") as f:
    data = json.load(f)

data["appVersion"] = version

with open("config.json", "w") as f:
    json.dump(data, f, indent=2)
    f.write("\\n")
'
                    cat config.json
                """
            }
        }

        stage('Mock Gradle Build') {
            steps {
                sh './gradlew clean build'
            }
        }
    }

    post {
        success {
            echo 'app3 SUCCESS with APP_VERSION=${params.APP_VERSION}'
        }
    }
}
