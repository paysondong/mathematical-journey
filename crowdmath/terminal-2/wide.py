"""Simultaneous, deterministic scan of all odd parts <= 1000 coprime to 30.
Exact dyadic enclosure, modular join at depth 16, second filter at 22.
All degrees below 22 are decoded directly. A survivor at >=22 aborts the certificate.
"""
from math import gcd
from collections import defaultdict
import json
from sieve import allowed,decide

def run():
    N,D,E=10**7,16,22
    odds=[x for x in range(1,1001) if gcd(x,30)==1]
    assert len(odds)==266
    m=5**D
    first=allowed(D)
    second=allowed(E)
    # v = bit_length(10^n) - bit_length(O) or one more.
    groups=defaultdict(list)
    for o in odds:
        for offset in (-o.bit_length(),1-o.bit_length()):
            inv=pow(o,-1,m)*pow(2,-offset,m)%m
            for y in first:
                groups[y*inv%m].append((o,offset))
    # lo 2^(b-128) <= 10^n <= hi 2^(b-128), b = bit_length(10^n).
    lo=hi=2**127
    b=1
    w=2
    step={j:pow(2,j,m)*pow(3,-1,m)%m for j in (3,4)}
    hits=[]
    first_pass=0
    for n in range(1,N+1):
        lo*=10
        hi*=10
        j=lo.bit_length()-128
        lo>>=j
        hi=(hi+(1<<j)-1)>>j
        assert 2**127<=lo<=hi<2**128
        b+=j
        w=w*step[j]%m
        if n<E:
            assert b==(10**n).bit_length()
            for o in odds:
                v=(10**n//o).bit_length()
                if v<=n: continue
                result=decide(o,n,v)
                if result:
                    hits.append(dict(O=o,n=n,v=v,digits=result))
        elif w in groups:
            for o,offset in groups[w]:
                first_pass+=1
                v=b+offset
                if (o*pow(2,v,5**E)*pow(3,-n,5**E))%5**E in second:
                    raise ArithmeticError(('Deep survivor. Decode exactly before claiming completeness',n,o,v))
    return dict(limit=N,odd_part_bound=1000,odd_parts=len(odds),degree_odd_part_pairs=len(odds)*N,
                direct_through=E-1,depths=[D,E],residue_counts=[len(first),len(second)],
                shallow_count=first_pass,deep_count=0,hits=hits)
if __name__=='__main__':
    if not __debug__: raise ValueError('Assertions must be on')
    print(json.dumps(run(),indent=2))
