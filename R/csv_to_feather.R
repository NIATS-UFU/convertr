#' Convert CSV to Feather
#'
#' @param input path to the input CSV file.
#' @param output path to the output Feather file.
#' @param delimiter field delimiter used in the CSV file.
#' @param compression compression method (e.g., `"zstd"`, `"lz4"`, or `"none"`).
#' @param compression_level compression level when using `"zstd"`.
#'
#' @return invisibly returns the command exit status.
#'
#' @examples
#' \dontrun{
#' csv2feather(
#'   input = "signal.csv",
#'   output = "signal.feather"
#' )
#' }
#'
#' @export
csv2feather <- function(
    input,
    output,
    delimiter = ",",
    compression = c("zstd", "lz4", "none"),
    compression_level = 3
) {

  compression <- match.arg(compression)

  check_input_file(input, "csv")

  run_converter(
    "csv2feather.exe",
    c(
      "-i", normalizePath(input),
      "-o", normalizePath(output, mustWork = FALSE),
      "-d", delimiter,
      "-c", compression,
      "-l", compression_level
    )
  )
}
