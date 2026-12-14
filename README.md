<div align="center">

<img src="assets/recorta.svg" alt="" width="96">

# ✂️ Recorta

**Editor de imagens leve e portátil em Rust para recortar, redimensionar e reescalar.**

Proporções prontas ou livres, Lanczos3/Catmull-Rom/Mitchell e escala para pixel art (`Scale2x`/`3x`) em um único executável — para Windows e Linux.

[![Rust](https://img.shields.io/badge/Rust-egui%20%2B%20fast__image__resize-orange?logo=rust)](https://www.rust-lang.org/pt-BR)
[![Plataforma](https://img.shields.io/badge/plataforma-Windows%20%7C%20Linux-0078D6)](https://github.com/1155dosilicon/recorta)
[![Release](https://img.shields.io/github/v/release/1155dosilicon/recorta?label=vers%C3%A3o&color=22c55e)](https://github.com/1155dosilicon/recorta/releases/latest)

[**⬇️ Baixar**](https://github.com/1155dosilicon/recorta/releases/latest) · [**✨ Recursos**](#-recursos) · [**⌨️ Atalhos**](#-atalhos) · [**🚀 Instalar**](#instalar)

<img src="docs/img/recorta.png" alt="Recorta — Interface principal com ferramentas de recorte, redimensionamento e escala" width="760">

</div>

---

## ✨ Recursos

- **Recortar** com proporções `1:1`, `4:3`, `16:9`, `9:16`, `3:2`, `21:9`… ou livre/personalizada (sem perdas).
- **Redimensionar** para qualquer largura × altura (estica/achata), ex.: `200×10`, `512×1048`.
- **Escala** mantendo a proporção, ex.: `20×20 → 500×500`, com **Lanczos3**, **Catmull-Rom**, **Mitchell**, **vizinho mais próximo** ou **Scale2x/3x** para pixel art; nitidez e luz linear opcionais.
- Girar/espelhar, desfazer/refazer, copiar/colar imagem, arrastar arquivos, 8/16 bits preservados.

## ⌨️ Atalhos

| Tecla | Ação |
|---|---|
| `Ctrl+O` | Abrir imagem |
| `Ctrl+S` / `Ctrl+Shift+S` | Salvar / Salvar como |
| `Ctrl+Z` / `Ctrl+Shift+Z` | Desfazer / Refazer |
| `Ctrl+C` / `Ctrl+V` | Copiar / Colar imagem |
| `Enter` / `Esc` | Aplica / cancela o recorte |
| Roda do mouse | Zoom |
| Botão do meio/direito ou `Espaço` + arrastar | Mover imagem |
| `Ctrl+0` / `Ctrl+1` | Ajustar à tela / 100% |

## Instalar

### Windows 10/11

Baixe o **`Recorta.exe`** em [Releases](https://github.com/1155dosilicon/recorta/releases/latest) e abra. É um
programa portátil: não precisa instalar nem de DLLs extras. Para abrir imagens com duplo clique, use
"Abrir com → Escolher outro aplicativo" e aponte para o `Recorta.exe`.

### Linux

Baixe o `recorta-<versão>-linux-x86_64.tar.gz` em [Releases](https://github.com/1155dosilicon/recorta/releases/latest) e rode:

```sh
tar xzf recorta-*-linux-x86_64.tar.gz
sh recorta-*-linux-x86_64/instalar.sh
```

Instala em `~/.local/bin/recorta`, com ícone e atalho no menu (sem root). O binário roda em qualquer
Linux x86_64 com glibc 2.31 ou mais nova (Ubuntu 20.04+, Debian 11+, Mint 20+, Fedora, Arch…),
em X11 ou Wayland, com OpenGL (qualquer driver, inclusive o Mesa por software).

O backend gráfico pode ser forçado com `RECORTA_RENDERER=glow` (OpenGL) ou, no Windows,
`RECORTA_RENDERER=wgpu` (DirectX 12/Vulkan, o padrão lá; se falhar, o programa reabre sozinho em OpenGL).

## Compilar

```sh
cargo build --release
sh instalar.sh             # instala o binário de target/release
sh scripts/release.sh      # dist/: pacote Linux (Ubuntu 20.04) + Recorta.exe (MinGW), via podman
```
