# Payson's Mathematical Journey

A growing notebook of proofs, examples, and exact computations.

I am interested in how an experiment becomes a mathematical argument: which patterns survive a change of parameters, which hypotheses do the work, and what remains unproved. This repository brings together learning notes and a reproducible record of work connected with CrowdMath 2026.

## Start here

| Read | Question | Status |
| --- | --- | --- |
| [Six-problem study collection](problem-solving/README.md) | How do we turn an exploratory problem into a rigorous answer? | Six detailed notes, a study workflow, computational checks, and a 31-page Word guide |
| [Four cyclic differences](cyclic-differences.md) | Why do four nonnegative integers eventually become four zeros? | Expository proof, with a generalization to powers of two |
| [A game solved backwards](backward-induction.md) | How can a strategy work against every opponent's move? | Complete finite decision procedure |
| [Splitting 1 in rational semirings](crowdmath/unit-fractions/README.md) | Can a finite test decide whether 1 splits? | Research Log 9, proof and exact checks |
| [Exact checks for a rational-semiring equation](crowdmath/exact-checks/README.md) | What does a finite search actually establish about an atom problem? | Reproduced finite computation; the general IDF question is not settled here |
| [Learning and research roadmap](ROADMAP.md) | What is the next useful piece of work? | Specific milestones and completion criteria |
| [Sources and scope](SOURCES.md) | Where do the problems and prior results come from? | Attribution and limits of the present notes |

## [CrowdMath 2026](crowdmath/README.md)

Run these commands from the repository root.

Python 3.10 or later is sufficient. No third-party packages are needed.

```bash
python3 crowdmath/unit-fractions/verify_unit_fractions.py
cd crowdmath/exact-checks
python3 -m unittest -v test_exact_checks.py
python3 verify_idf_equation.py --max-odd 60 --max-n 300 --output reproduced_O60_n300.json
python3 verify_idf_equation.py --max-odd 1 --max-n 1000 --output reproduced_O1_n1000.json
```

The checked-in JSON files include the parameters, exact solutions, number of candidate triples, and runtime. Runtimes vary between machines. The equation is checked using integers; rational elements are reduced with `fractions.Fraction`.

## How the notebook is organized

Each substantial note begins with a precise question and the tools needed to understand it. It then develops a strategy, gives the argument or computation, and ends with checks and a next question. Standard results and explanations are labelled as exposition. Computational evidence is accompanied by its finite bounds.

The current release contains two introductory learning notes, a six-problem study collection, and two CrowdMath notes with reproducible computations. It is a starting collection, not a claim that all earlier material has been reviewed or archived here.

Corrections are welcome through an issue with the relevant statement, a counterexample or calculation, and a proposed correction when possible.

Repository started on 28 November 2026. See the [release log](CHANGELOG.md).
