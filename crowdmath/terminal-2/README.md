# Odd-part gaps in the terminal-2 tree

This folder records a reproducible working note for CrowdMath 2026 Open Problem 2.

The note studies the binary tree rooted at `8/5` for `q = 3/10` and `r = 7/5`.
It proves that a parent and child cannot have the same odd part, gives a finite exact
certificate excluding repeat gaps up to `10^7`, and proves a uniform density-zero
bound for the union of all possible repeat gaps. The original IDF question remains
open.

## Files

- `Odd-Part-Gaps.pdf`: the five-page mathematical working note.
- `Gap-Audit.pdf`: proof audit, originality review, and a second geometric proof.
- `gap_check.py`: exact residue search with outward-rounded integer bounds.
- `crosscheck.py`: independent compressed-tree search using rational bounds for
  `log_2(10)`.
- `audit.py`: direct word enumeration and regression checks for both programs.
- `note.typ`, `audit.typ`: Typst sources for the two PDFs.

Run the checks with Python 3.9 or later:

```text
python3 -B gap_check.py
python3 -B crosscheck.py
python3 -B audit.py
```

The computations use exact integers and modular arithmetic. They do not use
floating-point equality and do not claim to settle the infinite IDF problem.

The tree construction is due to Stringming's Open Problem 2 post. The earlier
parity recurrence is developed in the terminal-2 note in this repository.
