#set document(title: "Audit of odd-part gaps")
#let ink = rgb("#193549")
#let teal = rgb("#00695f")
#let pale = rgb("#eaf5f2")
#let small(body) = text(size:9.4pt,fill:ink,body)
#set page(paper:"a4",margin:(x:21mm,top:23mm,bottom:21mm),
  header: context [#small[*CROWDMATH 2026*   /   Open Problem 2 #h(1fr) Mathematical review   /   private] #v(3pt) #line(length:100%,stroke:0.6pt+teal)],
  footer: context [#small[Terminal-2 expansions   /   Private working note #h(1fr) #counter(page).display("1 / 1",both:true)]])
#set text(size:12pt,fill:rgb("#182831"))
#set par(leading:0.57em,spacing:0.85em)
#let title(body) = block(above:0pt,below:13pt)[#text(size:22pt,fill:ink,weight:"bold",body)]
#let sub(body) = block(above:14pt,below:6pt)[#text(size:14.3pt,fill:teal,weight:"bold",body)]
#let note(body) = block(width:100%,fill:pale,inset:11pt,stroke:(left:2pt+teal),body)
#let tab(..args) = align(center,table(inset:(x:9pt,y:5pt),align:center,stroke:none,fill:(x,y)=>if y==0 {pale} else if calc.even(y) {rgb("#f3f6f7")},..args))
#let forum = "https://artofproblemsolving.com/polymath/mitprimes2026/f/c4514724h3952042_open_problem_2__write_up"
#let old = "https://github.com/paysondong/mathematical-journey/tree/main/crowdmath/terminal-2"

#let yi = "https://artofproblemsolving.com/community/c4514724h3940404"
#let bw = "https://webspace.science.uu.nl/~beuke106/diophantine/LinearForms.pdf#page=2"
#title[Odd-part gaps: proof and priority review]
*Manuscript reviewed:* _Odd-part gaps in the terminal-2 tree_, 26 December 2026. This is a second derivation and computational audit by the same assistant, not external peer review or a certification of priority.

#note[*Verdict.* No fatal error found in the three statements as scoped. The best candidate contribution is a uniform bound on the union of gap sets. The geometric proof on page 3 recovers the estimate without using rotations. Page 4 gives a stronger corollary using an established theorem.]

#sub[What is being counted?]
For the tree rooted at $8/5$, label each node $x=2^u M/5^m$ by its positive odd part $M$ and its degree $m$. Let $D_M$ be the set of its degrees and write
$ G= union_(M " odd") { n-m : n,m in D_M, n>m }. $
The labels at the two ends must agree. Different gaps can come from different labels. The count is of distinct positive differences, not pairs of nodes or numbers of edges. The integer 2 is not a node.

#sub[What the search established]
#link(forum)[*Stringming, Open Problem 2, post 11.*] The root, two child rules, sibling valuation observation and fixed-label finiteness question already appear there. The post does not give a bound on $G$. The parent-child exclusion is a consequence worth recording, not a new tree construction.

#link(yi)[*H. Yi, Atomicity and the IDF Property for Rational Semirings, v2.*] Lemma 8.12 and Theorem 8.15 use congruence and rotation counting for a fixed coset in a one-generator problem. Proposition 13.1 and Section 14.4(4) address the relevant two-generator reduction and question. Credit the method and motivating problem. The fixed-coset statement is not the union-of-differences assertion.

#link(old)[*Earlier terminal-2 note, Theorem B.*] This already has the parity recurrence, Fibonacci branching, a determinant argument and a degree count for one label. The potentially new step is to divide two prefix values before counting. This eliminates the unknown label and controls the union without summing infinitely many estimates.

#small[*Logical check.* Even a family of two-point sets $D_j={1,j+1}$ can realize every positive gap. An upper bound for each label separately is not a bound on the union. Conversely, a bound on gaps does not by itself imply that each label occurs finitely often.]

#pagebreak()
#title[1   Audit of the third statement]
Put $alpha=log_2 10$, $phi=(1+sqrt(5))/2$, $delta=log_5 phi$ and $beta=1-2delta>0$. With $I$ any interval of $X$ consecutive positive integers, the claim is
$ sup_I abs(G inter I) = O(X/(log X)^beta). $
The supremum is over positions at fixed length. All constants below are independent of the interval position.

#sub[The shared reduction]
Define $A_j=x_j/q^j$, where $q=3/10$. Expanding each compressed edge into its forced zeros and a final 5 or 7 gives
$ A_j=2+sum_(i=1)^j (a_i/5)(10/3)^i, quad a_1=5. $
For $d>=1$, retain all legal prefixes of lengths 1 through $d$ modulo $5^d$, obtaining $R_d$. All entries are 2 modulo 5. Later terms have valuation at least $d$ and vanish. Shorter stops must be included; requiring extensions would introduce a false restriction.

With $h_j=3^j A_j/2^(j+1)$, the recursion is $2h_j=3h_(j-1)+a_j 5^(j-1)$, $h_0=1$. An even state forces zero and an odd state gives at most one child of each parity. Thus the counts for $s$ additional steps are bounded by $F_(s+1)$ and $F_(s+2)$ respectively, by induction. Summing the geometric bound over all stops yields $abs(R_d)=O(phi^d)$.

If $k=n-m>0$ joins equal labels with valuations $u,w$, write $c=k+w-u$. The node ratio is $2^c/10^k$ and both nodes lie in $(1,2)$. Consequently
$ abs(c-alpha k)<1, quad 2^c 3^(-k) in R_d/R_d quad ("mod " 5^d). $
There are at most $O(phi^(2d))$ ratios. It suffices to count pairs, even if a gap is overcounted. This direction requires neither ancestry nor realization of every residue.

#sub[Original rotation proof: the delicate step]
For $T=4 dot 5^(d-1)$, a fixed ratio and $k$ modulo $T$ fix $c$ modulo $T$. With $J=floor((log_10 X)/2)$ and $T<=J<5T$, pigeonholing gives $1<=a<=J$ and $epsilon=abs(a alpha-b)<=1/J$. Distinct integers $10^a,2^b<=2 dot 10^J$ give $epsilon>=1/(2 dot 10^J)$ by the mean value theorem.

Modulo $a T$ each class has one fixed target arc of length $2/T$. The step is $plus.minus epsilon$ modulo 1. For $L=floor(1/epsilon)$ the wraparound spacing is $1-(L-1)epsilon>=epsilon$. At most $1+2/(T epsilon)$ points per block hit, hence at most $6X/T+a T L$ overall per ratio. The remainder is $O(J^2 sqrt(X))=o(X/T)$ uniformly. No distribution assumption at a growing modulus is needed.

#pagebreak()
#title[2   A second proof using area]
This argument reuses the necessary residue test, but replaces the entire rotation and incomplete-block argument. It also isolates the one estimate that can be improved with a theorem on logarithms.

#sub[One residue class at a time]
For one fixed ratio $rho$, let $P$ consist of all integer pairs $(k,c)$ in the strip on page 2 with $k in I$ and $2^c 3^(-k) equiv rho mod 5^d$. The order of 2 is $T=4 dot 5^(d-1)$: its order modulo 5 is 4, and $v_5(16^j-1)=1+v_5(j)$ follows by binomial expansion, first for fifth powers and then for exponents prime to 5.

For any two differences $(a,b),(a',b')$ of points in $P$ we have $2^b equiv 3^a$ and $2^(b') equiv 3^(a')$ modulo $5^d$. Raise these to the powers $a'$ and $a$ and divide. Then
$ T divides (b a'-b' a). $
All bases are units. In particular every nondegenerate triangle with vertices in $P$ has area at least $T/2$. The shear $(k,c) mapsto (k,c-alpha k)$ preserves area and puts $P$ in a rectangle of area at most $2X$.

*Noncollinear case.* Triangulate the convex hull using all $N$ points, including those on edges. There are at least $N-2$ triangles: triangulate the extreme vertices first, then insert remaining points, splitting one or two triangles at each insertion. Thus $(N-2)T/2<=2X$, or $N<=2+4X/T$.

*Collinear case.* A vertical line has at most two points. Otherwise let $(a,b)$ be the primitive integer direction, $a>0$. The extreme points are separated by at least $N-1$ primitive steps. This gives
$ (N-1)a <= X, quad (N-1) abs(b-alpha a) < 2. $
If $a>=T$, the first bound suffices. If $a<T$ and $N>=2$, then $abs(b-alpha a)<2$. The unequal integers $2^b$ and $10^a$ are at most $4 dot 10^a$, since $b>0$. Hence $abs(b-alpha a)>=1/(4 dot 10^a)$ and $N<=1+8 dot 10^T$.

#note[*Finish.* Choose the largest $T=4 dot 5^(d-1)<= (log_10 X)/2$ for sufficiently large $X$. Then $T$ is comparable to $log X$ and $10^T<=sqrt(X)$. Every class contributes $O(X/T)$ points. There are $O(T^(2delta))$ classes, giving $O(X/(log X)^beta)$, as claimed.]

#pagebreak()
#title[3   A stronger consequence and limits]
#sub[A power saving with an external theorem]
A standard fixed-base consequence of the #link(bw)[Baker–Wüstholz lower bound, Theorem 5.2.3 in the linked notes], supplies constants $C>0$ and $K>=1$ such that
$ abs(b-alpha a)>= C a^(-K) quad (a>=1, abs(b-alpha a)<2). $
Indeed the nonzero linear form is $b ln 2-a ln 10$. It cannot vanish because $10^a$ contains a factor 5. Both bases are fixed positive rational integers, and $abs(b)<= (alpha+2)a$, so the coefficient height is $O(a)$. Divide the lower bound by $ln 2$ and absorb bounded small cases into $C$.

In the collinear case on page 3, $a<T$ now gives $N<=1+2T^K/C$. Choose the largest available $T<=X^(1/(K+1))$, so $T^K<=X/T$. All other cases are unchanged. Summation proves
#note[$ sup_I abs(G inter I) = O(X^(1-eta)), quad eta=(1-2delta)/(K+1)>0. $
This is an unconditional corollary with an external input. No useful numerical size for $eta$ is asserted. It is not needed for the original estimate or the finite exclusion.]

#sub[Why this still falls short of IDF]
A single infinite label set could have the sparsity profile of $D={2^i:i>=0}$. Its gaps are $2^i(2^j-1)$ for $i>=0,j>=1$. In an interval of length $X$, for each $2^i<=X$ the consecutive values in $j$ grow by more than a factor of two, so at most $O(log(2X))$ can occur. For $2^i>X$ every value is divisible by the smallest power of two greater than $X$, so there is at most one such distinct value in the interval. Even the uniform power bound does not rule out this abstract possibility.

#sub[Related methods and search limits]
#link("https://arxiv.org/abs/math/0512006")[J. C. Lagarias, _Ternary expansions of powers of 2_] studies restricted digits along orbits. #link("https://arxiv.org/abs/1308.3133")[Abram and Lagarias, _Intersections of multiplicative translates of 3-adic Cantor sets_] study intersections and dimensions. Both are related in method, not identifications of this tree or its gap set.

#small[Targeted search: CrowdMath and the named thread; Yi v2; the earlier project note; public web and arXiv searches on rational semirings, IDF, odd parts, gaps and restricted digits. No identical theorem was located in these materials. This is not exhaustive coverage of forum posts, unpublished work, MathSciNet or zbMATH. Do not assert priority.]

#pagebreak()
#title[4   Checks on the first two claims]
#sub[Adjacent labels]
If a parent and child share label $M$, then $M(2^w-3^u)=a 5^(n-1)$ with $a=5$ or 7, $n=m+u>=4$. Since $M$ is prime to 5, the cases $(a,M)$ are $(5,1),(7,1),(7,7)$ and $w>=3$. The parent gives $2^n M equiv 2 dot 3^(n-u) mod 5$. This requires odd $u$ for $M=1$ and even $u$ for $M=7$. The two cases with $a=7$ require the opposite parity modulo 8.

As a separate finite check, impose the parent congruence and the child equation modulo $8 dot 9 dot 7 dot 13$ in all three cases. Period 12 works for unit powers, with $u=1,2$ checked separately and $3^u=0$ modulo 9 thereafter. Only $(a,M)=(5,1)$ survives, with representative triples $(n,u,w)$:
$ (13,1,3), quad (13,9,5), quad (15,1,7). $
Here $u=1$ is literal, not a class modulo 12. It violates $2^u M>5^m>=5$. The middle triple fails the child equation modulo 5. This recovers the exclusion without assuming the original case split modulo 8 in the computation.

#sub[Uniform finite exclusion]
#tab(columns:4,[Run],[Initial pairs],[Depths],[Successive survivors],
[A],[20,000,000],[14, 18, 22],[119, 4, 0],
[B],[30,000,000],[15, 19, 23],[81, 2, 0])
Both original programs were rerun. A certifies the binary exponent by outward rounding. B brackets $alpha$ by rational bounds less than $10^(-7)$ apart and tests an extra exponent. Neither requires a floating-point decision or a bound on the smaller degree.

*Additional checks.* The two residue generators agreed at depths 1 through 23. A third enumerated every reversed word starting in 5 through length 11, checking only the final divisibility. An invalid intermediate prefix cannot recover: later terms in $3^j A_j$ are divisible by at least the next required power of 2. The sets agreed. Adding the forbidden integer 2 correctly restores the pair $(k,c)=(1,3)$ via the root. Determinant divisibility was sampled at five depths.

#note[*Reproduce locally.* Run #raw("python3 -B gap_check.py"), #raw("python3 -B crosscheck.py") and #raw("python3 -B audit.py") in the note directory with assertions on. The computations do not test the infinite conclusion; pages 2 and 3 prove it.]
