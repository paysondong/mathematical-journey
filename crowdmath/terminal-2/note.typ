#set document(title: "Odd-part gaps in the terminal-2 tree")
#let ink = rgb("#193549")
#let teal = rgb("#00695f")
#let pale = rgb("#eaf5f2")
#let small(body) = text(size:9.4pt,fill:ink,body)
#set page(paper:"a4",margin:(x:21mm,top:23mm,bottom:21mm),
  header: context [#small[*CROWDMATH 2026*   /   Open Problem 2 #h(1fr) Private working note   /   26 Dec 2026] #v(3pt) #line(length:100%,stroke:0.6pt+teal)],
  footer: context [#small[Terminal-2 expansions   /   Private working note #h(1fr) #counter(page).display("1 / 1",both:true)]])
#set text(size:11.6pt,fill:rgb("#182831"))
#set par(leading:0.57em,spacing:0.85em)
#let title(body) = block(above:0pt,below:13pt)[#text(size:22pt,fill:ink,weight:"bold",body)]
#let sub(body) = block(above:14pt,below:6pt)[#text(size:14.3pt,fill:teal,weight:"bold",body)]
#let note(body) = block(width:100%,fill:pale,inset:11pt,stroke:(left:2pt+teal),body)
#let tab(..args) = align(center,table(inset:(x:9pt,y:5pt),align:center,stroke:none,fill:(x,y)=>if y==0 {pale} else if calc.even(y) {rgb("#f3f6f7")},..args))
#let forum = "https://artofproblemsolving.com/polymath/mitprimes2026/f/c4514724h3952042_open_problem_2__write_up"
#let old = "https://github.com/paysondong/mathematical-journey/tree/main/crowdmath/terminal-2"
#title[Odd-part gaps in the terminal-2 tree]
Can two nodes have the same odd part? Instead of fixing an odd number and searching for it, compare two nodes and cancel the common odd number. This makes it possible to rule out a given degree difference everywhere in the tree.

#sub[The tree and its labels]
Take $q=3/10$, $r=7/5$. Start at $8/5$. Write a node uniquely as
$ x=2^u M/5^m, quad u>=1, quad gcd(M,30)=1, quad 1<x<2. $
Call $m$ its degree and $M$ its odd part. Its two children, for $a in {5,7}$, are
$ y=a/5+q^u x=(a 5^(n-1)+3^u M)/5^n=2^w M'/5^n, quad n=m+u. $
The numerator is even and is divisible by neither 3 nor 5. The inequalities follow from $1<=a/5<=7/5$ and $0<q^u x<3/5$. This proves the displayed invariants by induction. The degree jump $u$ need not equal one.

#tab(columns:5,[Node],[Degree],[Numerator],[$v_2$],[Odd part],
[Root],[1],[8],[3],[1],
[Child with $a=5$],[4],[652],[2],[163],
[Child with $a=7$],[4],[902],[1],[451],
[From $902/625$, $a=7$],[5],[5728],[5],[179])

#note[*Three conclusions about these labels* \
1. A parent and its child never have the same odd part (p. 2). \
2. For any two nodes of different degrees with equal odd parts, the degrees differ by more than $10^7$ (pp. 3–4, computer-assisted). \
3. Even after taking the union over all odd parts, the set of positive repeat gaps has density zero, uniformly over intervals (p. 5, no computation).]

*Scope.* The starting integer 2 is outside this tree. It and the root both have odd part 1. Including 2 would make conclusions 1 and 2 false for the enlarged tree. None of the results proves finiteness for any given odd part.

#small[*Starting points.* #link(forum)[Stringming, Open Problem 2, post 11] (compressed tree); #link("https://artofproblemsolving.com/community/c4514724h3940404")[H. Yi, _Atomicity and the IDF Property for Rational Semirings_] (digit problem); #link(old)[earlier terminal-2 note, Theorem B] (prefix recursion). This working draft makes no priority claim.]

#pagebreak()
#title[1   Why one edge cannot repeat a label]
#sub[A local valuation test]
For either child and any integer $j>=1$,
$ w>=j quad <==> quad 3^u M equiv -a 5^(n-1) mod 2^j. $
The sibling numerators differ by $2 dot 5^(n-1)$, which is 2 modulo 4. Both are even, so exactly one has valuation 1. This determines which child can make a degree jump larger than one at its next step.

#sub[Reduce to three cases]
Every node satisfies
$ 2^(m+u) M equiv 2 dot 3^m mod 5. $
It holds at the root. For a child, multiply its numerator by $2^n$ and use $2^n 3^u M equiv 2 dot 3^(m+u)$ modulo 5. This is the same assertion at the next node.

