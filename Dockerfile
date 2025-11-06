FROM ubuntu:22.04

# Basic deps
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y \
      wget curl ca-certificates python3-pip git && \
    rm -rf /var/lib/apt/lists/*

# Quarto
RUN wget https://github.com/quarto-dev/quarto-cli/releases/download/v1.7.31/quarto-1.7.31-linux-amd64.deb && \
    apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y ./quarto-1.7.31-linux-amd64.deb && \
    rm quarto-1.7.31-linux-amd64.deb

# rsconnect
RUN pip3 install --no-cache-dir rsconnect-python

