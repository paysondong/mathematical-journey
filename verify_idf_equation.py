#!/usr/bin/env python3
"""Exact verification of the Section 13 digit equation for (3/10, 7/5).

For odd O coprime to 5, test

    5 * 2^v * O = 10 * 3^n + sum_{k<n} d_k * 3^k * 10^(n-k),
    d_k in {0, 5, 7}, v > n.

The admissible range of v is finite because the right side lies between
10*3^n and 10^(n+1).  All operations use Python integers.
"""

from __future__ import annotations

import argparse
from fractions import Fraction
import json
import math
import time
from pathlib import Path


DIGITS = (0, 5, 7)


def ceil_log2_ratio(num: int, den: int) -> int:
    """Return the least v with den*2**v >= num, for positive integers."""
    if num <= den:
        return 0
    v = max(0, num.bit_length() - den.bit_length())
    while (den << v) < num:
        v += 1
    while v and (den << (v - 1)) >= num:
        v -= 1
    return v


def floor_log2_ratio(num: int, den: int) -> int:
    """Return the greatest v with den*2**v <= num, for positive integers."""
    if num < den:
        return -1
    v = max(0, num.bit_length() - den.bit_length())
    while (den << v) > num:
        v -= 1
    while (den << (v + 1)) <= num:
        v += 1
    return v


def recover_digits(n: int, v: int, odd_part: int) -> tuple[int, ...] | None:
    """Recover the unique candidate digit string, or return None.

    The returned tuple is (d_0, ..., d_{n-1}).  Dividing the equation by
    10 and reducing successively modulo 10 determines d_{n-1}, d_{n-2},
    ..., d_0 uniquely.
    """
    if v <= n or odd_part <= 0 or odd_part % 2 == 0 or odd_part % 5 == 0:
        return None

    if n == 0:
        return () if 5 * (1 << v) * odd_part == 10 else None

    current = (1 << (v - 1)) * odd_part - 3**n
    if current < 0:
        return None

    digits = [0] * n
    powers3 = [1]
    for _ in range(n):
        powers3.append(powers3[-1] * 3)

    for k in range(n - 1, -1, -1):
        residue = current % 10
        matches = [d for d in DIGITS if (d * powers3[k]) % 10 == residue]
        if len(matches) != 1:
            return None
        digit = matches[0]
        current -= digit * powers3[k]
        if current < 0 or current % 10:
            return None
        current //= 10
        digits[k] = digit

    if current != 0:
        return None

    lhs = 5 * (1 << v) * odd_part
    rhs = 10 * powers3[n]
    rhs += sum(digits[k] * powers3[k] * 10 ** (n - k) for k in range(n))
    if lhs != rhs:
        raise AssertionError("digit reconstruction did not verify the equation")
    return tuple(digits)


def scan(max_odd: int, max_n: int) -> dict[str, object]:
    odd_parts = [o for o in range(1, max_odd + 1, 2) if o % 5]
    solutions: list[dict[str, object]] = []
    candidates = 0
    started = time.perf_counter()

    powers3 = [1]
    powers10 = [1]
    for _ in range(max_n):
        powers3.append(powers3[-1] * 3)
        powers10.append(powers10[-1] * 10)

    for odd_part in odd_parts:
        for n in range(max_n + 1):
            # 10*3^n <= 5*2^v*O <= 10^(n+1), together with v>n.
            v_min = max(n + 1, ceil_log2_ratio(2 * powers3[n], odd_part))
            v_max = floor_log2_ratio(2 * powers10[n], odd_part)
            for v in range(v_min, v_max + 1):
                candidates += 1
                digits = recover_digits(n, v, odd_part)
                if digits is not None:
                    element = Fraction((1 << v) * odd_part, 10**n)
                    q_divisible = n > 0 and digits[0] == 0
                    solutions.append(
                        {
                            "O": odd_part,
                            "n": n,
                            "v": v,
                            "digits_d0_through_d_n_minus_1": list(digits),
                            "element": f"{element.numerator}/{element.denominator}",
                            "q_divisible_from_leading_zero_digit": q_divisible,
                        }
                    )

    elapsed = time.perf_counter() - started
    primitive_solutions = [
        s for s in solutions if not s["q_divisible_from_leading_zero_digit"]
    ]
    return {
        "parameters": {"max_odd": max_odd, "max_n": max_n},
        "method": "exact integer arithmetic; unique top-down base-10 digit recovery",
        "odd_parts_tested": odd_parts,
        "candidate_triples_tested": candidates,
        "solutions": solutions,
        "solutions_not_immediately_reducible_by_q": primitive_solutions,
        "elapsed_seconds": elapsed,
    }


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-odd", type=int, default=60)
    parser.add_argument("--max-n", type=int, default=300)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()

    if args.max_odd < 1 or args.max_n < 0:
        parser.error("bounds must satisfy max_odd >= 1 and max_n >= 0")

    result = scan(args.max_odd, args.max_n)
    rendered = json.dumps(result, indent=2, sort_keys=True)
    if args.output:
        args.output.write_text(rendered + "\n", encoding="utf-8")
    print(rendered)


if __name__ == "__main__":
    main()
