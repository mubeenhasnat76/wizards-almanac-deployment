
FROM jenkins/jenkins:lts

USER root

# Use consistent Debian snapshot repositories
RUN sed -i \
    -e 's|http://deb.debian.org/debian-security|https://snapshot.debian.org/archive/debian-security/20261104T212339Z|' \
    -e 's|http://deb.debian.org/debian|https://snapshot.debian.org/archive/debian/20261104T212339Z|' \
    /etc/apt/sources.list.d/debian.sources && \
    apt-get -o Acquire::Check-Valid-Until=false update && \
    apt-get install -y --no-install-recommends \
        docker-compose \
        curl \
        ca-certificates \
        tar && \
    rm -rf /var/lib/apt/lists/*

# Install Docker CLI only
ARG DOCKER_CLI_VERSION=28.2.2
RUN curl -fsSL \
    "https://download.docker.com/linux/static/stable/x86_64/docker-${DOCKER_CLI_VERSION}.tgz" \
    -o /tmp/docker.tgz && \
    tar -xzf /tmp/docker.tgz -C /tmp && \
    install -m 0755 /tmp/docker/docker /usr/local/bin/docker && \
    rm -rf /tmp/docker /tmp/docker.tgz

# Prepare Docker socket group
RUN groupadd -f docker && \
    usermod -aG docker jenkins

USER jenkins
