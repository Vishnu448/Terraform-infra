pipeline {
    agent any

    environment {
        AWS_REGION   = "ap-south-1"
        TF_VERSION   = "1.5.7"
        TF_BUCKET    = "skillorea-terraform-statefiles-backup"
        TF_KEY       = "global/terraform.tfstate"
        TF_DIR       = "./"
    }

    options {
        timestamps()
    }

    stages {

        stage('Checkout') {
            steps {
                echo "📦 Checking out code from GitHub..."
                checkout scm
            }
        }

        stage('Setup Terraform') {
            steps {
                echo "⚙️ Installing Terraform ${env.TF_VERSION}"
                sh '''
                if ! terraform -version | grep ${TF_VERSION}; then
                    echo "⬇️ Downloading Terraform ${TF_VERSION}..."
                    curl -fsSL https://releases.hashicorp.com/terraform/${TF_VERSION}/terraform_${TF_VERSION}_linux_amd64.zip -o terraform.zip
                    unzip -o terraform.zip
                    mv terraform /usr/local/bin/ 2>/dev/null || mv terraform /usr/bin/ 2>/dev/null || true
                    rm -f terraform.zip
                fi
                terraform -version || ./terraform -version
                '''
            }
        }

        stage('Terraform Init') {
            steps {
                dir("${TF_DIR}") {
                    sh '''
                    echo "🚀 Initializing Terraform backend..."
                    terraform init \
                        -backend-config="bucket=${TF_BUCKET}" \
                        -backend-config="key=${TF_KEY}" \
                        -backend-config="region=${AWS_REGION}" \
                        -reconfigure
                    '''
                }
            }
        }

        stage('Terraform Validate') {
            steps {
                dir("${TF_DIR}") {
                    sh '''
                    echo "🔍 Validating Terraform configuration..."
                    terraform validate
                    '''
                }
            }
        }

        stage('Terraform Plan') {
            steps {
                dir("${TF_DIR}") {
                    sh '''
                    echo "🧠 Generating Terraform plan..."
                    terraform plan -var-file=terraform.tfvars -out=tfplan
                    '''
                }
            }
        }

        stage('Approval') {
            when {
                expression { env.BRANCH_NAME == 'main' || env.BRANCH_NAME == 'master' }
            }
            steps {
                script {
                    timeout(time: 10, unit: 'MINUTES') {
                        input message: "🚨 Approve Terraform Apply?"
                    }
                }
            }
        }

        stage('Terraform Apply') {
            when {
                expression { env.BRANCH_NAME == 'main' || env.BRANCH_NAME == 'master' }
            }
            steps {
                dir("${TF_DIR}") {
                    sh '''
                    echo "🏗️ Applying Terraform changes..."
                    terraform apply -auto-approve tfplan
                    '''
                }
            }
        }
    }
}
