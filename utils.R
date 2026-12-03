ensure_directory <- function(directory){
  if(!dir.exists(directory)){
    dir.create(directory)
  }
}

make_logger <- function(filename, sep="\n"){
  if(file.exists(filename)){
    file.remove(filename)
  }
  function(...){
    cat(paste0(sprintf(...), sep, collapse = ""), file = filename, append = TRUE)
  }
}

log_print <- function(x) {
  log("%s\n", paste(capture.output(print(x)), collapse = "\n"))
}