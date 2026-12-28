# ⛈️ ARA 5626 · Organizador · Tempestades e Raios

[![CI](https://github.com/allyxzs/ara5626/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5626/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5626/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5626/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5626/)

## Sobre
Agent local-first e trilíngue para **Tempestades e Raios** no papel de **Organizador**. Organize convidados, confirmações, mesas e responsabilidades.

- ⛈️ Primeiros passos em tempestades e raios
- ⛈️ Rotina de tempestades e raios
- ⛈️ Erros comuns em tempestades e raios
- ⛈️ Revisão de tempestades e raios

## Print
![ARA 5626 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5626 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Orientações gerais e educativas: não substitui serviços de emergência nem autoridades oficiais. Em emergência, ligue para o número de emergência local.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5626.cr` with specs in `spec/ara5626_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
