#set document(title:"Atoms with a terminal 2 and a power bound for the IDF digit equation")
#let ink=rgb("#162c41")
#let teal=rgb("#09695f")
#let grey=rgb("#4e6772")
#set page(paper:"a4", margin:(x:21mm,top:23mm,bottom:22mm),
 header: context {set text(size:8.4pt,fill:teal); [CROWDMATH 2026     /     RATIONAL SEMIRINGS #h(1fr) RESEARCH NOTE   •   WORKING DRAFT]},
 footer: context {set text(size:8.6pt,fill:grey); [19 DECEMBER 2026    /    EXTERNAL REVIEW PENDING #h(1fr) #counter(page).display("1")   /   #counter(page).final().first()]})
#set text(font:"Libertinus Serif",size:11.5pt,fill:ink,lang:"en")
#set par(leading:0.58em,spacing:0.83em,justify:false)
#let title(t)=block(below:13pt)[#text(size:22pt,weight:"bold",t)]
#let sub(t)=block(above:12pt,below:5pt)[#text(size:14pt,weight:"bold",fill:teal,t)]
#let note(t)=block(width:100%,fill:rgb("#edf6f4"),inset:10pt,stroke:(left:2pt+teal),above:10pt,below:10pt,t)
#let small(t)=text(size:9.8pt,fill:grey,t)
#let yi="https://artofproblemsolving.com/community/c4514724h3940404_updated_problem_2_solution"
#let forum="https://artofproblemsolving.com/polymath/mitprimes2026/f/c4514724h3952042_open_problem_2__write_up"
#show link: set text(fill:teal)
#let done=box[$square$]
#title[Atoms with a terminal 2 and a power bound for the IDF digit equation]
Let $q=3/10$, $r=7/5=2-2q$, $S=NN_0[q,r]$ and $M=S without {0}$ under multiplication. We ask how many irreducible divisors a fixed element can have. The IDF property requires this number to be finite up to associates for every element of $M$.

#sub[The equation]
In #link(yi)[Hyunjun Yi’s Proposition 13.1(2)], fix a positive odd integer $O$ with $5 ∤ O$. Consider the following equation.
#show <eq>: set math.equation(numbering:"(1)")
$ 5 dot 2^v O = 10 dot 3^n + sum_(i=0)^(n-1) d_i 3^i 10^(n-i), quad d_i in {0,5,7}, quad v>n. $ <eq>
Here $n>=0$ and $v$ are integers. The associated element is
$ x=(O 2^v)/10^n=sum_(i=0)^(n-1) t_i q^i+2q^n, quad t_i=d_i/5. $
We read the word from the constant term. To study divisibility we will read it backwards.

#note[*Theorem A · Removing the atom condition.* For any solution of (1), the associated element is an atom exactly when $3 ∤ O$. Thus the IDF question reduces to finiteness of all solutions for each $O$ coprime to 30.]

#note[*Theorem B · A bound without a run restriction.* For $gcd(O,30)=1$ and integer $N>=1$, the number of solution degrees $N<=n<2N$ is at most
$ 8 N^delta, quad delta=log_5 ((1+sqrt(5))/2) < 0.299. $
This bound is elementary. A finite, reproducible calculation replaces it by $10 N^beta$ with $beta=(log_5 3165)/18<0.279$. Neither bound requires control of digit changes.]

#sub[Why the count works]
A run is a maximal block of identical digits. We use parity to count allowed digit prefixes. A congruence forces points $(n,v)$ sharing a long enough prefix onto a line. A second congruence count on that line limits how many positions can survive. Page 5 gives a five-point example.

#sub[What is still missing]
The original finiteness question is open in this analysis. Even a sequence of exponentially separated degrees could be infinite while satisfying these counts. Page 7 gives the exact results of two finite searches through degree ten million. Page 8 extends the argument to larger primes. Page 9 applies it to a separate one-generator question.

#small[This follow-up to #link("https://github.com/paysondong/mathematical-journey/tree/main/crowdmath/exact-checks")[Research Log 8] is a working draft for mathematical review. Page 9 identifies the sources of the problem and the arguments proposed here. No priority claim is made.]
#pagebreak()
#title[1   When does a terminal 2 force an atom?]
A unit is an element having an inverse in $M$. An atom is a nonunit whose every two-factor decomposition contains a unit. In $R=ZZ[1/10]$ we can reduce modulo 3. Since $q equiv 0$ and $r equiv 2$, any expansion with nonzero residue contains a term of $q$-degree zero and has value at least 1. If two elements multiply to 1, neither has zero residue, so both are at least 1 and both equal 1. In particular, associates in $M$ are equal.

#sub[Normalization and all possible expansions]
For the moment only assume $x=sum_(i<n)t_i q^i+2q^n$ with $t_i in {0,1,r}$. Delete terminal copies of $r$ before the 2 using $r+2q=2$. Call the resulting length $n$. In (1) this is automatic since $d_(n-1)=7$ would make $10^n x$ divisible by 5. The empty word gives 2.

Put $s_n=2$, $s_i=t_i+q s_(i+1)$. If $n>0$, then $0<s_i<2$ for all $i<n$. Indeed $s_(n-1)<=1+2q<2$, and $r+2q=2$. Any finite expansion in monomials can be grouped as $D+q Y_0$, with $D$ a sum of powers of $r$. Below 2 the possibilities for $D$ are $0,1,r,r^2$. Their residues are $0,1,2,1$. The only ambiguity is between 1 and $r^2$, but when $t_i=1$ we have $s_i<=8/5<r^2$. Thus $D$ consists precisely of the indicated digit, even when that digit is $r$.

At 2 the only options with residue 2 are two constants or one $r$. In the latter case division of the remaining sum by $q$ gives another expansion of 2 with fewer terms. This proves that every polynomial representing $x$ over $NN_0$ has the following form for some $h>=0$, with $X,Y$ evaluated at $q,r$ and $T_i$ denoting $0,1,Y$ respectively.
$ F(X,Y)=sum_(i<n) T_i X^i + Y sum_(j=n)^(n+h-1) X^j + 2 X^(n+h). $

#sub[Factor the actual product polynomial]
Suppose $n=0$ or $t_0!=0$. From any factorization take expansions of both factors. Their formal product $U V$ is one of the above $F$. Its leading coefficient in $X$ is 2, so the two leading coefficients in $NN_0[Y]$ are 2 and 1 in some order. Say the former belongs to $U$. Since $F(0,Y)!=0$, the factor $V$ has a nonzero constant layer in $X$. Therefore the layer at $deg_X U$ contains at least two copies of a monomial. No layer below the top has this property. It follows that $deg_X V=0$, so $V$ equals its leading coefficient 1. Thus $x>1$ is an atom.

If $t_0=0$, then $x=q s_1$. No tail equals 1. A zero digit gives a tail below 1, a nonzero digit gives a tail above 1, and the endpoint is 2. This factorization is nontrivial. Finally $10^n x=2^v O$ has zero residue modulo 3 exactly when the first digit is zero. This proves the atom test in Theorem A. #done

#note[*A check at each boundary.* For the empty word, both $2$ and $r+2q$ describe the same atom. A first digit zero really changes the answer. For $(O,n,v)=(3,2,4)$ the word 05 gives $q+2q^2=q(1+2q)$ in (1). Both factors are nonunits. For a case with $t_0=r$, the zero before the final 2 in $r+2q^2$ prevents shortening and the nonzero constant layer forces an atom.]
#pagebreak()
#title[2   Why this test suffices for IDF]
This page expands the reduction in Yi’s Sections 3, 12 and 13. It explains exactly where the restriction $v>n$ enters. The later counting proof can be read independently.

#sub[Digits and large tails]
Write $D={0,1,r}$. We have $S=D+q S$, with disjoint pieces distinguished modulo 3. For the inclusion from left to right, $D+q S$ contains the generators and is closed under addition and multiplication by the identities
$ 2=r+2q, quad 1+r=8q, quad 2r=1+6q, quad r^2=1+q(2+4q). $
For $u in R$, choose $d in D$ of the same residue. Passing to $(u-d)/q$ removes one power of 10 from a denominator $10^m$ for $m>=1$. The numerator difference is divisible by 3. For $u>=2$ the next value is at least $(2-r)/q=2$. Induction down to integers puts every such $u$ in $S$.

Suppose $x>1$ in $S$ has a digit tail $w>2$, say $x=P+q^k w$ with $P in S$. There are units $g$ of $R$ in $S$ arbitrarily close to 1 from above, with $g-1 in 3^k R$. Indeed, take $l>=k$ large. The numbers $2^a 5^b$ with both exponents integral multiples of the order of the unit group modulo $3^l$ are dense in the positive reals, since $log_5 2$ is irrational. For example, the pigeonhole principle applied to fractional parts of multiples of this logarithm gives arbitrarily small positive differences in the additive group of logarithms. Integer multiples of such a difference meet every prescribed open interval. Choose such a $g$ between $1+2q^l$ and $1+3q^l$. Then $(g-1)/q^l in R$ lies between 2 and 3, hence in $S$. For $g$ close enough,
$ x/g=P+q^k (w-x(g-1)/(g q^k)) $
has the parenthesized term in $R$ above 2. Both factors $g,x/g$ exceed 1, so $x$ is reducible.

#sub[The remaining possibilities]
Every atom above 1 therefore has digit tails at most 2. The denominator descent ends at 0, 1 or 2. A finite digit expansion ending at degree $m$ in 1 has $10^m x$ integral, odd and prime to 5. Modulo 5 only the last term and a possible preceding $r$ matter, giving $3^m$ or $17 dot 3^(m-1)$. If it ends in $r$, the same conclusions hold for $5 dot 10^m x$, by its last term. Below 1 any atom must be $q$, since every such element is in $q S$.

Fix $y in M$. If $x$ divides $y$, the part of the reduced numerator of $x$ coprime to 10 divides that of $y$, since $y/x in R$. Thus the finite endings above give only finitely many possibilities, as $x>1$ bounds $m$ for each numerator. For an atom above 1 with a normalized terminal 2 at positive degree, $10^n x$ is prime to 5 and its odd part $O$ likewise ranges over finitely many values. If $v<=n$ then $5^n < O$. For $v>n$ apply Theorem A. Conversely all such atoms for one $O$ divide $4O$, since $4O/x in R$ is at least 2. Different degrees are distinct by $v_5(x)=-n$, and each degree has at most one $v$ since $1<x<2$ at positive degree. The digits are unique by reduction modulo 3. Degree zero contributes just 2. This proves the equivalence. #done
#pagebreak()
#title[3   A digit tree with Fibonacci growth]
Fix $O$ coprime to 30. Call a pair $(n,v)$ a hit if it satisfies (1) with a permissible word and $n>=1$. Write $z=10/3$ and reverse the digits by $a_j=d_(n-j)$ for $1<=j<=n$. Then
$ A_j=2+sum_(i=1)^j (a_i/5)z^i, quad A_n=O 2^v 3^(-n). $
Let $v_l$ denote the exponent of a prime $l$ in a rational number. Congruences below are between rationals whose denominators are units at the prime in question.

#sub[Parity selects the next digit]
The discarded terms after position $j$ have 2-adic valuations at least $j+1$. Since $v>n$, every prefix satisfies $v_2(A_j)>=j+1$. Moreover $3^j A_j$ is integral. Hence
$ h_0=1, quad h_j=(3^j A_j)/2^(j+1)=(3h_(j-1)+a_j 5^(j-1))/2 in ZZ. $
An even parent permits only 0. An odd parent permits 5 and 7, and the resulting children have opposite parity because their difference is $5^(j-1)$. At the root the digit 7 is forbidden by normalization, so $a_1=5$. The recurrence provides necessary conditions throughout. It does not test the odd part by itself.

#note[*Branch bound.* From any node the number of descendants $s$ steps down is at most $F_(s+2)<=phi^(s+1)$, where $F_0=0$, $F_1=1$ and $phi=(1+sqrt(5))/2$. Indeed an even node has at most $F_(s+1)$ descendants and an odd node at most $F_(s+2)$. At $s=0$ both bounds equal 1. The two possible transitions give the induction.]

#sub[Residues identify prefixes exactly]
For hits of length at least $d>=1$, equality of $O 2^v 3^(-n)$ modulo $5^d$ is equivalent to agreement in the first $d$ reversed digits. Agreement suffices since terms beyond $d$ have 5-adic valuation at least $d$. If the first disagreement is at $j<=d$, the two choices must be 5 and 7 by the common parent. Their difference contributes valuation exactly $j-1$. Every later contribution has valuation at least $j$. Thus it cannot cancel the discrepancy.

Consequently there is one residue at depth 1, at most $phi^d$ classes at depth $d$, and at most $phi^(s+1)$ classes at depth $d+s$ above any fixed depth-$d$ class. These bounds apply to any subset of hits of length at least the depth used. In particular they hold when the starting degree is much larger than the depth.

#sub[An example with the digit 7]
Read the word 77005 from right to left. The recurrence gives
#align(center)[#table(columns:7,align:center,stroke:none,inset:(x:10pt,y:5pt),
  fill:(x,y)=>if x==0 or y==0 {rgb("#edf6f4")},
  [$j$],[0],[1],[2],[3],[4],[5],
  [$a_j$],[–],[5],[0],[0],[7],[7],
  [$h_j$],[1],[4],[6],[9],[451],[2864])]
The last value is $2864=2^4 dot 179$. Thus $10^5 x=2^6 h_5=2^10 dot 179$, recovering the last row of page 7. At the fourth step, choosing 5 instead of 7 would produce $h_4=326$. This is even, so the next digit would have to be zero. This is the parity split used above.

#pagebreak()
#title[4   Count by the first collinear level]
Consider hits $N<=n<2N$ with $N>=2$. The case $N=1$ is immediate. Put $alpha=log_2 10$. All hit points $(n,v)$ lie in the strip
$ 0 < v-alpha n+log_2 O < 1. $
Each $n$ gives at most one point. For $j>=1$ set
$ Lambda_j={ (a,c) in ZZ^2 : 2^c 3^(-a) equiv 1 mod 5^j }. $
Points with the same depth-$j$ residue differ by a vector of $Lambda_j$. For any two vectors $(a,c),(a',c')$ in this lattice, $2^(c a'-c'a) equiv 1 mod 5^j$. Thus the determinant is divisible by $I_j=4 dot 5^(j-1)$. Indeed 2 has order 4 modulo 5 and $v_5(2^4-1)=1$. For $u equiv 1 mod 5$, $u!=1$, the binomial theorem gives $v_5(u^k-1)=v_5(u-1)+v_5(k)$ for $k>=1$ by separating fifth powers from powers coprime to 5.

#sub[Find short progressions]
Any two differences of hit points have determinant of absolute value less than $2N$. The shear $(a,c) mapsto (a,c-alpha a)$ preserves determinants and puts each difference inside $(-N,N) times (-1,1)$. Let $d$ be the first depth at which every residue class of hits lies on a line, allowing empty classes and singletons. Such a depth exists by $d=N$, since $I_N>2N$.

For a nonsingleton class, take the step $(a,c)$ with $a>0$ generating the intersection of its line direction with $Lambda_d$. This subgroup is cyclic since it is a nonzero subgroup of the integer points on a rational line. Fill the slots between the extreme hits. Their difference is $(L-1)(a,c)$ for some $2<=L<=N$. Intermediate slots need not be hits.

#note[*Length estimate.* Every class, with $L=1$ for a singleton, satisfies $L<=(25N)/5^d$. For $d=1$ use $L<=N$. Otherwise a class at depth $d-1$ contains a noncollinear triple, so $I_(d-1)<2N$. One difference $w$ of that triple is independent of the given step. Thus
$ (L-1)I_(d-1)<=abs(det((L-1)(a,c),w))<2N. $
Since $2N/I_(d-1)>1$, this gives $L<=(4N)/I_(d-1)=(25N)/5^d$, also for singletons. The triple can come from a different class, since only membership of its differences in $Lambda_(d-1)$ is used.]

