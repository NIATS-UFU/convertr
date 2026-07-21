# Convert all EDF files in a folder

Convert all EDF files in a folder

## Usage

``` r
edf_folder_convert(
  folder,
  output_format = c("csv", "feather", "parquet"),
  compression = c("snappy", "zstd", "uncompressed"),
  align = c("highest-rate", "union")
)
```

## Arguments

- folder:

  path to the folder containing EDF files.

- output_format:

  output format: \`"csv"\`, \`"feather"\` or \`"parquet"\`.

- compression:

  Parquet compression method.

- align:

  signal alignment method.

## Value

invisibly returns the command exit status.
