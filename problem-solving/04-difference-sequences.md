# Difference sequences

[Collection index](README.md) · [Study workflow](study-workflow.md)

**Status:** Part (a): exact small cases and bounds; the general classification remains a conjecture. Part (b): a complete termination proof.

## Shrinking difference sequences
### Understanding part a
Choose a permutation of 1 through n. Replace each neighbouring pair by its absolute difference. The row becomes shorter by one each time, so after n − 1 rounds exactly one number remains. The question concerns all permutations, not just the increasing one.

This is different from part b: part a drops the length at each step and does not wrap around from the last entry to the first.

### Knowledge and how to master it
Absolute differences: compute a full triangular array and check the number of entries in each row.

Parity: |u − v| has the same parity as u + v. Practice replacing a numerical row by its row of parities and applying the same process modulo 2.

Enumeration: a claim about all permutations of a fixed finite set can be checked by complete enumeration. A search through only some permutations cannot certify the attainable set.

Mastery check: explain why the increasing row gives final value 0 for every n ≥ 3, but not for n = 2.

### Complete answer for n equal to 4
Every first difference is between 1 and 3 because adjacent entries of a permutation are distinct. Every second difference is therefore at most 2, and the final difference is also at most 2.

Modulo 2, three rounds of neighbouring addition give coefficients 1, 3, 3, 1. All four are odd. Hence the final result has the same parity as the sum 1 + 2 + 3 + 4 = 10, so it is even. The only candidates are 0 and 2, and both occur:
$$
(1,2,3,4)\to(1,1,1)\to(0,0)\to0,
$$
$$
(1,4,3,2)\to(3,1,1)\to(2,0)\to2.
$$
Therefore the exact answer for n = 4 is {0,2}. The proof has both required halves: exclusion of every other answer and construction of each claimed answer.

### General range bound
For n ≥ 3, first differences lie in [1,n − 1]. Second differences therefore lie in [0,n − 2]. Taking differences of two numbers in this latter interval keeps the result in that interval. Thus every final value lies between 0 and n − 2.

## General parity and exact exploration
### The parity formula
For initial row a₀ through aₙ₋₁, let F be the final number. Replacing absolute differences by sums modulo 2 and using Pascal's identity inductively yields
$$
F\equiv\sum_{j=0}^{n-1}\binom{n-1}{j}a_j\pmod2.
$$
The formula constrains parity only; it is not an equality over the integers. Absolute values prevent replacing the entire process by an ordinary signed binomial sum.

If n = 2ʳ, all coefficients in row n − 1 of Pascal's triangle are odd. To see this, work with polynomial coefficients modulo 2. Repeated squaring gives (1 + x)ⁿ = 1 + xⁿ. Also (1 + x)(1 + x + ⋯ + xⁿ⁻¹) = 1 + xⁿ. Cancelling the nonzero polynomial 1 + x shows that (1 + x)ⁿ⁻¹ has every coefficient equal to 1 modulo 2.

For n = 2ʳ ≥ 4, the sum of the initial entries is n(n + 1)/2, which is even. Consequently every final result is even. This is a proved infinite family of restrictions.

### Exact enumeration through n equal to 9
| n | Attainable final values |
| --- | --- |
| 1 | 1 |
| 2 | 1 |
| 3 | 0, 1 |
| 4 | 0, 2 |
| 5 | 0, 1, 2, 3 |
| 6 | 0, 1, 2, 3, 4 |
| 7 | 0, 1, 2, 3, 4, 5 |
| 8 | 0, 2, 4, 6 |
| 9 | 0, 1, 2, 3, 4, 5, 6, 7 |

All permutations were checked for these entries, and a witness permutation was retained for every result. [the computational appendix](computational-checks.md) gives the algorithm. It terminates for any specified n, although its factorial growth quickly becomes expensive.

### What can and cannot be concluded
The table suggests that for n ≥ 3 every value from 0 to n − 2 occurs, except that powers of two permit only even values. This is a conjecture here, not a proved classification. The parity argument proves the exclusion at powers of two; it does not prove attainability of every remaining candidate for arbitrarily large n.

