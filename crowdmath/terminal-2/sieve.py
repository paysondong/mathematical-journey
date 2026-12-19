"""Exact scan of Yi's Proposition 13.1(2). No logs or floating point.
CPython 3.10+. Default: O=1 through 10^7, other O prime to 30 up to 60 through 10^6.
n=0 (x=2) is handled separately. No draft code imported.
"""
from math import gcd
from fractions import Fraction as F
import argparse, json

def allowed(depth):
    # A = 2 + sum_{j=1}^i (d_j/5)(10/3)^j = 2^(i+1) h_i/3^i.
    # d_j here starts from the right of the word.
    h=[1]
    for j in range(1,depth+1):
        p5=5**(j-1)
        h=[(3*t+d*p5)//2 for t in h
           for d in ((5,) if j==1 else (5,7) if t%2 else (0,))]
    m=5**depth
    residues={t*pow(2,depth+1,m)*pow(3,-depth,m)%m for t in h}
    assert len(residues)==len(h)
    return residues

def decide(O,n,v):
    # Independent decoding, reducing from the constant digit modulo 3.
    # Store the tail as a numerator over 10^k.
    a=O<<v
    b=10**n
    if not (b<a<2*b):
        return None
    digits=[]
    for k in range(n,0,-1):
        d=(0,5,7)[a%3]
        a,rem=divmod(a-d*(b//5),3)
        b//=10
        if rem or not 0<a<=2*b:
            return None
        digits.append(str(d))
    if a!=2:
        return None
    assert digits[0]!='0' and digits[-1]!='7'
    return ''.join(digits)

def scan(single=10**7,box=10**6,cutoff=60,D=20):
    assert 1<=box<=single and 1<=D<=30 and 1<=cutoff<2**64
    group=[i for i in range(1,cutoff+1) if gcd(i,30)==1]
    m=5**D
    allowed_set=allowed(D)
    # lo*2^e <= 10^n <= hi*2^e, both mantissas are integers.
    lo=hi=1<<127
    e=-127
    w=pow(2,e,m)
    steps={j:pow(2,j,m)*pow(3,-1,m)%m for j in (3,4)}
    powers=[pow(2,j,m) for j in range(129)]
    states={o:[0,0,0] for o in group}
    hits=[]
    active=group
    for n in range(1,single+1):
        if n==box+1:
            active=(1,)
        lo*=10
        hi*=10
        j=lo.bit_length()-128
        lo>>=j
        hi=(hi+(1<<j)-1)>>j
        e+=j
        w=w*steps[j]%m
        for O in active:
            f=(lo//O).bit_length()
            # Verify the upper endpoint is in the same power-of-two bin.
            if hi>=O<<f:
                raise ArithmeticError(('Use wider mantissas',n,O))
            v=e+f
            if v<=n:
                continue
            stats=states[O]
            stats[0]+=1
            if n>=D:
                stats[1]+=1
                if (O*powers[f]*w)%m not in allowed_set:
                    continue
                stats[2]+=1
            digits=decide(O,n,v)
            if digits is not None:
                hits.append(dict(O=O,n=n,v=v,digits=digits))
    return dict(parameters=dict(single=single,box=box,cutoff=cutoff,depth=D),
                scope='1 <= n, gcd(O,30)=1, 1 < x < 2, v>n. For n=0 add (O,n,v)=(1,0,1).',
                residue_count=len(allowed_set),hits=hits,degree_odd_part_pairs=single+(len(group)-1)*box,
                columns=['v>n','screened at n>=D','passed residue test at n>=D'],counts=states)

if __name__=='__main__':
    if not __debug__: raise ValueError('Assertions must be on')
    p=argparse.ArgumentParser(description=__doc__)
    for name,default in [('single',10**7),('box',10**6),('cutoff',60),('depth',20)]:
        p.add_argument('--'+name, type=int,default=default)
    a=p.parse_args()
    print(json.dumps(scan(a.single,a.box,a.cutoff,a.depth),indent=2))
