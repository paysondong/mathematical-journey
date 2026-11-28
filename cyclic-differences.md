# Why four cyclic differences reach zero

**Type:** learning note and exposition. **Prerequisites:** parity, induction, binomial expansion.

## Understand the question

For a row of four nonnegative integers, define

$$D(a,b,c,d)=(|a-b|,|b-c|,|c-d|,|d-a|).$$

The last difference wraps around to the first entry. The row stays length four. The claim is that repeated applications eventually give $(0,0,0,0)$, for every initial row.

This is different from a triangular difference array, in which the row becomes shorter after each step.

## Tools to master

1. Check that $|u-v|\equiv u+v\pmod 2$ for integers $u,v$.
2. Expand $(I+S)^4$ for commuting operators and reduce its coefficients modulo two.
3. Explain why a bounded nonnegative integer divisible by arbitrarily large powers of two must be zero.

## Strategy

Track two things: a fixed upper bound on all entries and a growing power of two dividing them. Neither statement alone proves termination; together they do.

## Proof

Let $M$ be the largest entry of the starting row. If two numbers belong to $[0,M]$, their absolute difference also belongs to $[0,M]$. Thus every later entry stays in this interval.

Work temporarily modulo two. Let $S$ rotate a row one place to the left. Then $S^4=I$, and the difference operation acts as $I+S$ because subtraction and addition agree modulo two. Consequently,

$$(I+S)^4=I+4S+6S^2+4S^3+S^4\equiv I+S^4=0\pmod 2.$$

Every coordinate of $D^4(x)$ is therefore even, for any integer row $x$.

For a nonnegative integer $c$, absolute differences also give $D(cx)=cD(x)$. Write $D^4(x)=2x_1$ with $x_1$ a nonnegative integer row. Four further iterations give

$$D^8(x)=2D^4(x_1),$$

so every entry is divisible by four. Inductively, every coordinate of $D^{4k}(x)$ is divisible by $2^k$.

Choose $k$ with $2^k>M$. A number in $[0,M]$ divisible by $2^k$ can only be zero. Therefore $D^{4k}(x)=(0,0,0,0)$.

For $M\ge1$, one explicit bound is $4(\lfloor\log_2 M\rfloor+1)$ steps. For $M=0$, the starting row is already zero.

## Check a tempting shortcut

The maximum need not decrease at each step:

$$(0,2,2,4)\longmapsto(2,0,2,4).$$

Both maxima are four. A proof based on a strictly decreasing maximum would fail.

## What changes with the length

For cyclic length $L=2^r$, the same argument works because $(I+S)^L\equiv I+S^L=0\pmod2$. Each block of $L$ steps increases the guaranteed power of two dividing every entry.

For length three, termination can fail:

$$(1,2,2)\longmapsto(1,0,1)\longmapsto(1,1,0)\longmapsto(0,1,1)\longmapsto(1,0,1).$$

The last three rows form a nonzero cycle. Rational starting rows of length four still terminate after clearing a common denominator; the argument does not automatically extend to arbitrary real inputs.

## Mastery check

Explain, without listing a trajectory, why a cyclic row of eight nonnegative integers with maximum at most 1000 reaches zero in at most 80 steps. Then reconstruct the proof without using this page.

This is exposition of the cyclic absolute-difference process, not a claim of a new theorem. See [sources](SOURCES.md).
