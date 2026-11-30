#!/usr/bin/env bash
# Arma submission/TP3_redes_neuronales.zip con el notebook (con salidas), requirements.txt, el informe
# (fuentes y PDF), las figuras, el material de apoyo que cita el notebook e INSTRUCCIONES.md.
# No incluye los CSV de UNSW-NB15. Copia solo los archivos de la lista, así que no entran archivos de
# macOS (.DS_Store, ._*, __MACOSX), auxiliares de LaTeX ni checkpoints de Jupyter.
# Uso, desde cualquier carpeta: bash submission/armar_entrega.sh
set -euo pipefail

RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
NOMBRE="TP3_redes_neuronales"
ZIP="$RAIZ/submission/$NOMBRE.zip"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
P="$TMP/$NOMBRE"

mkdir -p "$P/notebooks" "$P/informe/sections" "$P/results/figures" "$P/docs/assignment" \
  "$P/data/raw/unsw_nb15"

cp "$RAIZ/submission/INSTRUCCIONES.md" "$RAIZ/requirements.txt" "$P/"
cp "$RAIZ/notebooks/tp3_redes_neuronales.ipynb" "$P/notebooks/"
cp "$RAIZ/docs/report/main.tex" "$RAIZ/docs/report/latexmkrc" "$RAIZ/docs/report/referencias.bib" \
  "$RAIZ/docs/report/main.pdf" "$P/informe/"
cp "$RAIZ"/docs/report/sections/*.tex "$P/informe/sections/"
cp "$RAIZ"/results/figures/*.png "$P/results/figures/"
cp "$RAIZ/docs/assignment/EstimacionIncertidumbre.pdf" "$P/docs/assignment/"

# En el repositorio el informe está en docs/report/; en el paquete, en informe/.
perl -0pi -e 's/\\graphicspath\{\{\.\.\/\.\.\/results\/figures\/\}\}/\\graphicspath{{..\/results\/figures\/}}/' \
  "$P/informe/main.tex"
grep -q '\\graphicspath{{../results/figures/}}' "$P/informe/main.tex"

rm -f "$ZIP"
# -X: sin campos extra de uid/gid; zip no guarda atributos extendidos ni bifurcaciones de recursos.
(cd "$TMP" && zip -q -r -X "$ZIP" "$NOMBRE" -x '*.DS_Store' '*/._*' '__MACOSX/*')

unzip -l "$ZIP"
