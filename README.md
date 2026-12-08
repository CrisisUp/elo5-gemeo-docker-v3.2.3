# Gêmeo Digital ELO5 — Docker (v3.2.0)
Gêmeo digital (HTML único, roda 100% no navegador) servido por nginx em container.

## Subir (Ubuntu Server 24.04)
    git clone <URL-DO-SEU-REPO> elo5-gemeo && cd elo5-gemeo
    sudo bash scripts/install-ubuntu.sh
Abrir: http://IP-DO-SERVIDOR:8080  · Guia rápido: /guia/ · Saúde: /healthz

## Dia a dia
    docker compose ps | docker compose logs -f | docker compose restart | docker compose down
Atualizar versão: troque site/index.html, `git commit`, `docker compose up -d --build`.

## Plano B offline (apresentação sem internet)
    bash scripts/backup-offline.sh        # no servidor, gera elo5-gemeo-3.2.0.tar.gz
    docker load -i elo5-gemeo-3.2.0.tar.gz && docker run -d -p 8080:80 --restart unless-stopped elo5/gemeo-digital:3.2.0
Login do site simulado: ver documentação do projeto (credenciais não ficam na página).
