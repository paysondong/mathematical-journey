# The two-player game

[Collection index](README.md) · [Study workflow](study-workflow.md)

**Status:** Complete finite decision procedure, including the losing positions for threshold 200.

## The two player game
### Understanding the question
A current positive integer n can be replaced by 2n or n + 3. The player whose own move first produces a number exceeding the threshold loses immediately. A winning strategy must succeed against every possible sequence of opposing choices, not only against a cooperative opponent.

The sheet says that exceeding 200 loses, but later refers to a target of 100. Treat 200 as the main threshold, and introduce a parameter T to handle either interpretation. Assume 1 ≤ n₀ ≤ T. A starting number already above T needs a separate convention because no player has yet produced it.

### Knowledge and how to master it
Backward induction: solve positions near the endpoint before earlier ones. Practice with thresholds 10 and 20 and draw an arrow for each safe move.

Winning and losing positions: a winning position has at least one safe move to a losing position. A losing position has no such move. Practice explaining these statements with the words “there exists” and “for every.”

Modular arithmetic: a remainder class can describe a repeating pattern compactly. Practice listing all integers congruent to 0, 1, or 2 modulo 6 in a short interval.

Mastery check: explain why a move that exceeds T cannot be used as a winning move, and why reaching T is not itself an immediate win under these rules.

### Strategy before calculation
Both allowed operations strictly increase a positive integer. Thus every safe move points to a position that can be analysed earlier in a descending calculation. There are no cycles and no infinite safe games.

Let W(T,n) mean that the player about to move at n can force a win. Then
$$
W(T,n)=[n+3\le T\ \text{and}\ \neg W(T,n+3)]\ \text{or}\ [2n\le T\ \text{and}\ \neg W(T,2n)].
$$
An unsafe successor is excluded rather than assigned an artificial winning status.

### Why the recursion is a proof
Suppose the status of every larger safe position is already known. If a move reaches a losing position, take it: the opponent cannot force a win from there. If neither move does so, every safe move gives the opponent a winning position; an unsafe move loses immediately. Hence the recursion determines the correct status at n. Descending induction proves it for every n from T to 1.

## Detailed answer for threshold 200
### The losing positions
The complete losing set is the union of the three rows below. A player starting outside this set wins by moving into it. A player starting inside it loses against correct play.

| Range | Losing positions |
| --- | --- |
| 1 through 49 | 2, 3, 8, 12, 14, 20, 26, 30, 32, 36, 38, 42, 44, 48 |
| 50 through 100 | 50, 56, 62, 68, 74, 80, 86, 92, 98 |
| 101 through 200 | All n congruent to 0, 1, or 2 modulo 6 |

There are 74 losing positions. The first player wins exactly when n₀ is outside this set; otherwise the second player wins.

For instance, 1 → 2, 4 → 8, and 5 → 8 are winning first moves. Starting from 2, both safe choices, 4 and 5, allow the opponent to move to 8. A strategy must be reapplied after every opposing move, rather than specifying just one opening move.

### Deriving the upper part without a computer
For n > T/2, doubling loses immediately. Only repeated additions of 3 can be safe. The number of safe additions remaining is
$$
k=\left\lfloor\frac{T-n}{3}\right\rfloor.
$$
The player to move loses when k is even and wins when k is odd. At k = 0 both choices lose. Each safe addition changes k to k − 1, so the statuses alternate. For T = 200 this gives the residue description in the third row.

For 51 ≤ n ≤ 100, doubling reaches the already analysed upper range. Checking the six residues of n modulo 6 gives losing residue 2 and winning residues 0, 1, 3, 4, 5. In residue 2, doubling reaches a winning residue 4, while adding 3 reaches winning residue 5. In residue 5, adding 3 reaches losing residue 2. In residues 0, 1, 3, 4, doubling reaches a losing upper residue. Boundary values 98, 99, 100 use the same upper-range checks. Finally 50 is losing because both 53 and 100 are winning.

For n below 50, use the same descending recursion; it gives the first row. This is a finite exact check, not an inference from a visual pattern. [the computational appendix](computational-checks.md) supplies a short reproducible implementation and verifies both defining properties of the displayed set.

### How to use the winning set
If n + 3 is safe and losing, add 3. Otherwise, if 2n is safe and losing, double. The recursion guarantees that at least one of these choices exists whenever you are in a winning position. If the opponent exceeds 200 instead of making a safe reply, they have already lost.

## Changing the rules and checking the answer
### Dependence on the threshold
The recursion works for every positive integer T. The losing set must be recomputed when T changes; it is not generally obtained by truncating the old set. In particular, n₀ = 1 is winning at T = 200 but losing at T = 100. [the computational appendix](computational-checks.md) can verify both statements.

A useful universal formula survives: for n > T/2, the position is losing exactly when floor((T − n)/3) is even. Below that region, doubling links the status of one range to the next.

### An interesting variation for part b
Replace the two operations by n → n + 1 and n → n + 3, keeping threshold 200 and the same losing rule. Now all even positions are losing and all odd positions are winning.

Proof. At 200 every move loses. From any odd n ≤ 199, adding 1 safely reaches an even number. From an even n, every safe move reaches an odd number. Descending induction therefore gives the claimed classification.

This variation isolates the role of parity. Both permitted increments are odd, so every safe move changes parity. In the original game, doubling always produces an even number and destroys that simple alternating structure.

For a general threshold T in this variation, the losing positions are exactly the integers with the same parity as T. The other player can always add 1 to reach that parity safely.

### Common errors
Calling 200 an immediate winning endpoint changes the problem. The game ends only when someone produces a number greater than 200.

Showing a winning first move for one n₀ does not answer the question for every starting value. State a complete classification or a proved decision procedure.

A table alone is evidence of computation. Explain the recursion and prove its correctness before using the table as the result of that algorithm.

### Mastery task
Analyse the original operations for T = 20 by hand. Then change the addition from 3 to a positive integer c. Write the corresponding recursion and show that, for n > T/2, the losing condition becomes floor((T − n)/c) even.

A strong final response to this problem includes the threshold convention, the recursion, its induction proof, the losing set, an executable strategy, and a justified variation.
