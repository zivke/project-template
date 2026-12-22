# The vscode user, sudo, git, curl and jq come from the base image. Pinned by digest, so a changed tag can't slip in a
# different image. To update it:
#   docker buildx imagetools inspect mcr.microsoft.com/devcontainers/base:ubuntu-24.04 | grep Digest
FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04@sha256:d94c97dd9cacf183d0a6fd12a8e87b526e9e928307674ae9c94139139c0c6eae

ARG DEBIAN_FRONTEND=noninteractive

# Add the project's toolchain here, not by hand in a running container: CI builds this image too.
RUN apt-get update && apt-get install -y --no-install-recommends \
      make \
    && rm -rf /var/lib/apt/lists/*

USER vscode
