"""Small exhaustive and stress tests for the proof, separate from the large scans."""
from functools import lru_cache
from fractions import Fraction as F
from itertools import product
import json
from pathlib import Path
from sieve import allowed,decide
from crosscheck import residues

q,r=F(3,10),F(7,5)
# A layer is the tuple of Y exponents of its individual monomials.
layers=[]
for a,b,c in product(range(3),repeat=3):
    value=a+b*r+c*r*r
    if value<=2:
        layers.append((value,(0,)*a+(1,)*b+(2,)*c))
assert r**3>2

@lru_cache(None)
def all_expansions(x,degree):
    if x==0: return ((),)
    if degree<0: return ()
    assert 0<x<=2
    result=[]
    for c,layer in layers:
        y=(x-c)/q
        if y<0 or y.denominator%3==0: continue
        # For this family, every remaining layer is bounded, checked not assumed.
        assert y<=2
        for tail in all_expansions(y,degree-1):
            result.append((layer,)+tail)
    return tuple(result)

def words():
    count=0
    shapes=0
    for n in range(9):
        for ds in product((0,5,7),repeat=n):
            if n and ds[-1]==7: continue
            x=F(2)
            for d in reversed(ds):
                x=F(d,5)+q*x
            a=x*10**n
            assert a.denominator==1
            a=a.numerator
            assert a%5 and ((a%3==0)==bool(n and ds[0]==0))
            assert (x>1)==(a%3!=0)
            expected=tuple({0:(),5:(0,),7:(1,)}[d] for d in ds)
            exps=set(all_expansions(x,n+3))
            assert exps=={expected+((1,),)*i+((0,0),) for i in range(4)}
            count+=1
            shapes+=len(exps)
    assert all_expansions(2,0)==(((0,0),),)
    return count,shapes

def tree(single):
    digits=(0,5,10) if single else (0,5,7)
    bank=[(2,())]
    for j in range(1,17):
        bank=[(3*m+2*d*10**(j-1),prefix+(d,)) for m,prefix in bank for d in digits
              if not (j==1 and d==7) and (3*m+2*d*10**(j-1))%(1<<(j+1))==0]
        for depth in range(1,j+1):
            mod=5**depth
            inv=pow(3,-j,mod)
            table={}
            reverse={}
            for m,w in bank:
                key=m*inv%mod
                pfx=w[:depth-int(single)]
                assert table.setdefault(key,pfx)==pfx
                assert reverse.setdefault(pfx,key)==key
        if not single:
            assert set(table)==allowed(j)==residues(j)
    return len(bank)

def valuation(x,p):
    assert x!=0
    a=0
    while x%p==0:
        a+=1
        x//=p
    return a

def lines():
    # Synthetic progression steps with |c-a log_2(10)| < 1.
    # Test the exact valuation identity, including higher initial congruences.
    tested=0
    seen=set()
    for a in range(1,501):
        for c in ( (10**a).bit_length()-1,(10**a).bit_length() ):
            t=valuation(2**c-3**a,5)
            if not t: continue
            assert t<2*a
            seen.add(t)
            for k in (1,2,4,5,10,25,125,625):
                mod=5**(t+valuation(k,5)+1)
                assert valuation((pow(2,c*k,mod)-pow(3,a*k,mod))%mod,5)==t+valuation(k,5)
                tested+=1
    return tested,sorted(seen)

def illustration():
    points=[(52+12*i,173+40*i) for i in range(5)]
    assert all(10**n<2**v<2*10**n for n,v in points)
    vals=lambda m:[pow(2,v,m)*pow(3,-n,m)%m for n,v in points]
    assert vals(25)==[12,7,2,22,17]
    assert vals(125)[3]==22
    assert allowed(2)=={22} and allowed(3)=={47}
    assert all(decide(1,n,v) is None for n,v in points)
    return dict(mod_25=vals(25),mod_125=vals(125))

def files():
    data=Path(__file__).resolve().parent/'output'
    get=lambda name:json.loads((data/(name+'.json')).read_text())
    w,c=get('wide'),get('independent')
    assert w['hits']==c['small_hits']
    assert w['degree_odd_part_pairs']==2660000000
    assert w['deep_count']==len(c['deep_candidates'])==0
    assert [(row['O'],row['n'],row['v']) for row in w['hits']]==[(1,1,4),(163,4,6),(451,4,5),(179,5,10)]
    for row in w['hits']:
        n,o,v=row['n'],row['O'],row['v']
        assert decide(o,n,v)==row['digits']
        assert 5*(o<<v)==10*3**n+sum(int(d)*3**i*10**(n-i) for i,d in enumerate(row['digits']))
    assert get('branches')[0]['max_by_depth'][-1]==3165
    assert get('branches')[1]['max_by_depth'][-1]==2775
    return True

if __name__=='__main__':
    if not __debug__: raise ValueError('Assertions must be on')
    print(json.dumps(dict(words_and_expansions=words(),terminal_depth_16=tree(False),
            one_generator_depth_16=tree(True),lte_checks_and_start_orders=lines(),
            example_page_5=illustration(),certificates_agree=files()),indent=2))