#sub[Five slots in a strip]
Take $O=1$ and $N=52$. For $i=0,...,4$ the points $(52+12i,173+40i)$ all lie in the strip. This follows by checking $10^n<2^v<2 dot 10^n$ at the two endpoints, since the strip is convex. Their residues $2^v 3^(-n)$ modulo 25, in order, are
$ 12, quad 7, quad 2, quad 22, quad 17. $
All are 2 modulo 5. But $h_1=4$ and $h_2=6$ force $a_2=a_3=0$. Thus $A_2=A_3=16/3$. Only $(88,293)$ passes modulo 25. It fails modulo 125 because its residue is 22 and the required residue is 47. These are candidate points, and none is a hit.

#pagebreak()
#title[5   A second count along each line]
#sub[The valuation along a progression]
Let $L>=5$, $g=2^c 3^(-a)$ and $t=v_5(g-1)>=d$. We have $g!=1$ since $a>0$. The strip gives $abs(c-alpha a)<1$, so $c>0$ and
$ 0<abs(2^c-3^a)<2 dot 10^a<5^(2a). $
Thus $t<2a$. With $s=ceil(log_5 L)$ we have $t+s<=N$. Indeed $(L-1)a<N$ gives $t<N/2$, and $s<=N/2$ for $5<=L<=N$ since $5^floor(N/2)>=N$.

