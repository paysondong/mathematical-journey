"""Independent small-case oracle and boundary tests for the exact checker."""
import itertools
import unittest

from verify_idf_equation import (
    ceil_log2_ratio, floor_log2_ratio, recover_digits,
)


class ExactChecks(unittest.TestCase):
    def test_power_boundaries(self):
        for denominator in (1, 3, 7, 25):
            for exponent in range(12):
                pivot = denominator * 2**exponent
                for numerator in {max(1, pivot - 1), pivot, pivot + 1}:
                    lower = ceil_log2_ratio(numerator, denominator)
                    upper = floor_log2_ratio(numerator, denominator)
                    self.assertGreaterEqual(denominator * 2**lower, numerator)
                    if lower:
                        self.assertLess(denominator * 2**(lower - 1), numerator)
                    if upper >= 0:
                        self.assertLessEqual(denominator * 2**upper, numerator)
                    self.assertGreater(denominator * 2**(upper + 1), numerator)

    def test_recorded_solutions(self):
        for odd, n, v, digits in (
            (1, 0, 1, ()), (1, 1, 4, (5,)),
            (3, 2, 4, (0, 5)), (9, 3, 4, (0, 0, 5)),
        ):
            self.assertEqual(recover_digits(n, v, odd), digits)

    def test_direct_digit_oracle(self):
        # This oracle enumerates strings; it does not use modular recovery.
        for n in range(5):
            right_sides = {}
            for digits in itertools.product((0, 5, 7), repeat=n):
                rhs = 10 * 3**n + sum(
                    digits[k] * 3**k * 10**(n - k) for k in range(n)
                )
                self.assertNotIn(rhs, right_sides)
                right_sides[rhs] = digits
            for odd in (1, 3, 7, 9, 11):
                for v in range(n + 1, 19):
                    expected = right_sides.get(5 * 2**v * odd)
                    self.assertEqual(recover_digits(n, v, odd), expected)

    def test_excluded_parameters(self):
        for n, v, odd in ((1, 1, 1), (2, 1, 1), (1, 4, 2),
                          (1, 4, 5), (1, 4, 0)):
            self.assertIsNone(recover_digits(n, v, odd))


if __name__ == '__main__':
    unittest.main()
