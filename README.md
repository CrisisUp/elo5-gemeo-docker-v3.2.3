# Gêmeo Digital — Elo 5 (`elo5/gemeo-digital`)

Aplicação web estática servida via **Nginx 1.27 (Alpine)** em contêiner Docker, configurada com *healthcheck* nativo e mapeamento de porta externa para operação local ou em laboratório.

---

## Arquitetura do Projeto

```mermaid
flowchart LR
    Cliente[Navegador / Client] -->|HTTP :8080| DockerHost[Host Docker :8083]
    DockerHost -->|Port Forward :80| Nginx[Contêiner gemeo-elo5<br/>nginx:1.27-alpine]
    Nginx --> Static[/usr/share/nginx/html/]
    Nginx --> Conf[/etc/nginx/conf.d/default.conf]
```

Estrutura de Diretórios

```plaintex
telo5-gemeo-docker-v3.2..3/
├── Dockerfile                  # Imagem baseada em nginx:1.27-alpine
├── README.md                   # Documentação técnica e guia de implantação
├── docker-compose.yml          # Orquestração do contêiner, portas e healthcheck
├── nginx.conf                  # Rotas (/guia/, /healthz), Gzip, cabeçalhos e redirect relativo
├── scripts/
│   ├── backup-offline.sh       # Exportação da imagem e artefatos para ambientes sem internet
│   └── install-ubuntu.sh       # Provisionamento completo em Ubuntu Server 24.04 LTS
└── site/
    └── guia/
        ├── img/                # 31 recursos visuais do guia (01_cidade.jpg .. 30_menu_nav.jpg)
        └── index.html          # Interface web principal do Gêmeo Digital             # Documentação técnica e guia de implantação
```

## Pré-requisitos

* Docker Engine 24.0+
* Docker Compose v2.20+ (para o fluxo automatizado)
* Porta `8080 livre` no host (ou `outra` **`porta livre disponível`**,
caso deseje ajustar no `docker-compose.yml` (exemplo: se a porta `8080`
já estiver `ocupada` usar a porta **`8083`**))

## Instalação e Execução

O projeto oferece dois caminhos de implantação: automatizado (via Docker Compose
ou script de servidor Ubuntu) e manual (via Docker CLI).

### Opção 1

#### Instalação Automatizada (Docker Compose)

Clone o repositório e acesse o diretório

```bash
git clone <URL_DO_REPOSITORIO> neste caso:
git clone <https://github.com/gbrielpacheco/elo5-gemeo-docker-v3.2..3.git> 
cd elo5-gemeo-docker-v3.2..3
```

Construa a imagem e inicie o contêiner em segundo plano

```bash
docker compose up -d --build
```

Verifique o status e a saúde (healthcheck)

```bash
docker compose ps
```

O serviço deve exibir Up ... (healthy) na porta 8080.

Encerrar e remover os recursos

```bash
docker compose down
```

### Opção 2

#### Instalação Manual (Docker CLI)

Construa a imagem localmente

```bash
docker build -t elo5/gemeo-digital:3.2..3
```

Inicie o contêiner mapeando a porta 8080 do host para a 80 do Nginx

```bash
docker run -d \
  --name gemeo-elo5 \
  -p 8083:80 \
  --restart unless-stopped \
  elo5/gemeo-digital:3.2.3
```

Verifique os logs e o funcionamento

```Bash
docker logs -f gemeo-elo5
```

Parar e remover manualmente

```Bash
docker stop gemeo-elo5 && docker rm gemeo-elo5
```

Validação e Troubleshooting

Verificação Comando Resultado Esperado Resposta

HTTP curl -I <http://localhost:8083HTTP/1.1> 200 OK

Acesso via Navegador

<http://localhost:8083> Carregamento da interface web

Conflito de Portas

* tulpn | grep 8083 Nenhum outro processo ocupando a porta

## Erro port is already allocated

Altere o mapeamento de porta no docker-compose.yml (ex.: "8083:80")

ou no comando docker run (-p 8083:80).

---

### O que você pode personalizar antes de commitar

* **`<URL_DO_REPOSITORIO>`:** Substitua pelo link real do seu repositório GitHub.
* **Seção de configuração do Nginx:** Se você corrigir o *warning* de `duplicate MIME type "text/html"` no `nginx.conf`, vale mencionar brevemente os cabeçalhos de segurança e compressão configurados na seção **Arquitetura do Projeto**.

### Se quiser complementar o repositório

* **Gerar badge de status e versão:** Como adicionar badges de versão, Docker e licença no topo deste README.md?

* **Limpar warning do nginx.conf:** Como corrigir o warning `duplicate MIME type text/html` no nginx.conf antes de atualizar o repositório?

* **Adicionar Makefile para automação:** Como criar um Makefile simples com alvos `build`, `up`, `down`, `logs` e `health` para este projeto Docker?

## Gêmeo Digital ELO5 — Docker (v3.2.3)

Gêmeo digital (HTML único, roda 100% no navegador) servido por nginx em container.

## Subir (Ubuntu Server 24.04)

git clone URL-DO-SEU-REPO elo5-gemeo && cd elo5-gemeo
    sudo bash scripts/install-ubuntu.sh
Abrir: <http://IP-DO-SERVIDOR:8080>  

Guia rápido: /guia/ · Saúde: /healthz

## Dia a dia

docker compose ps | docker compose logs -f | docker compose restart | docker compose down
Atualizar versão: troque site/index.html, `git commit`, `docker compose up -d --build`.

## Plano B offline (apresentação sem internet)

```bash
scripts/backup-offline.sh 
```

## no servidor, gera elo5-gemeo-3.2.3.tar.gz

docker load -i elo5-gemeo-3.2.3.tar.gz && docker run -d -p 8080:80 --restart unless-stopped elo5/gemeo-digital:3.2.3

Login do site simulado: ver documentação do projeto (credenciais não ficam na página).
