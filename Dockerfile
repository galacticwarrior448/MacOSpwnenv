FROM --platform=linux/amd64 ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    build-essential \
    gcc-multilib \
    gdb \
    gdb-multiarch \
    python3 \
    python3-pip \
    python3-dev \
    git \
    wget \
    curl \
    vim \
    neovim \
    tmux \
    file \
    netcat \
    socat \
    libssl-dev \
    libffi-dev \
    patchelf \
    ruby-full \
    strace \
    ltrace \
    && rm -rf /var/lib/apt/lists/*

RUN python3 -m pip install --upgrade pip && \
    python3 -m pip install \
    pwntools \
    ROPgadget \
    ipython \
    unicorn \
    keystone-engine \
    capstone

RUN gem install one_gadget

RUN bash -c "$(wget https://gef.blah.cat/sh -O -)"


ENV LANG C.UTF-8
ENV LC_ALL C.UTF-8

WORKDIR /root/pwn

CMD ["/bin/bash"]
