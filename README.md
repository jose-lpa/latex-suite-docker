# LaTeX suite Docker 

Simply a Debian Docker image with LaTeX suite installed. You can use this image e.g. in CI/CD
systems to build your LaTeX documents.

## Usage

This Docker image can be used to build LaTeX documents in your local or in remote systems by just
running regular LaTeX suite tools. For example, if you wish to create a PDF document from your 
`.tex` file(s), you can run this command:

```shell
docker run --rm -i --user="$(id -u):$(id -g)" -v "$PWD":/data ghcr.io/jose-lpa/latex-suite:latest \
  pdflatex -interaction=nonstopmode -output-directory=<output/directory> <path/to/your/document.tex>
```

