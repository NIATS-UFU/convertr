# Convert CSV to Parquet

Convert CSV to Parquet

## Usage

``` r
csv2parquet(input, output, compression = c("snappy", "zstd", "uncompressed"))
```

## Arguments

- input:

  path to the input CSV file.

- output:

  path to the output Parquet file.

- compression:

  compression \`codec\` for the output Parquet file (e.g., \`"snappy"\`,
  \`"zstd"\`, or \`"uncompressed"\`).

## Value

invisibly returns the command exit status.

## Examples

``` r
if (FALSE) { # \dontrun{
csv2parquet(
  input = "signal.csv",
  output = "signal.parquet"
)

csv2parquet(
  input = "signal.csv",
  output = "signal.parquet",
  compression = "zstd"
)
} # }
```