The residues along the slots are the initial residue times $g^i$ for $0<=i<L$. They agree modulo $5^t$, and are distinct modulo $5^(t+s)$, since $v_5(g^k-1)=t+v_5(k)$ for $1<=k<L<=5^s$. The initial residue is a 5-adic unit. Both depths are available for every hit. Page 4 therefore bounds the hits on this line by $phi^(s+1)<=phi^2 L^delta$. For $L<5$ use $L<=3 L^delta$, as $delta>1/4$.

#note[There are at most $phi^d$ classes. Each contributes at most $3L^delta$. With $5^delta=phi$, the total is at most
$ phi^d dot 3((25N)/5^d)^delta=3phi^2 N^delta<8 N^delta. $
This proves the elementary estimate. No bound on the number of runs was used. #done]

#sub[Optional computer-assisted improvement]
Set $T=h_j/5^j$. Appending a digit $a$ replaces $T$ by $(3T+a)/10$ when $3T+a$ is even. Let $B_l$ be the largest number of paths of length $l$ over all starting states integral at 2. The count depends only on the state modulo $2^l$, because each step loses one bit. Starting with count 1 at length zero, sum the child counts at length $l-1$ for each residue, dividing by 2 and inverting 5 modulo $2^(l-1)$.

The two calculations in `branches.py` give $B_18=3165$, and $B_i<=2 lambda^i$ for $0<=i<18$, with $lambda=3165^(1/18)$. Splitting into blocks gives $B_s<=2lambda^s$ for every $s$. Put $beta=log_5 lambda$. The class count is at most $2lambda^(d-1)$, and each line has at most $2lambda L^beta$ hits, including $L<5$ by direct comparison. Together they give $4lambda^2 N^beta < 10 N^beta$. This last improvement depends on the finite certificate.

