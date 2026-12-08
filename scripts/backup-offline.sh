#!/usr/bin/env bash
# Gera um arquivo da imagem para levar em pen drive (restaura sem internet: docker load -i elo5-gemeo-3.2.1.tar.gz)
set -e; docker save elo5/gemeo-digital:3.2.1 | gzip > elo5-gemeo-3.2.1.tar.gz; ls -lh elo5-gemeo-3.2.1.tar.gz
