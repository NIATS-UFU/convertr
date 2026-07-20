#' Convert CSV to EDF
#'
#' @param input path to the input CSV file.
#' @param output path to the output EDF file.
#' @param patient patient name written to the EDF header.
#' @param recording recording description written to the EDF header.
#'
#' @return invisibly returns the command exit status.
#'
#' @examples
#' \dontrun{
#' csv2edf(
#'   input = "signal.csv",
#'   output = "signal.edf"
#' )
#' }
#' @export

csv2edf <- function(
    input,
    output,
    patient = NULL,
    recording = NULL
) {

  check_input_file(input, "csv")

  args <- c(
    "-c", normalizePath(input),
    "-o", normalizePath(output, mustWork = FALSE)
  )

  if (!is.null(patient) && nzchar(patient)) {
    args <- c(args, "-p", patient)
  }

  if (!is.null(recording) && nzchar(recording)) {
    args <- c(args, "-r", recording)
  }

  run_converter("csv2edf.exe", args)

}
