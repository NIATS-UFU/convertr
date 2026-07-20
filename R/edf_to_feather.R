#' Convert EDF to Feather
#'
#' @param input path to the input EDF file.
#' @param output path to the output Feather file.
#' @param align signal alignment method.
#'
#' @return invisibly returns the command exit status.
#'
#' @export

edf2feather <- function(
    input,
    output,
    align = c("highest-rate", "union")
) {

  align <- match.arg(align)

  edf_convert(
    input = input,
    output = output,
    align = align
  )
}
