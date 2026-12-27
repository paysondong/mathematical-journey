"""Uniform gap test for the 3/10, 7/5 tree. Python >=3.9, standard library."""
from itertools import product


def prefixes(d):
    # Include ALL stopping times by retaining each exact prefix separately.
    # h_j represents 3^j A_j / 2^(j+1), where A_j is the reversed digit sum.
    mod = 5**d
    active = [1]
    # Degree zero (the integer 2) is not a node of Stringming's tree.
    residues = set()
    for j in range(1, d + 1):
        p = 5**(j - 1)
        children = []
        for h in active:
            for a in ((5,) if j == 1 else (5, 7) if h % 2 else (0,)):
                num = 3*h + a*p
                assert num % 2 == 0
                children.append(num // 2)
        active = children
        scale = 2**(j+1)*pow(3, -j, mod) % mod
        residues.update(h*scale % mod for h in active)
    assert all(x % 5 for x in residues)
    return residues


def ratios(d):
    mod = 5**d
    r = prefixes(d)
    inv = [pow(x, -1, mod) for x in r]
    return {x*y % mod for x in r for y in inv}


def first_screen(limit, d):
    # 2^c / 10^k in (1/2,2). Certify floor(log2(10^k)) by outward rounding.
    mod = 5**d
    lookup = ratios(d)
    print("initial depth, prefixes, ratios:", d, len(prefixes(d)), len(lookup))
    lo = hi = 1 << 127
    c = 0
    z = 1
    step = {j: (2**j * pow(3, -1, mod)) % mod for j in (3, 4)}
    kept = []
    for k in range(1, limit + 1):
        lo *= 10
        hi *= 10
        shift = lo.bit_length() - 128
        lo >>= shift
        hi = (hi + (1 << shift) - 1) >> shift
        assert (1 << 127) <= lo <= hi < (1 << 128)
        c += shift
        z = z * step[shift] % mod
        if z in lookup:
            kept.append((k, c))
        if (2*z) % mod in lookup:
            kept.append((k, c+1))
    print("tested", limit*2, "retained", len(kept))
    return kept


def refine(pairs, d):
    mod = 5**d
    r = prefixes(d)
    kept = []
    for k, c in pairs:
        ratio = pow(2,c,mod)*pow(3,-k,mod) % mod
        if any(x*ratio % mod in r for x in r):
            kept.append((k,c))
    print("depth, prefixes, retained:", d, len(r), len(kept), kept[:4])
    return kept


def adjacent():
    # Last case of the elementary argument, exponents (n,u,w) modulo 12.
    candidates = list(product(range(1,12,2), range(1,12,4), range(3,12,4)))
    for p in (9,7,13):
        candidates = [(n,u,w) for n,u,w in candidates
                      if (5**(12+n)+3**(12+u)-2**(12+w)) % p == 0]
        print("adjacency modulus, remaining:", p, len(candidates))
    assert not candidates


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    adjacent()
    pairs = first_screen(10**7, 14)
    for d in (18,22):
        pairs = refine(pairs,d)
        if not pairs:
            print("PASS: all positive gaps up to 10000000 excluded")
            break
    assert not pairs, "unresolved candidates, not counterexamples"