A useful next step would be a construction that turns witness permutations of one size into witnesses of a larger size. Appending an entry is not enough by itself, because it changes every later difference row. State and prove the transformation before using it inductively.

## Four entries with wraparound
### Understanding part b
Define
$$
D(a,b,c,d)=(|a-b|,|b-c|,|c-d|,|d-a|).
$$
The fourth difference wraps around. The length remains four, zeros are allowed after the first step, and the question is whether every positive integer starting quadruple eventually becomes (0,0,0,0).

### The two ingredients
Boundedness: if all coordinates are in [0,M], so are all their absolute differences. Therefore the maximum never increases.

Growing divisibility: after four applications, every coordinate is even. To prove this, reduce modulo 2. If S shifts a quadruple cyclically by one place, then D acts like I + S modulo 2, because subtraction and addition agree there. Since S⁴ = I,
$$
(I+S)^4\equiv I+S^4\equiv0\pmod2.
$$
The middle binomial coefficients 4, 6, 4 are all even. Thus D⁴ sends every integer quadruple to an even quadruple.

### Full termination proof
The operation is homogeneous for nonnegative integers c:
$$
D(cx)=cD(x).
$$
After four steps write D⁴(x) = 2x₁, where x₁ is again an integer quadruple. Applying another four steps gives D⁸(x) = 2D⁴(x₁), which is divisible coordinatewise by 4. Induction shows that every coordinate of D⁴ᵏ(x) is divisible by 2ᵏ.

Let M be the largest starting coordinate. Every later coordinate stays in [0,M]. Choose k such that 2ᵏ > M. The only nonnegative multiple of 2ᵏ in this interval is zero. Hence D⁴ᵏ(x) = (0,0,0,0), proving termination.

For M ≥ 1, one explicit, usually non-sharp, bound is
$$
4\bigl(\lfloor\log_2 M\rfloor+1\bigr)\ \text{steps}.
$$
The proof actually works for all nonnegative integer quadruples, not only positive ones. For (1,2,4,7), the seven-step chain in the sheet is faster than the twelve-step bound because the bound was designed for all inputs.

## Further properties and proof lessons
### Translation and scaling
Adding the same constant to every coordinate does not change the first difference row, because the added constants cancel inside each difference. Multiplying all coordinates by a positive integer scales every later row by that integer. Consequently these transformations preserve the termination time except for the convention used for an already-zero initial row.

Rotating the coordinates rotates every later row. Reversing their cyclic order produces the same cyclic difference data up to a corresponding rotation and reversal. These symmetries can reduce a computational search.

### Why the maximum alone is insufficient
The maximum need not decrease at every step. For example,
$$
(0,2,2,4)\to(2,0,2,4),
$$
and both maxima are 4. Boundedness alone also does not rule out a cycle. The divisibility argument provides the missing strict obstruction: a bounded nonzero integer cannot be divisible by arbitrarily large powers of two.

### Generalisation to powers of two
For a cyclic row of length L = 2ʳ, the same proof works. Modulo 2,
$$
(I+S)^L\equiv I+S^L=0.
$$
After each block of L steps, the common power of two dividing all coordinates increases by at least one. Boundedness then forces the zero row. A bound is L(floor(log₂M) + 1).

The length condition matters. For three coordinates,
$$
(1,2,2)\to(1,0,1)\to(1,1,0)\to(0,1,1)\to(1,0,1),
$$
so a positive initial triple can enter a nonzero cycle. It is therefore false that every finite cyclic difference row must terminate.

The integer condition also matters to this particular proof: it uses a smallest nonzero multiple of 2ᵏ in a bounded interval. Rational starting quadruples still terminate after multiplying by a common denominator, but that argument does not cover arbitrary real inputs.

### Mastery task
Prove the rational-input statement carefully. Then explain, without computing any full trajectory, why a cyclic row of eight nonnegative integers with maximum at most 1000 reaches zero in at most 80 steps.

When writing part b, place the boundedness lemma and the four-step parity lemma before the conclusion. That structure makes clear where each hypothesis is used.
