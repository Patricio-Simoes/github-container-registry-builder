# GitHub Container Registry Builder

This repository contains an automated CI/CD pipeline for building and publishing Docker images to the GitHub Container Registry (ghcr.io).

The image can contain any software stack defined in the provided Dockerfile.

## Overview

The pipeline automatically:

1. Builds the Docker image whenever changes are pushed to the main branch or the Dockerfile itself is modified.
2. Pushes the image to the GitHub Container Registry under your GitHub account or organization.

## Image Output

Images are published to GitHub Container Registry under:

```
ghcr.io/<your-github-username-or-org>/<repository-name>:<tag>
```