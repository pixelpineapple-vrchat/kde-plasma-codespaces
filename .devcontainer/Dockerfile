FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
    kde-plasma-desktop plasma-workspace konsole dolphin \
    tigervnc-standalone-server novnc websockify dbus-x11 x11-xserver-utils \
    && apt-get clean && rm -rf /var/lib/apt/lists/*
