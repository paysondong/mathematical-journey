# Reading the numerical checks

Start with [wide.json](wide.json) and [independent.json](independent.json). Compare `hits` in the first file with `small_hits` in the second. Both lists are ordered by degree and then by odd part. The digit strings run from the constant term toward the terminal 2, which is omitted.

| Scan | Direct degrees | First filter | Candidates left | Second filter | Candidates left |
| --- | --- | --- | ---: | --- | ---: |
| Interval bounds | 1–21 | Depth 16 | 11 | Depth 22 | 0 |
| Rational bounds on the logarithm | 1–20 | Depth 10 | 24,535 | Depth 21 | 0 |

The filters apply only above the direct range. Their final zeros mean that every solution in the box was found among the small degrees. The intermediate counts differ because the second scan allows a wider range of exponents and uses a shallower first filter.

[branches.json](branches.json) records the maximum number of continuations at each depth. The first entry uses the digits 0, 5, 7. The second uses 0, 5, 10 for comparison. [geometry.json](geometry.json) uses synthetic points to exercise the line argument, while [checks.json](checks.json) includes the five positions on page 5 and the checks of the four solutions.

[Research note and reproduction instructions](../README.md)