Assume $M'=M$. Then $M(2^w-3^u)=a 5^(n-1)$, so $M$ divides $a$. Thus $(a,M)$ is $(7,1)$, $(7,7)$ or $(5,1)$. Since $n>=4$ and $2^w M>5^n$, we have $w>=3$. Let $ell=0$ for $M=1$ and $ell=1$ for $M=7$. Using $3 equiv 2^3$ and $M equiv 2^ell$ modulo 5, the parent congruence gives
$ 3u equiv 1+2n-ell mod 4. $

*Case $(7,1)$.* Modulo 8 we have $7 dot 5^(n-1)+3^u equiv 0$. The two possible powers of 5 are 1 and 5, and those of 3 are 1 and 3. Hence $n$ is odd and $u$ even. The parent requires $u$ odd.

*Case $(7,7)$.* Divide by 7. Now $5^(n-1)+3^u equiv 0 mod 8$ forces $n$ even and $u$ odd. The parent requires $u$ even.

*Case $(5,1)$.* Here $2^w=5^n+3^u$. Modulo 8, $n,u$ are odd. The parent forces $u equiv 1 mod 4$, and reduction modulo 5 gives $w equiv 3u equiv 3 mod 4$. Also $2^u>5^m>=5$, so $u>=3$.

#note[Check $(n,u,w)$ modulo 12. Start with $6 dot 3 dot 3=54$ triples. Modulo 9 set $3^u=0$; 18 survive. Modulo 7 only $(1,9,11)$, $(5,9,7)$, $(7,9,11)$ and $(11,9,7)$ survive. None satisfies the equation modulo 13. All unit powers used have periods dividing 12. This completes the proof.]

#pagebreak()
#title[2   Cancel the common odd part]
#sub[Decompress an edge]
Begin with $x_0=2$. At step $j$ put $x_j=a_j/5+q x_(j-1)$, with $a_1=5$. A tree edge out of a node with valuation $u$ inserts $u-1$ zeros and then one digit 5 or 7. This gives exactly $a/5+q^u x$.

Writing $x_j=2h_j/5^j$ gives the integer recurrence of Theorem B:
$ h_0=1, quad h_j=(3h_(j-1)+a_j 5^(j-1))/2. $
An even $h$ forces digit 0, while an odd $h$ allows 5 and 7. Their outputs differ by $5^(j-1)$, so one is odd and one even. At a node $v_2(h)=u-1$, and each forced zero decreases this valuation by one. The first few values are $1,4,6,9$; the next is 326 or 451.

#sub[A finite residue set for nodes of every degree]
Use the normalized prefix
$ A_j=x_j/q^j=2^(j+1) h_j / 3^j = 2+sum_(i=1)^j (a_i/5)(10/3)^i. $
Let $R_d$ contain all such values modulo $5^d$ for $1<=j<=d$, interpreting powers of 3 in denominators by modular inversion. All values reduce to $16/3 equiv 2 mod 5$. A term indexed by $i>d$ is divisible by $5^d$, so every longer node is represented too. Stopping early matters: an earlier node need not extend by zeros indefinitely. Conversely a forced zero leaves $A_j$ unchanged, so enumerating only actual tree nodes through degree $d$ produces the same set.

#sub[The necessary test]
For two nodes of degrees $m<n$ with common odd part $M$, put $V=m+u$, $W=n+w$, $k=n-m$ and $c=W-V$. They need not be related by ancestry. Since $x=2^V M/10^m$ and $y=2^W M/10^n$, we obtain

#note[$ 1/2 < y/x = 2^c/10^k < 2, quad A_n/A_m = 2^c 3^(-k) in R_d/R_d quad ("mod " 5^d). $
Here $R_d/R_d$ denotes all pairwise ratios. With $alpha=log_2 10$, the first test leaves $c=floor(alpha k)$ or $floor(alpha k)+1$. The second test works for every $d>=1$, independently of $M$ and $m$.]

At the same degree, equal odd parts force equal values because $1/2<2^c<2$. The digits are recovered backwards: modulo 3 the numerator of $x_j$ over $5^j$ determines $a_j$ among 0, 5 and 7, then the recurrence determines $x_(j-1)$.

#pagebreak()
#title[3   A reproducible gap exclusion]
#note[*Claim.* No two nodes in this tree with a common odd part have degree difference $1<=k<=10^7$. There is no restriction on the smaller degree. This is a finite computation on differences, not an enumeration of nodes up to degree ten million.]

