#' Convert EDF to Parquet
#'
#' @param input path to the input EDF file.
#' @param output path to the output Parquet file.
#' @param compression compression method.
#' @param align signal alignment method.
#'
#' @return invisibly returns the command exit status.
#'
#' @export

edf2parquet <- function(
    input,
    output,
    compression = c("snappy", "zstd", "uncompressed"),
    align = c("highest-rate", "union")
) {

  compression <- match.arg(compression)
  align <- match.arg(align)

  edf_convert(
    input = input,
    output = output,
    compression = compression,
    align = align
  )
}
