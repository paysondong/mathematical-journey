"""Exact stress checks for the line argument and the prime extension.
The input points here are deliberately supersets of, or synthetic substitutes
for, actual digit hits. Test the geometric steps even when true hits are sparse.
"""
from math import gcd
from collections import defaultdict
import json

def vp(x,p):
    assert x
    i=0
    while x%p==0:
        i+=1
        x//=p
    return i

def order(p):
    m=1
    while pow(2,m,p)!=1:
        m+=1
    return m,vp(2**m-1,p)

def collinear(G):
    if len(G)<3:
        return True
    n,v=G[0]
    a,c=G[1][0]-n,G[1][1]-v
    return all((x-n)*c==(y-v)*a for x,y in G[2:])

def inspect(p,N,points,stats):
    assert points
    m,u=order(p)
    assert all(N<=n<2*N and (2*p)**n < 2**v < 2*(2*p)**n for n,v in points)
    for j in range(1,N+1):
        modulus=p**j
        groups=defaultdict(list)
        for n,v in points:
            groups[pow(2,v,modulus)*pow(3,-n,modulus)%modulus].append((n,v))
        if all(collinear(g) for g in groups.values()):
            break
        I=m*p**max(0,j-u)
        for g in groups.values():
            if len(g)<3: continue
            n,v=g[0]
            a,c=g[1][0]-n,g[1][1]-v
            for x,y in g[2:]:
                det=a*(y-v)-c*(x-n)
                assert det%I==0 and abs(det)<2*N
                stats['determinants']+=1
                stats['nonzero_determinants']+=int(bool(det))
    else:
        raise AssertionError('No collinear depth')
    stats['strip_sets']+=1
    stats['largest_first_collinear_depth']=max(stats['largest_first_collinear_depth'],j)
    for g in groups.values():
        n,v=g[0]
        x,y=g[-1]
        if n==x:
            assert p**j*m<=4*p**(u+1)*N
            continue
        common=gcd(x-n,y-v)
        a,c=(x-n)//common,(y-v)//common
        ratio=pow(2,c,modulus)*pow(3,-a,modulus)%modulus
        step=1
        while pow(ratio,step,modulus)!=1:
            step+=1
            assert step<=common
        assert common%step==0
        a*=step
        c*=step
        L=common//step+1
        assert L*p**j*m<=4*p**(u+1)*N
        assert all((k-n)%a==0 and (k-n)*c==(l-v)*a for k,l in g)
        stats['nonsingleton_classes']+=1
        stats['max_slots']=max(stats['max_slots'],L)
        if L<5:
            continue
        t=vp(2**c-3**a,p)
        s=1
        while p**s<L:
            s+=1
        assert j<=t<2*a and t+s<=N
        mod=p**(t+s)
        vals=[pow(2,v+i*c,mod)*pow(3,-n-i*a,mod)%mod for i in range(L)]
        assert len(set(vals))==L and len({w%p**t for w in vals})==1
        stats['long_classes']+=1
        stats['long_classes_with_t_above_d']+=int(t>j)

def prefix_test(p,limit=12):
    # Build by integer numerators rather than normalized states.
    prev=[(2,())]
    for j in range(1,limit+1):
        layer=[]
        for M,w in prev:
            h=M//2**j
            children=[]
            for a in (0,p,2*p-3):
                L=3*M+2*a*(2*p)**(j-1)
                if L%2**(j+1):
                    continue
                assert L//2**(j+1)==(3*h+a*p**(j-1))//2
                children.append(L//2**(j+1))
                if L%p:
                    layer.append((L,w+(a,)))
            assert len(children)==1+h%2
            if h%2:
                assert (children[1]-children[0])%2==int(p%4==1)
        for d in range(1,j+1):
            # At the same j, multiplication by 3^j is invertible modulo p^d.
            pairs={(M%p**d,word[:d]) for M,word in layer}
            assert len(pairs)==len({a for a,b in pairs})==len({b for a,b in pairs})
        prev=layer
    return len(prev)

def main():
    stats=dict(strip_sets=0,determinants=0,nonzero_determinants=0,
        largest_first_collinear_depth=0,nonsingleton_classes=0,
        max_slots=0,long_classes=0,long_classes_with_t_above_d=0)
    primes=(5,7,11,13,17,19,23,29,31,1093)
    lengths={}
    for p in primes:
        lengths[p]=prefix_test(p)
        for N in (2,5,13,30,97,256,513):
            pts=[(n,((2*p)**n).bit_length()) for n in range(N,2*N)]
            inspect(p,N,pts,stats)
        # Deliberately collinear samples in one depth-1 class.
        if p==5:
            N=4096
            for a in range(1,350):
                c=((2*p)**a).bit_length()
                for b in (c,c-1):
                    if (2**b-3**a)%p: continue
                    v=((2*p)**N).bit_length()
                    g=[(N+i*a,v+i*b) for i in range((N-1)//a+1)
                       if ((2*p)**(N+i*a)).bit_length()==v+i*b]
                    if len(g)>=5:
                        inspect(p,N,g,stats)
    assert order(1093)[1]>=2
    assert stats['long_classes'] and stats['nonzero_determinants'] and stats['long_classes_with_t_above_d']
    # Strict exponent and constant inequalities in the paper, using integers.
    f,g=0,1
    for _ in range(1000):
        f,g=g,f+g
    # phi^1000 < phi^1000+phi^(-1000) = 2F_1001 - F_1000
    assert 2*g-f<5**299
    assert 3165*2**9<5**9 and 3165**4>5**18 and 3165*2**18>3**18
    return dict(prefix_count_at_12=lengths,geometry=stats,exponent_checks=True)

if __name__=='__main__':
    if not __debug__: raise ValueError('Assertions must be on')
    print(json.dumps(main(),indent=2))
