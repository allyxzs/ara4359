# 💬 ARA 4359 · Curador · Dublagem e legendas

[![CI](https://github.com/allyxzs/ara4359/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4359/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4359/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4359/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4359/)

## Sobre
Agent local-first e trilíngue para **Dublagem e legendas** no papel de **Curador**. Explore tradições, etiqueta e ideias econômicas.

- 💬 Sincronia labial
- 💬 Temporização de legendas
- 💬 Direção de voz
- 💬 Glossário

## Print
![ARA 4359 screenshot](docs/screenshot.png)

## Demonstração
![ARA 4359 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: não baixa nem redistribui obras protegidas.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara4359.cr` with specs in `spec/ara4359_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
