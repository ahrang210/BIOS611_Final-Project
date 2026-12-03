#!/bin/bash

docker build . -t ahrangjung

docker run --rm -it \
  -p 8787:8787 \
  -e PASSWORD=password \
  -v $(pwd):/home/rstudio/work \
  ahrangjung
