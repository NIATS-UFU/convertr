converter_home <- "C:/Program Files/DataConversionTools 1.0.0/bin"

#' Locate a Converter executable
#' @noRd
find_converter <- function(exe_name) {

  exe_path <- file.path(converter_home, exe_name)

  if (!file.exists(exe_path)) {
    stop(
      sprintf(
        "'%s' was not found.\nPlease install file converter tool first.",
        exe_name
      ),
      call. = FALSE
    )
  }

  exe_path
}

#' Execute a Converter command
#' @noRd
run_converter <- function(exe_name, args) {

  exe <- find_converter(exe_name)

  system2(
    command = exe,
    args = args,
    stdout = TRUE,
    stderr = TRUE
  )
}

#' Validate input file
#' @noRd
check_input_file <- function(path, extension) {

  if (!file.exists(path)) {
    stop("Input file does not exist.", call. = FALSE)
  }

  if (!grepl(
    paste0("\\.", extension, "$"),
    path,
    ignore.case = TRUE
  )) {
    stop(
      sprintf(
        "Input file must have a .%s extension.",
        extension
      ),
      call. = FALSE
    )
  }
}
