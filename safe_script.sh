#!/bin/bash

# Exit immediately if any command fails
 
 set -e

 echo "Creating directory..."

 mkdir /tmp/devops-test || echo "Directory already exists"

 echo "Navigating into directory..."

 cd /tmp/devops-test || { echo "Failed to enter directory"; exit 1; }

 echo "Creating file..."

 touch testfile.txt || echo "Failed to create file"

 echo "Script completed successfully"
