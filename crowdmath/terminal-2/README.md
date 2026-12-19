# What changes when a digit string starts with zero?

CrowdMath 2026 · Follow-up to [Research Log 8](../exact-checks/README.md) · 19 December 2026

Three solutions in Log 8 look almost identical. Put $q=3/10$ and read each string from the constant term. A zero on the left shifts every term one power of $q$ higher.

| String | Expansion | Value |
| :--- | :--- | ---: |
| `5` | $1+2q$ | $8/5$ |
| `05` | $q(1+2q)$ | $12/25$ |
| `005` | $q^2(1+2q)$ | $18/125$ |

The last two rows have a visible factor of $q$. The first row raises a harder question. **If the string starts with a nonzero digit, can a different expansion reveal a factorization?**

[Read the working draft](Terminal-2.pdf) · [Check the four solutions](output/README.md) · [View the source](note.typ)

## Why one expansion is insufficient

In $S=\mathbb N_0[q,r]$ with $r=7/5$, the identity $2=r+2q$ lets us write

$$
1+2q=1+rq+2q^2=1+rq+rq^2+2q^3=\cdots.
$$

A product of two polynomials in $q$ and $r$ could give any of these expansions. Pages 2–3 of the draft describe all possible expansions and use the two copies of the highest power of $q$ to test for a nontrivial product.

The setting is [Hyunjun Yi’s Proposition 13.1(2)](https://artofproblemsolving.com/community/c4514724h3940404_updated_problem_2_solution). For a positive odd integer $O$ with $5\nmid O$, consider

$$
x=\sum_{i=0}^{n-1}\frac{d_i}{5}q^i+2q^n=\frac{O2^v}{10^n},
\qquad d_i\in\{0,5,7\},\quad v>n\geq 0.
$$

The string records $d_0,\ldots,d_{n-1}$ and omits the terminal 2. The draft proposes that **a solution is a multiplicative atom exactly when $3\nmid O$**. For a nonempty string, reducing modulo 3 shows that this condition is equivalent to $d_0\ne0$. The empty string represents 2.

## How many degrees can occur?

For fixed $O$ coprime to 30, pages 4–6 propose the following upper bound on the number of distinct solution degrees in $N\leq n<2N$ for each integer $N\geq1$.

$$
8N^\delta,\qquad \delta=\log_5\left(\frac{1+\sqrt5}{2}\right)<0.299.
$$

Reading the digits backwards gives a parity rule. A long shared prefix forces the points $(n,v)$ onto a line. A second congruence restricts which positions on that line can occur. Page 5 gives a five-point example that can be checked by hand.

**What remains open?** Even one solution in every interval $[2^k,2^{k+1})$ would give infinitely many degrees. The bound leaves this possibility open, so it does not establish the IDF property.

## Reproduce the finite search

Two implementations found the same [four positive-degree solutions](output/README.md) for $1\leq O\leq1000$, $\gcd(O,30)=1$ and $1\leq n\leq10^7$. The scans share the residue argument and recover short strings from opposite ends.

From the repository root, use Python 3.10 or later with assertions enabled.

```bash
python3 -B crowdmath/terminal-2/reproduce.py
```

The [runner](reproduce.py) regenerates five JSON files in a temporary directory and compares them with the saved results. Five `PASS` lines mean the computations agree with the records. The general proofs still need independent review.

| Check | Implementation | Record |
| --- | --- | --- |
| Continuations through depth 18 | [Two counting methods](branches.py) | [Maxima](output/branches.json) |
| First scan | [Intervals](wide.py) and [digit recovery](sieve.py) | [Results](output/wide.json) |
| Second scan | [Rational exponent bounds](crosscheck.py) | [Results](output/independent.json) |
| Collinear points and larger primes | [Geometric tests](geometry.py) | [91 test sets](output/geometry.json) |
| Short expansions and exact substitutions | [Arithmetic checks](checks.py) | [Results](output/checks.json) |

## Sources and review

Yi’s *Atomicity and the IDF Property for Rational Semirings*, v2, Sections 12–13, supplies the equation and the reduction to fixed odd parts. [Stringming and lauring87, posts 4–6](https://artofproblemsolving.com/polymath/mitprimes2026/f/c4514724h3952042_open_problem_2__write_up), discuss the example $1+2q$. The draft makes no claim of priority.

A question for readers of page 5 is why three noncollinear points in one residue class can bound the length of a progression in a different class.

[CrowdMath index](../README.md) · [Sources and scope](../../SOURCES.md)
