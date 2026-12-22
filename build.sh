#!/usr/bin/env bash
# Public CV by default; "./build.sh full" also builds the private one.
set -euo pipefail
cd "$(dirname "$0")/src"
opts="-interaction=nonstopmode -halt-on-error"
pdflatex $opts -output-directory=../pdf -jobname=Lorenzo_Carlin_CV main.tex
pdftoppm -png -r 200 -singlefile ../pdf/Lorenzo_Carlin_CV.pdf ../assets/preview
if [ "${1:-}" = full ]; then
  pdflatex $opts -output-directory=../private -jobname=Lorenzo_Carlin_CV_full '\def\fullcv{}\input{main}'
fi
