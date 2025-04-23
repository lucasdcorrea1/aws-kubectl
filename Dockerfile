FROM amazonlinux:2

RUN yum install -y unzip curl jq tar gzip python3 && \
    pip3 install awscli

# Instala kubectl
RUN curl -LO "https://dl.k8s.io/release/v1.27.3/bin/linux/amd64/kubectl" && \
    chmod +x kubectl && mv kubectl /usr/local/bin/

ENTRYPOINT [""]