#sub[Checking the finite certificate]
For a second calculation, let $T$ range from 0 to $2^18-1$. A word is permitted exactly when
$ 3^18 T+ sum_(i=1)^18 a_i 3^(18-i) 10^(i-1) equiv 0 mod 2^18. $
Indeed reducing modulo $2^j$ removes all terms past $j$, leaving an odd multiple of the prefix numerator. Conversely a legal last step gives the displayed congruence. Each word determines exactly one residue $T$ because 3 is odd. Group the two halves of nine digits by their sums modulo $2^18$, then combine their multiplicities. The counts agree with the recurrence for all 262,144 initial residues. The first maximizing residue is 180,239. The checks for shorter lengths raise both sides to the eighteenth power.

#pagebreak()
#title[6   A finite search with two checks]
For (1), take $1<=O<=1000$, $gcd(O,30)=1$ and $1<=n<=10^7$. The 266 choices of $O$ give 2,660,000,000 pairs. Both programs find precisely the following solutions in this box. Each word starts with $d_0$ and omits the terminal 2.
#align(center)[#table(columns:(1fr,1fr,1fr,2.2fr,2.3fr),align:center,stroke:none,
  fill:(x,y)=>if y==0 {teal} else if calc.odd(y){rgb("#edf6f4")},
  inset:6pt, ..([$O$],[$n$],[$v$],[Digits],[$x$]).map(c=>text(fill:white,weight:"bold",c)),
  [1],[1],[4],[5],[8/5],
  [163],[4],[6],[5005],[652/625],
  [451],[4],[5],[7005],[902/625],
  [179],[5],[10],[77005],[5728/3125])]
