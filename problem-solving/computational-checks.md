# Reproducible computational checks

[Collection index](README.md)

These Python snippets accompany the six notes. Run dependent snippets in order within each topic. The large ternary counting calls are deliberately left commented out: their integer outputs have not been computed here.

## Reproducible finite checks
### The game recursion
```python
def game(T):
    win = [False] * (T + 1)
    move = [None] * (T + 1)
    for n in range(T, 0, -1):
        for m in (n + 3, 2*n):
            if m <= T and not win[m]:
                win[n], move[n] = True, m
                break
    return win, move

W, move = game(200)
P = {2,3,8,12,14,20,26,30,32,36,38,42,44,48}
P |= {50 + 6*k for k in range(9)}
P |= {n for n in range(101,201) if n % 6 in (0,1,2)}
assert P == {n for n in range(1,201) if not W[n]}
assert len(P) == 74
assert game(100)[0][1] is False
assert game(200)[0][1] is True
```

### Enumerating the shrinking sequences
```python
from itertools import permutations

def final_value(row):
    while len(row) > 1:
        row = tuple(abs(row[i+1] - row[i])
                    for i in range(len(row)-1))
    return row[0]

def attainable(n):
    witnesses = {}
    for p in permutations(range(1,n+1)):
        witnesses.setdefault(final_value(p), p)
    return witnesses

for n in range(1,10):
    witnesses = attainable(n)
    print(n, sorted(witnesses))
```

These procedures use exact integers. They verify finite results only. The general game recursion is justified by induction; the general parity and termination results are justified by proofs in their chapters.

## Verifying the window constructions
### The eighty seven tree certificate
```python
row_a = (
    '102100211112200100000101212012001010200211202'
    '102201011112121112102202222001202222102100'
)
row_a = list(map(int, row_a))
assert len(row_a) == 87
check_row(row_a, (0,1,5,6), 3)
```

Here check_row is the checker in the part-a chapter. It can also be replaced by the following self-contained check:
```python
views = [tuple(row_a[i+j] for j in (0,1,5,6))
         for i in range(81)]
assert len(set(views)) == 81
```

### The two hundred forty nine tree certificate
```python
A = [2,2,1,1,2,1,2,1,1]
B = [1,1,2,1,2,2,1,0,0]
x = [0,0,0,0,0]
states = []
for i in range(243):
    states.append(tuple(x[i:i+5]))
    j = 3*x[i+1] + x[i+2]
    x.append((x[i+3] + A[j]*x[i] + B[j]) % 3)
assert len(set(states)) == 243
assert x[243:248] == [0,0,0,0,0]
# x currently contains the cycle and its first five symbols.
x.append(x[5])
assert len(x) == 249
views = [tuple(x[i+j] for j in (0,1,2,5,6))
         for i in range(243)]
assert len(set(views)) == 243
```

The cycle check and the direct view check are two different verifications. The inverse calculation in the chapter explains structurally why the five-state cycle gives the desired gapped views.

A construction discovered by computation is fully checkable once its finite certificate is supplied. The search history is not needed for the validity of the certificate.

## Counting binary Euler words
### Complete small enumeration
The code below visits every directed edge trail of length 16 on four labelled vertices without edge repetition. It then tests every overlap constraint for h from 0 through 14. It counts ordinary rows, not equivalence classes under rotations, reversal, or symbol renaming.

```python
counts = [0] * 17
word = [0] * 17
number_of_words = 0

def visit(k, used):
    global number_of_words
    if k == 16:
        number_of_words += 1
        for d in range(2,17):
            ok = all((word[i] & 1) == (word[i+d] >> 1)
                     for i in range(17-d))
            if ok:
                counts[d] += 1
        return
    for nxt in range(4):
        bit = 1 << (4*word[k] + nxt)
        if not (used & bit):
            word[k+1] = nxt
            visit(k+1, used | bit)

for start in range(4):
    word[0] = start
    visit(0, 0)

assert number_of_words == 331776
for h in range(15):
    print(h, counts[h+2])
```

A pair-state is encoded as 2a + b, so shifting right by one bit extracts a and taking the low bit extracts b. An edge from u to v is encoded as 4u + v. The sixteen bits of used therefore record exactly which views have appeared.

The table in this guide was computed with the same exhaustive recursion implemented in C++ for speed. The count 331776 also has the independent last-exit-tree proof in the main text. The exact ternary recurrence in the next section has a much larger state space and is not implied to be practical merely because the binary recursion is small.

## An exact ternary counting algorithm
### Counting without confusing views with independent choices
This implements the recurrence for both ternary counting questions. It is a mathematical specification of the count. Its full runs for 81 and 243 views were not performed for this guide, and memory or runtime can be prohibitive.

```python
from functools import lru_cache
from itertools import product

def count_extremal(q, offsets):
    span = max(offsets)
    Q = q ** len(offsets)
    full = (1 << Q) - 1

    @lru_cache(None)
    def finish(suffix, used):
        if used == full:
            return 1
        total = 0
        for c in range(q):
            block = suffix + (c,)
            code = 0
            for j in offsets:
                code = q*code + block[j]
            bit = 1 << code
            if not (used & bit):
                total += finish(block[1:], used | bit)
        return total

    return sum(finish(s, 0)
               for s in product(range(q), repeat=span))

# Exact expressions for the two ternary answers:
# count_extremal(3, (0,1,5,6))
# count_extremal(3, (0,1,2,5,6))
```

The base-q code is injective on possible views, so the bit set records them without collisions. Each recursive step appends exactly one tree and adds exactly one previously unseen view. After Q additions, the row has Q + span trees, the maximum certified by the corresponding construction.

Do not present an unevaluated expression as a numerically computed total. For a final numerical solution to parts 5b and 5c, the remaining task is to evaluate these counts or develop a more efficient structural enumeration with an independently checked result.
