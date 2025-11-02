FROM ubuntu:latest

LABEL description="Custom Terraform CI/CD pipeline runner image"

# Prevent interactive prompts
ENV DEBIAN_FRONTEND=noninteractive

ENV AWS_REGION=eu-central-1

# Update base image and install dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    wget \
    unzip \
    git \
    jq \
    ca-certificates \
    gnupg \
    software-properties-common \
    bash \
    python3 \
    python3-pip \
    openssh-client \
    && rm -rf /var/lib/apt/lists/*

# --------
# AWS CLI
# --------

RUN curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip" \
    && unzip awscliv2.zip \
    && ./aws/install \
    && rm -rf aws awscliv2.zip

# ---------
# Terraform
# ---------

ARG TERRAFORM_VERSION=1.13.4
RUN wget https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip \
    && unzip terraform_${TERRAFORM_VERSION}_linux_amd64.zip \
    && mv terraform /usr/local/bin/ \
    && rm terraform_${TERRAFORM_VERSION}_linux_amd64.zip

RUN apt-get clean && rm -rf /var/lib/apt/lists/*