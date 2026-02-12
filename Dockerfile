FROM debian:latest

LABEL org.opencontainers.image.authors="José L. Patiño Andrés <jose.lpa@gmail.com>"

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
  && apt-get install -y texlive-full python3-pygments gnuplot make git \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /data
VOLUME ["/data"]