For instance the last row gives $r+r q+q^4+2q^5=5728/3125$, with $10^5 x=179 dot 2^10$. At $n=0$ add $(O,v)=(1,1)$, giving 2. The two further rows with $O=3,9$ in Log 8 begin with zero. Both factor through $q$, so Theorem A excludes them from this search.

#sub[How the large degrees are excluded]
Let $R_D$ be the allowed depth-$D$ residues from page 4. For a base exponent $b$ and offset $e=v-b$, a hit of degree at least $D$ requires
$ 2^b 3^(-n) in (O 2^e)^(-1) R_D quad ("mod " 5^D). $
A lookup table groups all $(O,e)$ by this residue. One lookup per degree tests many pairs at once. Any surviving triple must also pass the deeper test.

*First computation.* In `wide.py`, $b$ and $u$ are the bit lengths of $10^n$ and $O$. From $1<x<2$ we get $e in {-u,1-u}$. Starting at 1, multiply a scaled interval by 10 at each step, rounding the two 128-bit endpoints outwards. Both endpoints are checked to certify the same bit length. At $n>=22$, depth 16 has 272 residues and leaves 11 triples. Depth 22 has 3,132 residues and leaves none.

*Second computation.* In `crosscheck.py --wide`, use $b=floor((13301 n)/4004)$. Exact powers give $13301/4004<log_2 10<28738/8651$ with gap below $10^(-7)$. Hence $b<log_2(10^n)<b+2$. Put $w=floor(log_2 O)$ and allow $e=-w,1-w,2-w$. Build prefixes from $M_0=2$, $M_j=3 M_(j-1)+2 a_j 10^(j-1)$, keeping $2^(j+1) divides M_j$ and finally discarding multiples of 5. At $n>=21$, depth 10 has 24 residues and leaves 24,535 triples. Depth 21 has 2,089 residues and leaves none.

