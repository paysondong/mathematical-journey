"""Second computation: compressed tree, rational enclosure, inverse ratios."""


def children(z, m):
    u = (z & -z).bit_length() - 1
    odd = z >> u
    n = m + u
    return [(a*5**(n-1) + 3**u * odd, n) for a in (5, 7)]


def residues(d):
    mod = 5**d
    stack = [(8, 1)]
    values = set()
    while stack:
        z, m = stack.pop()
        assert 5**m < z < 2*5**m and not z % 2 and z % 5 and z % 3
        values.add(z*pow(2, m, mod)*pow(3, -m, mod) % mod)
        branch = children(z, m)
        assert sorted(b % 4 for b, _ in branch) == [0, 2]
        if branch[0][1] <= d:
            stack.extend(branch)
    return values


def scan(limit, d):
    # c0 <= k log_2(10) < c0+2; test all three integers c0, c0+1, c0+2.
    assert 2**13301 < 10**4004 and 10**8651 < 2**28738
    assert limit*(28738*4004-13301*8651) < 8651*4004
    mod = 5**d
    r = residues(d)
    table = {}
    for x in r:
        inv = pow(x, -1, mod)
        for y in r:
            t = y*inv % mod
            for i in (0, 1, 2):
                key = (t << i) % mod
                table[key] = table.get(key, 0) | (1 << i)
    # At k, value = 3^k / 2^c0. Store all matching shifts.
    steps = {i: 3*pow(2, -i, mod) % mod for i in (3, 4)}
    value, last = 1, 0
    pairs = []
    for k in range(1, limit+1):
        base = (k*13301)//4004
        value = value*steps[base-last] % mod
        last = base
        mask = table.get(value, 0)
        if mask:
            pairs.extend((k, base+i) for i in (0,1,2) if mask & (1 << i))
    print("depth, residues, retained:", d, len(r), len(pairs))
    return pairs


def filter_pairs(pairs, d):
    mod = 5**d
    r = residues(d)
    kept = []
    for k, c in pairs:
        a, b = pow(3, k, mod), pow(2, c, mod)
        left = {x*a % mod for x in r}
        if not left.isdisjoint(y*b % mod for y in r):
            kept.append((k,c))
    print("depth, residues, retained:", d, len(r), len(kept), kept[:5])
    return kept


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    assert children(8,1) == [(652,4), (902,4)]
    assert children(902,4) == [(4478,5), (5728,5)]
    pairs = scan(10**7, 15)
    for depth in (19, 23):
        pairs = filter_pairs(pairs, depth)
    assert not pairs
    print("PASS: all positive gaps up to 10000000 excluded")
