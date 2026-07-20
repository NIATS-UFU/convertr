#' Internal EDF converter
#' @noRd
edf_convert <- function(
    input,
    output,
    compression = c("snappy", "zstd", "uncompressed"),
    align = c("highest-rate", "union")
) {

  compression <- match.arg(compression)
  align <- match.arg(align)

  check_input_file(input, "edf")

  args <- c(
    "-e", normalizePath(input),
    "-o", normalizePath(output, mustWork = FALSE),
    "-a", align
  )

  if (tolower(tools::file_ext(output)) == "parquet") {
    args <- c(args, "-z", compression)
  }

  run_converter(
    "edf_convert.exe",
    args
  )
}