*Small degrees.* Below their respective cutoffs both programs compute $v$ as the bit length of $floor(10^n/O)$ and check the strip and $v>n$. One recovers digits modulo 3 from the constant end. The other uses $(O 2^v-2 dot 3^n)/2$ modulo 10 from the opposite end. Both check the final remainder. No floating-point equality is used.
#pagebreak()
#title[7   Replacing 5 by a larger prime]
Let $p>=5$ be prime, $b=2p$, $q=3/b$ and $r=2-2q$. Use $S=NN_0[q,r]$. For positive $O$ coprime to $6p$, count the degrees $N<=n<2N$ admitting
$ x=sum_(i<n) t_i q^i+2q^n=(O 2^v)/b^n, quad t_i in {0,1,r}, quad v>n. $
#note[*Extension.* Write $m$ for the order of 2 modulo $p$, $u=v_p(2^m-1)$ and $C=(4p^(u+1))/m$. Take $rho=phi$ for $p equiv 1 mod 4$ and $rho=2$ for $p equiv 3 mod 4$. Then the count is at most $4(C N)^eta$, where $eta=log_p rho<1$. Every element counted is an atom.]

#sub[The digits and the branching rule]
A trailing $r$ before the 2 would give $p divides O$. The argument of page 2 applies since $r>=7/5$, $r^3>2$, $1+2q<=8/5<r^2$, and $r equiv 2 mod 3$. In particular $3 ∤ O$ forces a nonzero first digit, and $1<x<2$. With $z=b/3$ and reversed scaled digits $a_j=p t_(n-j)$ the recurrence becomes
$ h_0=1, quad h_j=(3h_(j-1)+a_j p^(j-1))/2, quad a_j in {0,p,2p-3}. $
The first reversed digit is $p$, since parity rules out 0 and normalization rules out $2p-3$. At an odd parent the two children differ by $p^(j-1)(p-3)/2$. For $p equiv 1 mod 4$ this is odd and gives the Fibonacci bound. For $p equiv 3 mod 4$ use at most two children per node. For example, at $p=7$ the children of an odd state have the same parity, whereas at $p=13$ they have opposite parity. A first split at $j$ still produces a difference of valuation $j-1$ since $p ∤ (p-3)$. Thus there are at most $rho^d$ classes at depth $d$, and at most $rho^(s+1)$ extensions by $s$ places.

