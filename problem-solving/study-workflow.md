# A workflow for mathematical exploration

[Collection index](README.md)

## Understanding and Solving Six Mathematical Exploration Problems
English study guide with worked solutions and proof development
Prepared for Payson | 28 November 2026

This guide explains how to read, investigate, and write rigorous answers to the six problems in the supplied four-page problem sheet. The aim is to make the reasoning reproducible: you should be able to reconstruct a proof, check a computation, and explain why a tempting shortcut fails.

Your calculus background is useful for geometric comparison, but most of these problems depend on discrete mathematics. The main new skills are backward induction, changing coordinates on a set, modular arithmetic, exhaustive enumeration, directed graphs, and covering arguments.

### A stronger workflow for a complete answer
1. Interpret the question. State the objects, allowed operations, quantifiers, and what counts as success. Resolve ambiguities before calculating.
2. Prepare the prerequisites. Learn only the tools needed for the next step, then pass a short mastery check.
3. Explore small cases. Keep examples and counterexamples. Record computational limits.
4. State a precise claim. Separate a proved statement from a conjecture and from a numerical observation.
5. Choose a proof strategy. Explain why that strategy fits the structure of the problem.
6. Write the proof. Justify the crucial implication and handle zero, equality, and boundary cases.
7. Verify independently. Substitute examples, check a second derivation, or run a separate certificate checker.
8. Reflect and extend. Explain what has been settled and identify a specific next question.

A final write-up need not reproduce every exploratory calculation. It should preserve the discoveries that explain the proof and honestly identify any remaining gaps.

### How to study this guide
Read the interpretation and prerequisites first. Attempt the mastery check before reading the solution. After reading, close the guide and reproduce the main argument on a blank page. Finally, change one parameter and test whether your proof still applies.

Source: the user-supplied four-page mathematics problem sheet, printed page numbers 2 through 5. Problem numbers below follow that sheet. The source contains open-ended requests, so an answer may legitimately offer several justified criteria or variations.

## Reading map and status of the results
### Suggested learning order
Start with Problem 1, then Problem 4b, Problem 6, Problem 2, Problem 3, and finally Problem 5 and the general part of Problem 4a. This order introduces proof techniques gradually. The chapters remain in the original numerical order for easy reference.

| Problem | Main tools | What this guide establishes |
| --- | --- | --- |
| 1 Game | Backward induction and residues | Complete decision procedure for every threshold and the full losing set for 200 |
| 2 Operations | Bijections and algebraic laws | A conceptual model after an explicit zero completion and a precise analysis of both operations |
| 3 Circle likeness | Scale invariant geometry | Three quantitative comparisons with different justified rankings |
| 4 Sequences | Parity and induction | Exact small cases and a general algorithm for part a and a full termination proof for part b |
| 5 Windows | Pigeonhole principle and graph paths | Sharp thresholds 88 and 250 and exact counting formulas plus evaluated binary counts |
| 6 Orchard | Area and lattice covering | Proof for 11 dots and an explicit unavoidable arrangement of 15 dots |

### What is not being claimed
Problem 4a: the table through n = 9 does not prove a closed formula for all n. This guide gives a terminating exact procedure for any specified n, proven bounds, a parity obstruction, and a clearly labelled conjecture.

Problem 5b and the counting part of 5c: exact finite expressions and an exhaustive recurrence are given, but their large ternary integer values have not been evaluated here. The thresholds and the binary table are verified. The counting chapters are therefore a rigorous reduction, not a completed numerical enumeration of those two ternary cases.

Problem 6d: fifteen dots are sufficient. The elementary arguments here only place the minimum between 12 and 15; they do not establish optimality of fifteen.

### A useful self assessment
You have mastered a solution when you can explain why each hypothesis is needed, reproduce its central argument without copying, give an example where a naive shortcut fails, and say exactly what the proof does not establish.

Keep a notebook with four labels: example, computation, conjecture, proof. Promote a conjecture to a theorem only when its argument covers every case in the claim.

## Writing and learning checklist
### Before writing the final answer
State which version of any ambiguous condition you use. In this sheet, the game threshold and the missing negative-zero cases require explicit attention.

Identify the logical burden. A strategy must work against every reply. A possible-value classification needs both exclusion and examples. A sharp bound needs a matching construction. A counting formula needs a bijection or a recurrence proof. An optimisation claim needs a lower bound as well as an upper bound.

Use knowledge in context. Explain backward induction when the game moves upward; use parity when absolute differences become linear modulo 2; use area when translations form a periodic unit square. A list of theorem names without their role does not explain the solution.

### During the proof
Define notation before using it. Make each substantial inference explicit. Handle zero and equality. Keep finite computations separate from statements quantified over all positive integers. Explain why a coordinate change is invertible and why a count neither omits nor duplicates objects.

If a method fails, say what it fails to prove. For example, pigeonhole gives the tree-row upper bound but not attainability; boundedness alone does not force the four-difference process to reach zero; total disk area above one does not prove a cover.

### After the proof
Check one small example and one boundary example. Compare a finite computation with a structural derivation when possible. State a precise remaining question rather than suggesting that more numerical data will automatically settle it.

### A practical learning routine
Session 1: read the interpretation and prerequisites, then make a small example without the solution.

Session 2: attempt the main proof and write down the exact step where you get stuck. Read only the relevant part of the worked solution.

Session 3: reconstruct the proof independently, then change one hypothesis and explain whether the argument survives.

Session 4: write a concise English solution from your own reconstructed proof. Use the longer guide to check completeness, not as a paragraph-by-paragraph script.

The strongest result is a solution you can explain, verify, and adapt. The guide supplies the structure and detailed arguments; mastery comes from rebuilding them yourself.
