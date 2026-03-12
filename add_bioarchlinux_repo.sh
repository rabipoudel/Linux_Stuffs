#!/bin/bash

# Check for root privileges
if [ "$EUID" -ne 0 ]
  then echo "Please run as root (use sudo)"
  exit
fi

echo "Adding BioArchLinux repository to /etc/pacman.conf..."

# Append the repository entry
echo "
[bioarchlinux]
Server = https://repo.bioarchlinux.org/\$arch" >> /etc/pacman.conf

echo "Importing GPG keys..."

# Import GPG keys
pacman-key --recv-keys B1F96021DB62254D
pacman-key --finger B1F96021DB62254D
pacman-key --lsign-key B1F96021DB62254D

echo "Updating package databases..."

# Update system
pacman -Syu

echo "BioArchLinux repository added and system updated."
