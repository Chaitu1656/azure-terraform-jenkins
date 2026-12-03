pipeline {
    agent any

    environment {
        ARM_USE_MSI         = 'true'
        ARM_SUBSCRIPTION_ID = '3c2c1f81-65a4-439d-b574-968d35747567'
        TF_IN_AUTOMATION    = 'true'
    }

    parameters {
        choice(name: 'ACTION', choices: ['apply', 'destroy'], description: 'Choose Terraform action')
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Terraform Init & Validate') {
            steps {
                sh 'terraform fmt -check -diff || true'
                sh 'terraform init -input=false'
                sh 'terraform validate'
            }
        }

        stage('Terraform Plan') {
            steps {
                script {
                    if (params.ACTION == 'destroy') {
                        sh 'terraform plan -destroy -out=tfplan -input=false'
                    } else {
                        sh 'terraform plan -out=tfplan -input=false'
                    }
                }
            }
        }

        stage('Approval') {
            steps {
                input message: "Approve Terraform ${params.ACTION}?", ok: 'Proceed'
            }
        }

        stage('Terraform Apply / Destroy') {
            steps {
                sh 'terraform apply -input=false tfplan'
            }
        }
    }

    post {
        always {
            sh 'rm -f tfplan'
        }
    }
}
