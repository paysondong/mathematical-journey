# Window patterns

[Collection index](README.md) · [Study workflow](study-workflow.md)

**Status:** Sharp thresholds and evaluated binary counts. The two large ternary counts are specified exactly but have not been numerically evaluated.

## Trees seen through two windows
### Understanding the indexing
Encode M, O, W as 0, 1, 2. Use zero-based positions for calculation. In parts a and b a view beginning at i is
$$
(t_i,t_{i+1},t_{i+5},t_{i+6}).
$$
Thus each view spans seven positions, including three hidden trees. A row of length L ≥ 7 gives L − 6 successive views. The order of the four visible trees matters. Rows related by renaming tree species or reversing the row are counted as different rows unless the question says otherwise.

In part c the view is (tᵢ,tᵢ₊₁,tᵢ₊₂,tᵢ₊₅,tᵢ₊₆). It still spans seven positions, so there are still L − 6 views. Only the number of visible symbols changes.

### Knowledge and how to master it
Pigeonhole principle: if there are Q possible views, Q + 1 observations force repetition. Practice distinguishing the number of views from the number of trees.

Extremal construction: an upper bound becomes an exact maximum only after a matching example is provided. Practice proving both halves separately.

State encoding: retaining the last six trees is enough to determine the next view when one new tree is appended. Practice updating that state by hand.

Directed trails: an ordered pair of consecutive states can be regarded as an edge. “Use every view once” can become “use every edge once,” provided all hidden-coordinate compatibility conditions are preserved.

Mastery check: write the three views of a nine-tree row directly from the subscripts. Explain why there are 3⁴ rather than 3² possible four-tree views.

### Strategy
First obtain a counting upper bound. Then construct and verify a row achieving it. Treat counting all achieving rows as a separate, harder task. A universal view list cannot simply be arranged arbitrarily: adjacent views share tree positions.

In the constructions below, a string is a finite certificate. Its role is not to make a probabilistic claim. The small checker verifies its length and checks every view exactly.

## The sharp threshold in part a
### The upper bound
There are 3⁴ = 81 possible ordered four-tree views. At length 88 there are 88 − 6 = 82 views, so at least two are equal. Therefore every row of 88 trees contains a repeated view.

It remains to show that a row of 87 trees can have all 81 views distinct. The following string does so, with 0 = M, 1 = O, and 2 = W. Concatenate the three lines without spaces or line breaks.

```text
1021002111122001000001012120120
010102002112021022010111121211
12102202222001202222102100
```

The line wrapping above is for readability only; [the computational appendix](computational-checks.md) provides the authoritative full string and verifies that its length is 87. Its 81 four-tree views are pairwise distinct, so they exhaust all 81 possible views.

Combining the construction with the upper bound proves
$$
\boxed{\text{The answer to part a is }88.}
$$

### A short certificate checker
```python
from itertools import product

def check_row(row, offsets, q):
    span = max(offsets)
    views = [tuple(row[i+j] for j in offsets)
             for i in range(len(row)-span)]
    expected = set(product(range(q), repeat=len(offsets)))
    assert len(views) == q ** len(offsets)
    assert len(set(views)) == len(views)
    assert set(views) == expected
```

The last equality is redundant once the size and alphabet are checked, but it makes the intended certificate especially clear. This is exhaustive verification of a fixed finite construction, not a search that might have missed a duplicate.

### What the construction does not establish
One extremal row does not count all extremal rows. Renaming the three species gives more rows, but does not prove that every extremal row is a relabelling of this one. Counting all rows requires the machinery in the next section.

