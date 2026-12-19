"""Two independent counts of all depth-18 continuations of the digit tree.
Method 1 uses the transition t -> (3t+d)/10, t in the 2-adic integers.
Method 2 enumerates two sets of 3^9 words and joins their integer remainders.
"""
from collections import Counter, defaultdict
from itertools import product
import json

def via_states(digits,D):
    counts=[1]
    maxima=[1]
    for j in range(1,D+1):
        m=2**(j-1)
        inv=pow(5,-1,m)
        new=[]
        for t in range(2*m):
            new.append(sum(counts[((3*t+d)//2*inv)%m] for d in digits if (3*t+d)%2==0))
        counts=new
        maxima.append(max(counts))
    return counts,maxima

def via_words(digits,D):
    # A_j=3^j t + d1*3^(j-1) + ... + dj*10^(j-1), final state A_j/10^j.
    # A_D divisible by 2^D iff each A_j divisible by 2^j.
    assert D%2==0
    k=D//2
    m=1<<D
    mask=(1<<k)-1
    sums=Counter()
    for word in product(digits,repeat=k):
        s=0
        for j,d in enumerate(word):
            s=3*s+10**j*d
        sums[s%m]+=1
    low=defaultdict(list)
    high=Counter()
    for s,c in sums.items():
        a=(3**k*s)%m
        low[a&mask].append((a,c))
        high[10**k*s%m]+=c
    count=[0]*m
    scale=pow(-3**D,-1,m)
    for group in low.values():
        for a,c in group:
            for b,d in high.items():
                count[(a+b)*scale%m]+=c*d
    return count

def test(digits,D=18):
    c,maxima=via_states(digits,D)
    assert c==via_words(digits,D)
    assert sum(c)==3**D
    C=max(c)
    assert C<=3165
    # Integer certificates for each leftover depth r: B_r <= 2*3165^(r/18).
    assert all(v**18<=2**18*3165**r for r,v in enumerate(maxima))
    assert 3165**1000 < 5**(18*279)
    return dict(digits=digits,max_by_depth=maxima,first_max_state=c.index(C),number_of_states=len(c),
                sum_of_counts=sum(c),independent_counts_agree=True)

if __name__=='__main__':
    if not __debug__: raise ValueError('Assertions must be on')
    print(json.dumps([test((0,5,7)),test((0,5,10))],indent=2))
