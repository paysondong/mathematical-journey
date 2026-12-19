# Four solutions through degree ten million

CrowdMath 2026 · Finite computation · 19 December 2026

Two scans of [Yi’s digit equation](https://artofproblemsolving.com/community/c4514724h3940404_updated_problem_2_solution) returned the same four positive-degree solutions. They covered all 266 integers $1\leq O\leq1000$ coprime to 30 and every degree $1\leq n\leq10^7$, with $v>n$.

| Odd part $O$ | Degree $n$ | Exponent $v$ | Digits | Element $x$ |
| ---: | ---: | ---: | :--- | ---: |
| 1 | 1 | 4 | `5` | $8/5$ |
| 163 | 4 | 6 | `5005` | $652/625$ |
| 451 | 4 | 5 | `7005` | $902/625$ |
| 179 | 5 | 10 | `77005` | $5728/3125$ |

## Check one row by hand

Put $q=3/10$ and $r=7/5$. Read the string from the constant term. The digits `0`, `5` and `7` stand for coefficients $0$, $1$ and $r$. Append the term $2q^n$ after the last digit. For `77005` this gives

$$
x=r+rq+q^4+2q^5=\frac{5728}{3125},
\qquad 10^5x=183296=179\cdot 2^{10}.
$$

The last equality recovers the odd part $O=179$ and exponent $v=10$.

## Why does this table differ from Log 8?

[Research Log 8](../../exact-checks/README.md) included degree zero and allowed odd parts divisible by 3. Its empty string represents $x=2$. Its strings `05` and `005` have odd parts 3 and 9, so they fall outside this search. Both visibly factor through $q$.

## Compare the scans

Compare `hits` in [wide.json](wide.json) with `small_hits` in [independent.json](independent.json). The rows are ordered by degree, then by odd part.

| Method | Degrees checked directly | First filter | Candidates left | Second filter | Candidates left |
| --- | --- | --- | ---: | --- | ---: |
| Interval bounds | 1–21 | Depth 16 | 11 | Depth 22 | 0 |
| Rational bounds on the logarithm | 1–20 | Depth 10 | 24,535 | Depth 21 | 0 |

The filters apply only to degrees above the direct range. This is why both final counts can be zero even though four solutions appear in the table. The second scan allows more possible exponents and starts with a shallower filter.

[branches.json](branches.json) records the maximum number of allowed continuations at each depth. [geometry.json](geometry.json) tests lines of synthetic points. [checks.json](checks.json) records the arithmetic checks, including substitution of all four solutions into the equation.

The computation leaves open whether a fixed odd part can occur at infinitely many degrees.

[CrowdMath index](../../README.md) · [Sources and scope](../../../SOURCES.md)