## Exact counting for part b
### A rigorous finite recurrence
Let s = (s₀,…,s₅) be the current six-tree suffix, and let U be the set of views used so far. Appending a new tree c produces
$$
v(s,c)=(s_0,s_1,s_5,c),\qquad s'=(s_1,s_2,s_3,s_4,s_5,c).
$$
Define C(s,U) as the number of ways to finish a row that uses every one of the 81 views exactly once, starting from this suffix and used-view set. Then
$$
C(s,U)=\begin{cases}1,&|U|=81,\\ \displaystyle\sum_{c\in\{0,1,2\}:\ v(s,c)\notin U} C(s',U\cup\{v(s,c)\}),&|U|<81.\end{cases}
$$
The exact answer to part b is
$$
\boxed{\displaystyle\sum_{s\in\{0,1,2\}^{6}} C(s,\varnothing).}
$$
This is a well-defined finite integer expression, not an asymptotic estimate. The large integer represented by it has not been evaluated in this guide.

### Why the recurrence counts correctly
Every row starts with a unique six-symbol prefix. At each later step, its next symbol c uniquely determines both the new view and the new suffix. A repeated view is forbidden, so only unused views may be appended. After 81 valid append operations, there are 87 trees and all 81 views have appeared exactly once.

Conversely, every path through the recurrence spells exactly one valid row. Distinct first prefixes or distinct choices at any later step produce distinct rows. Thus there are neither missing rows nor duplicates in the count. Two prefixes with the same suffix and the same used set have identical possible completions, which justifies memoization.

### A second exact expression
Introduce one variable xᵥ for each view. Form a 729 by 729 matrix A whose transition from s to s′ has weight xᵥ for the corresponding appended symbol. Then the answer equals the coefficient
$$
\left[\prod_v x_v\right]\mathbf{1}^{\mathsf T}A^{81}\mathbf{1}.
$$
Matrix multiplication sums over all possible state paths. Extracting the squarefree monomial containing every view variable keeps exactly those paths that use each view once. This explains why counting unrestricted strings, or simply permuting 81 view labels, gives the wrong answer.

The recurrence gives an exact computational route, but its state space includes a subset of 81 views and can be enormous. A short program description is not evidence that this large computation has been completed.

## The new seat in part c
### Threshold and construction
Five visible trees give 3⁵ = 243 possible views. A row of 250 trees has 244 views, so repetition is inevitable. To prove that 250 is the smallest such length, we need a nonrepeating row of length 249.

The following deterministic recurrence produces such a row. All arithmetic is modulo 3. Start with t₀ = t₁ = t₂ = t₃ = t₄ = 0 and set
$$
t_{i+5}=t_{i+3}+a(t_{i+1},t_{i+2})t_i+b(t_{i+1},t_{i+2})\pmod3.
$$

| Pair of arguments | a | b |
| --- | --- | --- |
| 0 0 | 2 | 1 |
| 0 1 | 2 | 1 |
| 0 2 | 1 | 2 |
| 1 0 | 1 | 1 |
| 1 1 | 2 | 2 |
| 1 2 | 1 | 2 |
| 2 0 | 2 | 1 |
| 2 1 | 1 | 0 |
| 2 2 | 1 | 0 |

The state is the consecutive five-tuple (tᵢ,…,tᵢ₊₄). Iterating from zero visits all 243 distinct states and then returns to zero. [the computational appendix](computational-checks.md) includes a short exhaustive check of this cycle, as well as a direct check of the resulting views.

### Why consecutive states give the desired gapped views
Suppose the view (tᵢ,tᵢ₊₁,tᵢ₊₂,tᵢ₊₅,tᵢ₊₆) is given. The recurrence first recovers tᵢ₊₃ uniquely from its equation for tᵢ₊₅. Then its next equation recovers tᵢ₊₄ uniquely from tᵢ₊₆. Thus the map from a consecutive five-state to a view is injective, and hence bijective on the 243 states.

The 243-state cycle therefore gives 243 distinct views. Take the 243-symbol cycle and append its first six symbols, obtaining 249 trees. Combined with the upper bound, this proves that the new threshold is exactly 250.

### Counting for the new seat
Use the preceding recurrence for C with v(s,c) = (s₀,s₁,s₂,s₅,c) and terminal size 243 instead of 81. Sum over all 729 initial suffixes. This is the exact finite counting expression for the new seat. Its ternary integer value is not evaluated here; a single 249-tree certificate proves attainability but does not perform this enumeration.

## Two species and a variable hidden gap
### Reinterpret the views as edges
For part d use symbols 0 and 1 and let d = h + 2 be the distance between the starting positions of the windows. Define the pair-state
$$
s_i=(t_i,t_{i+d})\in\{00,01,10,11\}.
$$
A four-tree view is exactly the ordered edge sᵢ → sᵢ₊₁, after reordering its coordinates into window order. There are 16 directed edges on these four states, including the four loops.

An extremal nonrepeating row must therefore correspond to a walk using all 16 edges once. Such a walk is an Euler circuit, so s₁₆ = s₀. However, its two coordinate strings must still fit together into one tree row.

Write sᵢ = (aᵢ,bᵢ). If d ≤ 16, the required compatibility is
$$
b_i=a_{i+d}\quad(0\le i\le16-d).
$$
If d ≥ 17, the two coordinate strings occupy disjoint blocks, with d − 17 unobserved positions between them. Those positions can be filled independently.

### Exact results
Every h ≥ 0 admits all 16 views without repetition. The longest row has h + 19 trees, and h + 20 trees force a repetition. The verified values of F(h) are

| h | F(h) | h | F(h) | h | F(h) |
| --- | --- | --- | --- | --- | --- |
| 0 | 256 | 5 | 336 | 10 | 11376 |
| 1 | 72 | 6 | 896 | 11 | 19600 |
| 2 | 80 | 7 | 1572 | 12 | 49008 |
| 3 | 228 | 8 | 3120 | 13 | 76032 |
| 4 | 432 | 9 | 6164 | 14 | 165888 |

For all h ≥ 15 there is the closed formula
$$
\boxed{F(h)=331776\cdot2^{h-15}.}
$$
The finite table comes from complete enumeration of all 331776 Euler state words, followed by the compatibility checks. All entries are positive, proving attainability for h = 0,…,14. For larger h the disjoint-block construction proves attainability directly. [the computational appendix](computational-checks.md) gives the full small enumeration algorithm.

Notice that F(h) need not initially increase with h: F(0) > F(1), and F(4) > F(5). The gap changes overlap constraints, not simply the amount of freedom.

## Proving the count for large gaps
### Counting the unrestricted Euler state words
Fix a starting vertex r in the complete directed graph on four vertices with loops. In any Euler circuit, mark the last outgoing edge used from each of the other three vertices. These three edges form a directed spanning tree pointing toward r: a cycle among last exits would trap the walk after those exits were used.

Conversely, choose such a tree. At each non-root vertex, put its tree edge last in an ordered list of its four outgoing edges. At r, order all four outgoing edges freely. Following the next unused edge in these lists produces an Euler circuit. The last-exit tree prevents the walk from getting stuck at r while unused edges remain elsewhere. Thus this construction is a bijection.

There are 16 trees on four labelled vertices. One elementary count splits them into 4 stars and 12 paths; orienting each toward the fixed root is unique. For each tree, the non-root lists have (3!)³ orderings and the root list has 4! orderings. For a fixed root the count is therefore
$$
16\cdot(3!)^3\cdot4!=82944.
$$
There are four possible initial vertices, giving 4 × 82944 = 331776 ordered state words. These are linear words with a specified starting position; rotations are not identified.

### Return to the trees
When h ≥ 15, we have d ≥ 17. Each Euler state word uniquely determines the two disjoint visible blocks of 17 trees. Between them are h − 15 positions that never appear in a view. Each can independently be 0 or 1. This proves F(h) = 331776 × 2^(h−15).

For h = 14, the two blocks overlap in one position. Compatibility is b₀ = a₁₆ = a₀, so the initial pair-state must be 00 or 11. Two of the four possible roots qualify, giving F(14) = 2 × 82944 = 165888, agreeing with the table.

### Connection to parts b and c
All three counting questions are about overlapping views, not independent observations. Their solution needs both a distinct-view condition and compatibility of shared tree positions. The binary problem becomes small enough to count by Euler words. The ternary expressions retain the same principle, but are much larger.

The nontrivial contribution of a counting answer is a bijection or a proved recurrence. Neither the number of possible views nor one successful construction is a substitute for counting all rows.
