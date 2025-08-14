#!/bin/bash

# ValueLadder Infrastructure Deployment Script
# This script deploys the complete infrastructure (networking + database)

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_header() {
    echo -e "${BLUE}================================${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}================================${NC}"
}

# Function to check prerequisites
check_prerequisites() {
    print_header "Checking Prerequisites"
    
    # Check if we're in the right directory
    if [ ! -f "terraform/main.tf" ]; then
        print_error "terraform/main.tf not found. Please run this script from your project root."
        exit 1
    fi
    
    # Check if Terraform is installed
    if ! command -v terraform &> /dev/null; then
        print_error "Terraform is not installed. Please install Terraform first."
        exit 1
    fi
    
    # Check if gcloud is installed and authenticated
    if ! command -v gcloud &> /dev/null; then
        print_error "Google Cloud SDK is not installed. Please install gcloud first."
        exit 1
    fi
    
    # Check if user is authenticated
    if ! gcloud auth list --filter=status:ACTIVE --format="value(account)" | grep -q .; then
        print_error "Not authenticated with Google Cloud. Please run 'gcloud auth login' first."
        exit 1
    fi
    
    print_status "All prerequisites are met!"
}

# Function to initialize Terraform
init_terraform() {
    print_header "Initializing Terraform"
    
    # Change to terraform directory
    cd terraform
    
    # Initialize Terraform
    terraform init
    
    # Return to root directory
    cd ..
    
    print_status "Terraform initialized successfully!"
}

# Function to plan deployment
plan_deployment() {
    print_header "Planning Infrastructure Deployment"
    
    # Change to terraform directory
    cd terraform
    
    # Plan the deployment
    terraform plan -out=../plans/infrastructure-plan.tfplan
    
    # Return to root directory
    cd ..
    
    print_status "Deployment plan created successfully!"
    print_warning "Review the plan and run './deploy.sh apply' to deploy"
}

# Function to apply deployment
apply_deployment() {
    print_header "Applying Infrastructure Deployment"
    
    # Check if plan exists
    if [ ! -f "plans/infrastructure-plan.tfplan" ]; then
        print_error "No deployment plan found. Please run './deploy.sh plan' first."
        exit 1
    fi
    
    # Change to terraform directory
    cd terraform
    
    # Apply the plan
    terraform apply "../plans/infrastructure-plan.tfplan"
    
    # Return to root directory
    cd ..
    
    print_status "Infrastructure deployed successfully!"
}

# Function to show outputs
show_outputs() {
    print_header "Infrastructure Outputs"
    
    # Change to terraform directory
    cd terraform
    
    # Show all outputs
    terraform output
    
    # Return to root directory
    cd ..
}

# Function to destroy infrastructure
destroy_infrastructure() {
    print_header "Destroying Infrastructure"
    
    print_warning "This will permanently delete all infrastructure resources!"
    read -p "Are you sure you want to continue? (yes/no): " confirm
    
    if [ "$confirm" = "yes" ]; then
        # Change to terraform directory
        cd terraform
        
        # Destroy the infrastructure
        terraform destroy -auto-approve
        
        # Return to root directory
        cd ..
        
        print_status "Infrastructure destroyed successfully!"
    else
        print_status "Destruction cancelled."
    fi
}

# Function to deploy only networking
deploy_networking_only() {
    print_header "Deploying Networking Only"
    
    # Change to terraform directory
    cd terraform
    
    # Plan and apply only networking
    terraform plan -target=module.networking -out=../plans/networking-plan.tfplan
    terraform apply "../plans/networking-plan.tfplan"
    
    # Return to root directory
    cd ..
    
    print_status "Networking infrastructure deployed successfully!"
}

# Function to deploy only database
deploy_database_only() {
    print_header "Deploying Database Only"
    
    # Change to terraform directory
    cd terraform
    
    # Plan and apply only database
    terraform plan -target=module.database -out=../plans/database-plan.tfplan
    terraform apply "../plans/database-plan.tfplan"
    
    # Return to root directory
    cd ..
    
    print_status "Database infrastructure deployed successfully!"
}

# Function to show help
show_help() {
    echo "ValueLadder Infrastructure Deployment Script"
    echo ""
    echo "Usage: $0 [COMMAND]"
    echo ""
    echo "Commands:"
    echo "  check           Check prerequisites"
    echo "  init            Initialize Terraform"
    echo "  plan            Plan the complete deployment"
    echo "  apply           Apply the complete deployment"
    echo "  show            Show infrastructure outputs"
    echo "  destroy         Destroy all infrastructure"
    echo "  networking      Deploy only networking infrastructure"
    echo "  database        Deploy only database infrastructure"
    echo "  help            Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0 check        # Check if all prerequisites are met"
    echo "  $0 init         # Initialize Terraform"
    echo "  $0 plan         # Create deployment plan"
    echo "  $0 apply        # Deploy the complete infrastructure"
    echo "  $0 show         # Show all infrastructure details"
    echo "  $0 networking   # Deploy only networking"
    echo "  $0 database     # Deploy only database"
    echo "  $0 destroy      # Remove all resources"
}

# Main function
main() {
    case "${1:-help}" in
        check)
            check_prerequisites
            ;;
        init)
            check_prerequisites
            init_terraform
            ;;
        plan)
            check_prerequisites
            plan_deployment
            ;;
        apply)
            check_prerequisites
            apply_deployment
            ;;
        show)
            show_outputs
            ;;
        destroy)
            destroy_infrastructure
            ;;
        networking)
            check_prerequisites
            deploy_networking_only
            ;;
        database)
            check_prerequisites
            deploy_database_only
            ;;
        help|--help|-h)
            show_help
            ;;
        *)
            print_error "Unknown command: $1"
            show_help
            exit 1
            ;;
    esac
}

# Run main function
main "$@"
