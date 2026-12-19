"""Independent full-box certificate. No floating point, no imports from sieve.py.
The upper search deliberately accepts several possible exponent values per n.
"""
from math import gcd
from collections import defaultdict
import json

def residues(D):
    # Integer numerator of 2 + sum (d_j/5)(10/3)^j after multiplication by 3^D.
    layer=[2]
    for j in range(1,D+1):
        layer=[3*u+2*d*10**(j-1) for u in layer for d in (0,5,7)
               if (3*u+2*d*10**(j-1)) % 2**(j+1)==0]
    # Non-normalized words with d1=7 have residue zero modulo 5.
    return {u*pow(3,-D,5**D)%5**D for u in layer if u%5}

def small(odds,D):
    found=[]
    for n in range(1,D):
        for o in odds:
            x=10**n
            v=(x//o).bit_length()
            m=o*2**v
            if v<=n or not x<m<2*x:
                continue
            t=(m-2*3**n)//2
            # t=sum d_i*3^i*10^(n-1-i)
            digits=''
            for i in reversed(range(n)):
                d=(t*pow(3,-i,10))%10
                if d not in (0,5,7):
                    break
                t=(t-d*3**i)//10
                digits=str(d)+digits
            if len(digits)==n and t==0:
                found.append(dict(O=o,n=n,v=v,digits=digits))
    return found

def check(wide=False):
    M=10**7
    cutoff=M if wide else 10**6
    odds=[i for i in range(1,1001 if wide else 61) if gcd(i,30)==1]
    assert 2**13301<10**4004 and 10**8651<2**28738
    assert M*(28738*4004-13301*8651)<4004*8651
    # t=floor(n*13301/4004), hence t < log2(10^n) < t+2.
    # If s=floor(log2(O)), v must be t-s, t-s+1 or t-s+2.
    D=10
    E=21
    m=5**D
    shallow=residues(D)
    deep=residues(E)
    small_hits=small(odds,E)
    lookup=defaultdict(list)
    for o in odds:
        for offset in range(1-o.bit_length(),4-o.bit_length()):
            for a in shallow:
                lookup[a*pow(o,-1,m)*pow(2,-offset,m)%m].append((o,offset))
    step={j:pow(2,j,m)*pow(3,-1,m)%m for j in (3,4)}
    t=0
    w=1
    shallow_count=0
    possible=[]
    for n in range(1,M+1):
        u=n*13301//4004
        w=w*step[u-t]%m
        t=u
        if n<E or w not in lookup:
            continue
        for o,delta in lookup[w]:
            if n>cutoff and o!=1:
                continue
            v=t+delta
            shallow_count+=1
            if (o*pow(2,v,5**E)*pow(3,-n,5**E))%5**E in deep:
                possible.append((o,n,v))
    assert not possible
    return dict(odd_parts=len(odds),degree_limit=M,other_limit=cutoff,small_hits=small_hits,shallow_modulus=m,deep_modulus=5**E,
        shallow_residues=len(shallow),deep_residues=len(deep),
        overcounted_exponent_cases=3*((M-E+1)+(len(odds)-1)*(cutoff-E+1)),
        shallow_candidates=shallow_count,deep_candidates=possible)

if __name__=='__main__':
    if not __debug__: raise ValueError('Assertions must be on')
    import sys
    print(json.dumps(check('--wide' in sys.argv),indent=2))
