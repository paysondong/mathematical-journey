# A finite test for splitting 1 in rational semirings

[Research Log 9](https://artofproblemsolving.com/community/c5079831h3951152_research_log_9_a_finite_test_for_splitting_1_in_rational_semirings) · 12 December 2026 · [Forum discussion and reply #2](https://artofproblemsolving.com/polymath/mitprimes2026/f/c4514724h3951089_a_test_for_unit_fractions_in_nqr_they_appear_exactly_when_1_is_not_an_addit)

Supposeduck30 asked how far one must search to split 1. The decision uses prime valuations. Constructing an explicit sum takes a second argument about products of integers. Here v_p(x) denotes the exponent of p in the numerator minus its exponent in the denominator.

Let q,r be positive rationals, S=N₀[q,r]. A split is a representation of 1 as a sum of at least two monomials, counting repetitions. Every summand must be strictly below 1. A split exists exactly when S contains 1/m for some integer m≥2, as will also follow below.

## Finite test, after sorting q≤r


- If q≥1, no split exists.
- If q<1 and r=1, a split exists exactly when the reduced numerator of q is 1.
- If r<1, a split exists exactly when the two reduced numerators are coprime.
- If q<1<r, write q=A/B in lowest terms. For every prime p dividing A put a=v_p(q)>0 and c=−v_p(r). A split exists exactly when every such prime passes both tests

**c > 0 and q^c r^a < 1.**

  For r=C/D in lowest terms the comparison is A^c C^a < B^c D^a. The empty list passes.

## Necessity

If one prime has positive valuation on every monomial below 1, then a finite sum of these monomials has positive valuation and cannot equal 1. This proves the single-generator and common-numerator obstructions. In the mixed case, a small monomial t=q^i r^j has i>0. If c≤0 its valuation is positive. If c>0 and q^c r^a≥1, then ai≤cj would imply

    t^c=(q^c r^a)^i r^(cj−ai)≥1.

Thus failure at even one prime precludes a split, including equality.

## Sufficiency and a degree bound

Choose a list of monomials below 1 whose reduced numerators have gcd 1. In the single-generator case use q, and in the two-small-generator case use q,r. For mixed parameters use q and one q^c r^a for each p dividing A. This last monomial has valuation zero at its designated prime. Since the list includes q, no prime divides every numerator.

Write the list as b_i/L using the least common denominator L. Then gcd(b_i)=1. Each prime dividing L is missing from at least one b_i by maximality of its denominator exponent, and primes outside L are handled by the original gcd. Set H=max b_i<L, h=min b_i and d=max total degree on the list.

**Claim.** Every nonnegative integer T≥n(h−1)H^n is a nonnegative sum of products of exactly n factors from the b_i, allowing repetition.
For n=0 use copies of 1. For n≥1 the products have gcd 1 because they include every b_i^n. Their residues generate the cyclic group modulo h by addition, since negatives are positive multiples in a finite group. A shortest path from 0 to T mod h uses at most h−1 steps, since no residue repeats. Thus some sum U of at most h−1 products has that residue and U≤(h−1)H^n. Now

    (T−U)/h ≥ (n−1)(h−1)H^n/h ≥ (n−1)(h−1)H^(n−1).

Apply induction and multiply the resulting products by h, which is on the list. Add U. This includes h=1, when U=0.

Choose the first n≥1 with L^(n−1)≥n(h−1)H^n. This search terminates since L/H>1. Use the claim with T=L^(n−1) and divide by L^n. This represents 1/L by monomials of degree at most nd. Taking L copies gives a split of 1 with the same degree bound. Conversely a unit fraction always gives a split by repeated addition. The bound is sufficient and may be large.

## Short example

For q=2/5, r=3/5,

    1/5 = r^5 + qr^4 + q²r³ + q⁴r + 2q⁵.

Multiplying by 3125 gives 625=243+162+108+48+64. Degree 5 is minimal for this unit fraction. A representation of degree at most 4 can be homogenized to degree 4 using q+r=1. It would give 125 as a nonnegative combination of 81,54,36,24,16. Parity forces one 81, leaving 44. Without 36 the remaining terms are multiples of 8, and using 36 leaves 8, below the smallest term. The split of 1 itself already has degree 1.

## Connection to the working example

For q=3/10 and r=7/5 the prime 3 fails since v_3(r)=0. Thus 1 is an additive atom. This does not decide multiplicative IDF. For q=4/9 and r=5/4 the sole test is (4/9)^2(5/4)^2<1, consistent with q+qr=1.

## Reproduce the checks

Run [the checker](verify_unit_fractions.py) from the repository root with Python 3.10 or later.

```bash
python3 crowdmath/unit-fractions/verify_unit_fractions.py
```

The script checks the decision rule on ten examples. It also computes the exact conductor by shortest paths for every sorted triple with entries from 1 through 8 and gcd 1, for product lengths 1 through 4. All 380 cases satisfy the bound. A separate reachability calculation checks degrees 1 through 5 for the example above. These finite checks complement the induction.

## Sources and limits

The mixed comparison follows the [effective-prime discussion](https://artofproblemsolving.com/polymath/mitprimes2026/f/c4514724h3896546_open_problem_1__effectiveprime_ffm_criterion_for_0q1r). Supposeduck30 gives a positivity argument and credits mmukhtorjon for the Frobenius step. Compare [Theorem 8.2 and Corollary 8.3](https://arxiv.org/html/2610.39309v1) for localization and the shared numerator obstruction. This note addresses the first question in the thread. Priority has not been established.
