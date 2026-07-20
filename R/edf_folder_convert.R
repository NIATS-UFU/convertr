#' Convert all EDF files in a folder
#'
#' @param folder path to the folder containing EDF files.
#' @param output_format output format: `"csv"`, `"feather"` or `"parquet"`.
#' @param compression Parquet compression method.
#' @param align signal alignment method.
#'
#' @return invisibly returns the command exit status.
#'
#' @export

edf_folder_convert <- function(
    folder,
    output_format = c("csv", "feather", "parquet"),
    compression = c("snappy", "zstd", "uncompressed"),
    align = c("highest-rate", "union")
) {

  output_format <- match.arg(output_format)
  compression <- match.arg(compression)
  align <- match.arg(align)

  if (!dir.exists(folder)) {
    stop("Folder does not exist.", call. = FALSE)
  }

  args <- c(
    "-F", normalizePath(folder),
    "-O", output_format,
    "-a", align
  )

  if (output_format == "parquet") {
    args <- c(args, "-z", compression)
  }

  run_converter(
    "edf_convert.exe",
    args
  )
}
