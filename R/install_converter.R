#' Install Converter
#'
#' Installs Converter if it is not already installed.
#'
#' @export

install_converter <- function() {

  if (file.exists(file.path(converter_home, "csv2edf.exe"))){
    message("✔ Converter is already installed.")
    return(invisible(TRUE))
  }

  message("Installing Converter...")

  installer <- system.file(
    "installer",
    "DataConversionTools-1.0.0-win64.exe",
    package = "convertr"
  )

  if (installer == "")
    stop("Installer not found.", call. = FALSE)

  shell.exec(installer)

  message(
    "The Converter installer has been launched.\n",
    "Please follow the installation wizard to complete the installation."
  )

  return(invisible(TRUE))
}
