# Exact checks for a rational-semiring equation

**Type:** reproducible finite verification. **Archive date:** 28 November 2026.

This note packages the calculation recorded in [Research Log 8](https://artofproblemsolving.com/community/c5079831h3940847_research_log_8_exact_checks_for_the_idf_equation_in_n_031075) on 20 November 2026. The motivating reduction is from the [updated Open Problem 2 discussion](https://artofproblemsolving.com/community/c4514724h3940404_updated_problem_2_solution). The reduction itself is prior work, not a result established by the code here.

## Context and definitions

Let $q=3/10$, $r=7/5$, and $S=\mathbb N_0[q,r]$, the set of values of polynomials in $q,r$ with nonnegative integer coefficients. Let $M=S\setminus\{0\}$ under multiplication.

A unit in $M$ is an element with a multiplicative inverse in $M$. Two elements are associates when one is the other multiplied by a unit. An atom is a nonunit whose factorization into two elements of $M$ always has a unit factor. The IDF property asks that each element have only finitely many atom divisors up to association.

The cited discussion motivates studying the equation

$$5\cdot2^v O=10\cdot3^n+\sum_{k=0}^{n-1}d_k3^k10^{n-k},$$

where $n\ge0$, $v>n$, $O$ is positive and odd with $5\nmid O$, and $d_k\in\{0,5,7\}$. The associated rational element is $2^vO/10^n$.

## How to make the search exact

The right side is at least $10\cdot3^n$. Its largest possible value is

$$10\cdot3^n+7\sum_{k=0}^{n-1}3^k10^{n-k}=10^{n+1}.$$

Thus each pair $(O,n)$ permits only finitely many exponents $v$. The implementation finds the exponent bounds by integer shifts and comparisons, without rounding logarithms.

Divide the original equation by ten and put $N=2^{v-1}O-3^n$. Modulo ten, all remaining terms except the one indexed by $n-1$ vanish. Since $3^k$ is invertible modulo ten, the three candidate residues $0$, $5\cdot3^k$, and $7\cdot3^k$ are distinct.

Starting at $k=n-1$ and working downwards, recover the only possible digit using

$$N\equiv d_k3^k\pmod {10},\qquad N\leftarrow\frac{N-d_k3^k}{10}.$$

Reject a candidate if no digit matches, the division is invalid, or a negative value appears. At the end, accept only if $N=0$. Each accepted solution is also substituted back into the original integer equation.

For $n=0$ the digit string is empty and the equation is checked directly.

## Finite results

For odd $O\le60$ with $5\nmid O$ and $0\le n\le300$, the scan checks **1,881,908 candidate triples** and finds:

| $O$ | $n$ | $v$ | Element | Digits $(d_0,\ldots,d_{n-1})$ |
| --- | --- | --- | --- | --- |
| 1 | 0 | 1 | $2$ | empty |
| 1 | 1 | 4 | $8/5$ | $(5)$ |
| 3 | 2 | 4 | $12/25$ | $(0,5)$ |
| 9 | 3 | 4 | $18/125$ | $(0,0,5)$ |

For $O=1$ and $0\le n\le1000$, the scan checks **869,351 candidate triples** and again finds only the first two solutions.

The checked-in [first result file](results_O60_n300.json) and [extended result file](results_O1_n1000.json) retain the full parameter sets and outputs.

## Equation solutions versus atoms

The last two rational values are respectively $q(8/5)$ and $q^2(8/5)$. They are visibly divisible by $q$; the leading zero digit records that division. The script labels solutions that are **not immediately excluded by this leading-zero test**. It does not call that label an atom certificate.

In particular, a count of all solutions to the displayed equation and a count of solutions relevant to atoms are different claims. The algebraic arguments in the cited discussion are needed to classify atoms.

## What remains open in this repository

The finite searches do not prove a statement for every $n$ or every odd part $O$. They do not establish IDF, nor does a search that finds no new solution supply a counterexample. The next structural question is whether the digit recursion can yield a bound or obstruction that holds uniformly in a stated family.

Before increasing the bounds, the test suite compares digit recovery with direct enumeration of all digit strings for $n\le4$ and odd $O\le11$ coprime to five. It also checks exponent boundaries and the four recorded solutions.
