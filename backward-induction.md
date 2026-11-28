# A game solved backwards

**Type:** learning note. **Prerequisites:** logical quantifiers, induction, elementary Python.

## Understand the rules

Start at a positive integer $n\le T$. Players alternate replacing the current number by either $2n$ or $n+3$. The player whose move first exceeds $T$ loses immediately.

A winning strategy has to work against every legal choice of the opponent. One favorable sequence of moves is not enough.

## The useful distinction

Call a position winning if the player to move can force a win, and losing otherwise. A move that exceeds $T$ loses immediately, so consider only safe successors.

- A position is winning if at least one safe successor is losing.
- It is losing if every safe successor is winning, including when there are no safe successors.

These statements use different quantifiers. Practise explaining the difference between "there exists a move" and "every move" before implementing them.

## Why backwards evaluation is valid

Every safe successor is larger than $n$. Therefore the status of $n$ depends only on numbers already classified when we work from $T$ down to one.

At $T$ there are no safe moves, so it is losing. Suppose the statuses of all larger positions have been correctly determined. If $n$ has a losing successor, the current player moves there and leaves the opponent a losing position. If no safe successor is losing, every safe move leaves the opponent a winning position; an unsafe move loses immediately. This proves the rule by descending induction.

## A complete finite algorithm

```python
def game(T):
    if T < 1:
        raise ValueError("T must be a positive integer")
    winning = [False] * (T + 1)
    move = [None] * (T + 1)
    for n in range(T, 0, -1):
        for successor in (n + 3, 2 * n):
            if successor <= T and not winning[successor]:
                winning[n] = True
                move[n] = successor
                break
    return winning, move
```

The stored move gives a strategy at each winning position, not merely a yes/no answer.

## A check near the boundary

For $n>T/2$, doubling is unsafe and only repeated additions of three can be safe. There are exactly

$$k=\left\lfloor\frac{T-n}{3}\right\rfloor$$

safe additions remaining. When $k$ is even, the player to move eventually faces the first unavoidable losing move; when $k$ is odd, the opponent does. Thus these positions are losing exactly when $k$ is even.

For $T=200$ this means that positions from 101 through 200 are losing exactly when their residue modulo six is 0, 1, or 2.

## Next experiment

Run the algorithm for $T=100$ and $T=200$, starting at one. The former is losing and the latter winning. This is a useful reminder that changing the threshold can change the result even when the move rules stay fixed.

Then replace the moves by $n+1$ and $n+3$. Prove that the losing positions have the same parity as $T$. A proof should handle the boundary as well as the parity change of every safe move.

This note records a standard backward-induction method applied to a study problem. See [sources](SOURCES.md).