#sub[Two ways to run the test]
*Method A.* Generate $R_d$ by the digit recurrence. At the first depth, form a lookup table of all 29,593 distinct ratios. Maintain an outward-rounded interval
$ L dot 2^(b-127) <= 10^k <= H dot 2^(b-127), quad 2^127 <= L <= H < 2^128. $
Initially $L=H=2^127$, $b=0$. Multiply both bounds by 10, shift right by 3 or 4 to normalize the lower bound, round the upper bound up, and add the shift to $b$. Checking the displayed bounds certifies $b=floor(alpha k)$ at each step. Test $b,b+1$. At larger depths test whether the scaled residue set intersects the original set.

*Method B.* Generate $R_d$ directly from the child numerators. Integer exponentiation checks
$ 13301/4004 < alpha < 28738/8651. $
The interval width is $1/(4004 dot 8651)<10^(-7)$. Therefore $b_0=floor(13301 k / 4004)$ allows a safe superset $c in {b_0,b_0+1,b_0+2}$. Use the inverse ratio for the initial lookup and then test $3^k R_d inter 2^c R_d != emptyset$ modulo $5^d$.

#tab(columns:4,[Method],[Depth $d$],[Size of $R_d$],[Remaining $(k,c)$],
[A],[14],[194],[119 of 20,000,000],
[A],[18],[1,010],[4],
[A],[22],[5,220],[0],
[B],[15],[295],[81 of 30,000,000],
[B],[19],[1,519],[2],
[B],[23],[7,847],[0])

*Reproduction.* Run #raw("python3 gap_check.py") and #raw("python3 crosscheck.py") with Python 3.9 or later, assertions enabled. The two generators also agree as sets at each depth 1 through 23. Both rely on the same mathematical test, so this is an implementation cross-check, not an independent review of the proof.

#small[*Diagnostic.* Method B retains gaps 6,825,397 and 8,950,967 at depth 19. Neither survives depth 23. Passing a finite test is necessary, not sufficient, for an actual repeated label.]

#pagebreak()
#title[4   Sparsity beyond the computation]
Let $G$ be the set of all positive differences of degrees of nodes with equal odd parts, allowing any label and any pair of branches. Set $phi=(1+sqrt(5))/2$ and $delta=log_5 phi$. For any interval $I$ of $X$ consecutive positive integers, as $X$ grows,
#note[$ abs(G inter I) = O(X/(log X)^(1-2delta)). $
The implied constant is independent of the start of $I$. Since $phi^2<5$, the exponent $1-2delta$ is positive. The bound also applies to all gaps passing every residue test.]

*1. Count ratios.* For $s$ further digits, an even state has at most $F_(s+1)$ continuations, an odd one at most $F_(s+2)$, where $F_1=F_2=1$. Induct using the forced zero and the opposite parities of the two outputs from an odd state. Summing over all stopping times gives $abs(R_d)=O(phi^d)$. Thus at most $O(phi^(2d))$ ratios occur.

*2. Fix one ratio.* The order of 2 modulo $5^d$ is $T=4 dot 5^(d-1)$: it is 4 modulo 5, and the binomial expansion gives $v_5(16^b-1)=1+v_5(b)$ for $b>=1$ (raising to the fifth power adds one; powers prime to 5 preserve the valuation). Since there are $T$ units, $3^T equiv 1$. For a fixed $k$ modulo $T$, a ratio fixes $c$ modulo $T$. Hence $abs(c-alpha k)<1$ requires $alpha k/T$ modulo 1 to lie in an arc of length $2/T$.

*3. Bound the arc visits.* Take $J=floor((log_10 X)/2)$ and choose $d$ so $T<=J<5T$, for $X$ sufficiently large. Among $0,alpha,...,J alpha$ modulo 1, two lie in the same one of $J$ equal bins. Thus $epsilon=abs(a alpha-b)<=1/J$ for integers $1<=a<=J$ and $b$. The integers $10^a$ and $2^b$ differ by at least 1 and are both at most $2 dot 10^J$. Applying the mean value theorem to the base-2 logarithm gives $epsilon>=1/(2 dot 10^J)$.

Split $I$ by $k$ modulo $a T$. Each class advances by $plus.minus epsilon$ on the circle. In a block of $L=floor(1/epsilon)$ terms, the points are separated by at least $epsilon$, including the wraparound gap. At most $1+2/(T epsilon)$ lie in the arc, a fraction at most $6/T$ since $epsilon<=1/T$ and $L>=1/(2epsilon)$. Allow one incomplete block per class. The count per ratio is at most
$ 6X/T+a T L <= 6X/T+2J^2 sqrt(X)=O(X/T). $

*4. Sum.* Since $5^d$ is comparable to $log X$, multiplication by $O(phi^(2d))$ gives the claim. Even an infinite sequence such as the powers of two has very few distinct differences up to $X$ (at most $O((log X)^2)$). Sparsity alone does not settle the IDF problem.