#sub[The step where the order matters]
The determinant on page 5 is divisible by the order $I_j$ of 2 modulo $p^j$. Lifting the exponent as on that page gives $I_j=m p^max(0,j-u)$. In particular $2^(I_N)>=p^N+1$, so $I_N>2N$. This gives the same first collinear depth $d<=N$. Its progressions satisfy $L<=(4N)/I_(d-1)<=(C N)/p^d$ when $d>1$. For $d=1$ use $L<=N$ and $C>=p$.

For $L>=5$ the strip now has slope $log_2 b$. We still have $abs(2^c-3^a)<2b^a<p^(2a)$ because $p>4$. Put $t=v_p(2^c 3^(-a)-1)$ and $s=ceil(log_p L)$. As on page 6, $t+s<=N$ and the slots have distinct residues at depth $t+s$ above a single depth-$t$ class. There are at most $rho^2 L^eta<=4 L^eta$ hits. This also holds for $L<5$. Summing over depth-$d$ classes gives $4rho^d ((C N)/p^d)^eta=4(C N)^eta$. #done

#small[For $p=5$ page 6 gives a smaller constant. The code in `geometry.py` tests the prefix rule for ten primes, including 1093 where $u>1$, and stress-tests the progression argument on artificial strips. The power estimate on this page uses only the terminal-2 equation. It requires no IDF reduction for larger primes.]
#pagebreak()
#title[8   Consequences and related work]
#sub[The one-generator question]
For Yi’s Section 14.4(1), fix $m>=1$ coprime to 10 and consider the positive degrees $n$ of
$ m 2^v=sum_(i=0)^n c_i 3^i 10^(n-i), quad c_i in {0,1,2}, quad c_n !=0, quad v>=0. $
For fixed $m$, the number of these degrees up to $X$ is $O_m(X^delta)$, with $delta$ from page 1. This is a quantitative specialization of the density-zero question in Theorem 8.15.

*Reduction.* If $j$ is the first nonzero position, then $3^j divides m$. Remove the initial zeros, replace $m$ by $m/3^j$, and shift the degree by $j$. There are finitely many shifts. Handle shifted degree zero separately. Now $x=m 2^v/10^n$ satisfies $1<=x<20/7$. If $v<=n$ then $5^n<=m$, giving only finitely many degrees. For $v>n$, parity forces $c_n=2$.

*Counting.* Split the values into $[1,2)$ and $[2,4)$, so that each strip has width 1. The reversed scaled digits are $0,5,10$. An odd parent permits only 5, and an even parent permits 0 and 10. Its children differ by $5^j$, so their parities are opposite. The Fibonacci proof goes through with the parity roles exchanged. A first split at $j$ has 5-adic valuation $j$. Depth $d$ now fixes exactly the first $d-1$ digits, giving at most $phi^d$ classes and at most $phi^(s+1)$ descendants after $s$ further places. Pages 5–6 give $8N^delta$ per strip. Summing over intervals $[2^i,2^(i+1))$ gives a geometric sum bounded by a constant times $X^delta$. The finite shifts preserve this estimate. #done

#sub[What to check next]
The estimate is uniform in the number of constant blocks of digits. It still allows one degree in every interval $[2^i,2^(i+1))$. To establish IDF one would still need to exclude infinitely many isolated hits for one fixed odd part. A useful check is to reproduce the choice of $d$ on page 5 and explain why no Diophantine approximation hypothesis on $log_2 10$ is required.

#sub[Sources and scope]
#small[#link(yi)[Hyunjun Yi, _Atomicity and the IDF Property for Rational Semirings_, v2], Theorems 4.4–4.5, Section 8, Sections 12–13 (pp. 34–35) and Section 14.4. Yi gives the critical expansions, the fixed-odd-part reduction, the digit equation, the examples 2 and $8/5$, and a one-generator density-zero theorem. Page 3 here spells out the reduction and accounts for the penultimate $r$ in the residue of a finite ending.]

#small[#link(forum)[AoPS CrowdMath 2026, _Open Problem 2 — Write Up_, posts 4–6], Stringming and lauring87. The example $1+2q$ motivates the factorization test. For related counting in an ordinary base see #link("https://doi.org/10.1112/jlms/jdn080")[J. C. Lagarias, _Ternary expansions of powers of 2_ (2009)]. The proposed additions here are the all-expansions test, the count using the first collinear level, and the finite search for two generators. Priority and independent mathematical review remain open.]
