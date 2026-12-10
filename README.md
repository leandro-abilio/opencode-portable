# OpenCode portátil (Windows x64)

OpenCode CLI em modo portátil: nada é instalado no sistema e todos os
dados ficam dentro desta pasta. Para remover, basta apagar a pasta.

O binário oficial é baixado por `instalar.cmd`/`instalar.ps1` e fica fora do
git (263 MB, acima do limite de arquivo do GitHub).

## Estrutura

```
opencode-portable\
├── bin\opencode.exe     binário oficial standalone (baixado, fora do git)
├── config\              configuração (XDG_CONFIG_HOME)
├── data\                sessões, banco e logs (XDG_DATA_HOME)
├── cache\               cache e binários auxiliares (XDG_CACHE_HOME)
├── state\               estado (XDG_STATE_HOME)
├── tmp\                 temporários
├── opencode.cmd         launcher portátil
├── instalar.ps1         baixa o binário oficial para bin\
├── instalar.cmd         atalho para rodar o instalar.ps1
├── .gitignore           exclui binário e dados do git
└── README.md
```

## Como usar

- Sem argumentos: abre o TUI com servidor privado (`--standalone`), ideal para
  uso portátil porque não depende do serviço em segundo plano do sistema.
- Com argumentos: repassa direto para o CLI, por exemplo:

```
opencode.cmd run "Explique este repositório"
opencode.cmd auth login anthropic
opencode.cmd models
opencode.cmd session list
```

Abra um terminal na pasta do seu projeto e chame o launcher pelo caminho
completo, ou rode `opencode.cmd` de dentro desta pasta.

## Primeiro uso

1. Execute `opencode.cmd`.
2. No TUI, use `/connect` para entrar com um provedor de modelo (ou
   `opencode.cmd auth login <provedor>`).
3. Opcional: crie `config\opencode\opencode.json` para preferências globais
   (modelo padrão, atualizações, etc.).

## Atualizações

O binário é standalone; para atualizar:

```
opencode.cmd upgrade
```

Ou rode `instalar.cmd` de novo (baixa a versão mais recente do site oficial).

## Instalar em outra máquina (clone do repo)

1. Clone o repositório e entre na pasta.
2. Rode `instalar.cmd` (baixa `bin\opencode.exe` da versão mais recente).
3. Rode `opencode.cmd`.

## Publicar no GitHub

O `.gitignore` já exclui o binário e os dados locais (credenciais, sessões,
cache). Com o git instalado:

```
git init
git add .
git commit -m "OpenCode portátil para Windows"
git branch -M main
git remote add origin https://github.com/<usuario>/<repo>.git
git push -u origin main
```

## Portabilidade

A pasta pode ser movida ou copiada para um pendrive. Como todos os caminhos
são derivados da localização da pasta em tempo de execução, nada quebra ao
mover. Atenção: o servidor privado (`--standalone`) não fica residente, então
nada continua preso ao caminho antigo depois de fechar o app.
