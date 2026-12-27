"""Audit supplement. Run python3 -B audit.py without -O in the note folder."""
from itertools import product
import gap_check
import crosscheck


def direct(d):
    # Enumerate ALL words, without either tree recursion. Filter only at the end.
    D = 5**d
    ans = set()
    for j in range(1, d + 1):
        weights = [2*10**(i-1)*3**(j-i) for i in range(1, j+1)]
        for tail in product((0,5,7), repeat=j-1):
            scaled = 2*3**j + sum(a*w for a,w in zip((5,)+tail, weights))
            if scaled % (2**(j+1)) == 0:
                ans.add(scaled * pow(3, -j, D) % D)
    return ans


def audit():
    for d in range(1,24):
        r = gap_check.prefixes(d)
        assert r == crosscheck.residues(d)
        if d <= 11:
            assert direct(d) == r
        # Positive control for the forbidden enlarged tree.
        mod = 5**d
        root = 16 * pow(3, -1, mod) % mod
        assert root in r
        if d >= 4:
            assert 2 not in r
            assert not any((8*x*pow(3, -1, mod)) % mod in r for x in r)
            assert 8*2 % mod == 3*root % mod
    print("Residue sets agree for d=1..23, full words for d=1..11.")
    print("Adding 2 admits (k,c)=(1,3); actual tree excludes it for d>=4.")

    # Period 12 for units. Test u=1,2 separately, then all u>=3 classes.
    N = 8*9*7*13
    partial = []
    for a,M in ((5,1),(7,1),(7,7)):
        for n,u,w in product(range(4,16),range(1,15),range(3,15)):
            if 2**n*M % 5 != 2*pow(3,n-u,5) % 5:
                continue
            residual = M*2**w - a*5**(n-1) - M*3**u
            if residual % N == 0:
                partial.append((a,M,n,u,w))
                assert M*2**u <= 5 or residual % 5
    assert partial == [(5,1,13,1,3), (5,1,13,9,5), (5,1,15,1,7)]
    print("No adjacency survivors (all three cases together).")

    # Exact geometric test of determinant divisibility, with no logarithms.
    for d in range(1,6):
        T = 4*5**(d-1)
        classes = {}
        for k in range(1,2049):
            b = (10**k).bit_length()-1
            for c in (b,b+1):
                classes.setdefault(2**c * pow(3,-k,5**d) % 5**d, []).append((k,c))
        for points in classes.values():
            x,y = points[0]
            diffs = [(a-x,b-y) for a,b in points[1:]]
            if diffs:
                a,b = diffs[0]
                assert all((a*v-b*u) % T == 0 for u,v in diffs)
    print("Determinant checks passed on 4096 strip points at each of 5 depths.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions required")
    audit()
