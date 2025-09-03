#!/bin/bash

# This script backs up the /etc directory.

# Define the source directory to be backed up
SOURCE_DIR="/etc"

# Define the destination directory for the backup
# This script assumes the /backup directory already exists.
DEST_DIR="/backup"

# Get the current date and time to create a unique filename
DATE=$(date +"%Y-%m-%d_%H-%M-%S")

# Create the full path for the backup file
BACKUP_FILE="$DEST_DIR/etc-$DATE.tar.gz"

# Check if the destination directory exists. If not, create it.
if [ ! -d "$DEST_DIR" ]; then
    echo "Destination directory '$DEST_DIR' does not exist. Creating it now."
    sudo mkdir -p "$DEST_DIR"
fi

# Create the compressed tarball of the /etc directory
echo "Starting backup of '$SOURCE_DIR' to '$BACKUP_FILE'..."
sudo tar -czf "$BACKUP_FILE" "$SOURCE_DIR"

# Check if the tar command was successful
if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
    echo "Backup file created at: $BACKUP_FILE"
else
    echo "Backup failed. Please check the permissions and file paths."
fi
