#!/bin/bash
if [ -z "$1" ]; then
    echo "Usage $0 <Your_Domain>"
else
    openssl req -x509 -nodes -days 365 -newkey rsa:2048   -keyout $1.key -out $1.crt   -subj "/C=US/ST=State/L=City/O=Org/OU=Unit/CN=$1"
    ls
fi
