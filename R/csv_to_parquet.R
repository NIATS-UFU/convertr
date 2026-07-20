#' Convert CSV to Parquet
#'
#' @param input path to the input CSV file.
#' @param output path to the output Parquet file.
#' @param compression compression `codec` for the output Parquet file
#' (e.g., `"snappy"`, `"zstd"`, or `"uncompressed"`).
#'
#' @return invisibly returns the command exit status.
#'
#' @examples
#' \dontrun{
#' csv2parquet(
#'   input = "signal.csv",
#'   output = "signal.parquet"
#' )
#'
#' csv2parquet(
#'   input = "signal.csv",
#'   output = "signal.parquet",
#'   compression = "zstd"
#' )
#'}
#' @export

csv2parquet <- function(
    input,
    output,
    compression = c(
      "snappy",
      "zstd",
      "uncompressed"
    )
) {

  compression <- match.arg(compression)

  check_input_file(input, "csv")

  run_converter(
    "csv2parquet.exe",
    c(
      "-c", normalizePath(input),
      "-o", normalizePath(output, mustWork = FALSE),
      "-z", compression
    )
  )
}
