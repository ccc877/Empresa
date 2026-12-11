#!/usr/bin/env bash
# Render local del sitio en _site/ (igual que en CI).
# Requiere: Quarto 1.9.36 y Python con las dependencias de requirements.txt
set -euo pipefail

quarto render
