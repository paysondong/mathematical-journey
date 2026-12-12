"""Exact checks for Research Log 9. Run with Python 3.10+."""
from fractions import Fraction
from heapq import heappop, heappush
from itertools import combinations_with_replacement
from math import gcd


def valuation(n, p):
    """Exponent of p in a positive integer n."""
    e = 0
    while n % p == 0:
        e += 1
        n //= p
    return e


def primes(n):
    p = 2
    while p * p <= n:
        if n % p == 0:
            yield p
            n //= p ** valuation(n, p)
        p += 1
    if n > 1:
        yield n


def splits(q, r):
    """Use exact rational inputs, e.g. splits('4/9', '5/4')."""
    q, r = sorted((Fraction(q), Fraction(r)))
    if q <= 0:
        raise ValueError("Both generators must be positive")
    if q >= 1:
        return False
    if r == 1:
        return q.numerator == 1
    if r < 1:
        return gcd(q.numerator, r.numerator) == 1
    for p in primes(q.numerator):
        a = valuation(q.numerator, p)
        c = valuation(r.denominator, p)
        if c == 0 or q**c * r**a >= 1:
            return False
    return True


def conductor(coins):
    """First integer from which all sums are attainable, for gcd one.

    Shortest paths give the least attainable sum per residue modulo m.
    Adding copies of m then covers the rest of each residue class.
    """
    m = min(coins)
    dist = {0: 0}
    queue = [(0, 0)]
    while queue:
        cost, r = heappop(queue)
        if dist[r] != cost:
            continue
        for coin in coins:
            value = cost + coin
            s = value % m
            if s not in dist or value < dist[s]:
                dist[s] = value
                heappush(queue, (value, s))
    assert len(dist) == m
    return max(dist.values()) - m + 1


def verify():
    for q, r, expected in [
        ('2', '1', False), ('1', '1/3', True), ('2/3', '1', False),
        ('2/5', '2/3', False), ('2/5', '3/5', True),
        ('4/9', '5/4', True), ('3/10', '7/5', False),
        ('3/2', '2/3', False), ('1/2', '7/3', True),
        ('6/35', '19/3', False),
    ]:
        assert splits(q, r) == expected, (q, r)

    count = 0
    for triple in combinations_with_replacement(range(1, 9), 3):
        if gcd(*triple) != 1:
            continue
        products = {1}
        for n in range(1, 5):
            products = {x*y for x in products for y in triple}
            bound = n * (min(triple)-1) * max(triple)**n
            assert conductor(products) <= bound, (triple, n)
            count += 1
    assert count == 380
    print(count, "product bounds verified")

    q, r = Fraction(2, 5), Fraction(3, 5)
    assert r**5 + q*r**4 + q**2*r**3 + q**4*r + 2*q**5 == Fraction(1, 5)
    # q+r=1 permits homogenization without changing the value.
    for n in range(1, 6):
        target = 5**(n-1)
        reachable = {0}
        for k in range(n+1):
            coin = 2**k * 3**(n-k)
            for x in range(coin, target+1):
                if x-coin in reachable:
                    reachable.add(x)
        assert (target in reachable) == (n == 5)
    print("Minimum total degree for 1/5 at (2/5, 3/5) is 5")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O to enable verification")
    verify()
