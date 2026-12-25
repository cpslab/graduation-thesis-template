@echo off
rem Build the manuscript in the current folder with the TeX Live container.
rem   .\build.cmd            builds main_thesis.tex
rem   .\build.cmd paper.tex  builds the given file
rem Keep IMAGE the same as in build.sh.
setlocal
set "IMAGE=texlive/texlive@sha256:24face11dc1c64a6e650356a90ea8624d28ebabd83c2d5d7e4f611816d204b68"
set "ARGS=%*"
if not defined ARGS set "ARGS=main_thesis.tex"
docker run --rm -e TZ=Asia/Tokyo -v "%cd%:/work" -w /work %IMAGE% latexmk -outdir=build %ARGS%
