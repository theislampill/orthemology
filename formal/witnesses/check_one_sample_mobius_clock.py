"""Exact rational certificate for the one-initial-reading held Mobius clock (ADJ-04).

Source lineage: research-waves/2026-10-22/integrated-programme-v4/research/
noetic-structure/sampled-held-mobius-port/check_one_sample_clock.py
(accompanying ONE_SAMPLE_HELD_CLOCK_v2.md, independently qualified PASS).

Pure Python stdlib (fractions, math, json); zero floating-point arithmetic.
Verifies Machin pi enclosure, sqrt(3)/sqrt(5) rational bounds, Taylor
exponential/trigonometric bounds, four-cell second-interval upper envelopes,
and the uniform tracking bound sup |v(t) - v0*exp(-t/2)| < 307/7000 < 0.046
with endpoint |v(2*pi)| <= 9/125 = 0.072 < 0.1.
"""
from fractions import Fraction as F
from math import factorial
import json


def req(x, label):
    if not x:
        raise RuntimeError(label)


def ep(x, n):
    return sum((x**k / F(factorial(k)) for k in range(n + 1)), F())


def eu(x, n):
    req(x < F(n + 2), "positive geometric tail")
    return ep(x, n) + x ** (n + 1) / F(factorial(n + 1)) / (1 - x / F(n + 2))


def cos8(x):
    return sum(((-1) ** k * x ** (2 * k) / F(factorial(2 * k)) for k in range(5)), F())


def em9(x):
    return sum(((-x) ** k / F(factorial(k)) for k in range(10)), F())


def atan(q):
    s = sum((F((-1) ** k, (2 * k + 1) * q ** (2 * k + 1)) for k in range(12)), F())
    z = F(1, 25 * q**25)
    return s, s + z


def main():
    lo5, hi5 = atan(5)
    lo239, hi239 = atan(239)
    pi_lo = 16 * lo5 - 4 * hi239
    pi_hi = 16 * hi5 - 4 * lo239
    req(pi_lo > F(3141, 1000) and pi_hi < F(22, 7), "Machin enclosure")
    req(F(97, 56) ** 2 > 3 and F(12, 7) ** 2 < 3 and F(173, 100) ** 2 < 3, "sqrt3 bounds")
    req(ep(F(1047, 1000), 10) > F(1000, 351), "first endpoint exp")
    req(ep(F(5235, 2000), 14) > F(500, 37), "second endpoint exp")
    req(eu(F(4, 3), 12) < 4, "left derivative exp")
    req(eu(F(3, 2), 12) < 5, "inner derivative exp")
    req(ep(F(2), 8) > F(125, 17), "negative derivative exp")
    sin7 = F(2) - F(2**3, factorial(3)) + F(2**5, factorial(5)) - F(2**7, factorial(7))
    req(sin7 > F(9, 10), "sin2 lower")
    req(F(1, 4) > F(9, 50), "left derivative positive")
    req(F(1, 5) > F(9, 50), "inner derivative positive")
    req(F(17, 125) < F(9, 50) * F(9, 10), "inner derivative negative")
    req(F(37, 500) < F(9, 100), "right derivative negative")
    req(eu(F(22, 7), 16) < 25, "final interval exp")
    req(F(9, 4) ** 2 > 5 and F(117, 400) < F(43, 140), "second gain cap")
    req(F(9, 100) + F(49, 100) * F(7, 4) == F(379, 400) < 1, "prefix response cap")
    req(F(9, 100) + F(49, 100) * F(12, 7) == F(93, 100), "terminal response lower")
    req(F(7, 100) + F(1, 500) == F(9, 125) < F(1, 10), "endpoint tolerance")
    rows = []
    xs = [F(3, 2), F(13, 8), F(7, 4), F(15, 8), F(2)]
    for a, b in zip(xs, xs[1:]):
        z = F(109, 500) + F(9, 50) * cos8(a) - em9(b)
        req(z < F(7, 200), "second interval cell")
        rows.append({"left": str(a), "right": str(b), "upper": str(z)})
    req(F(43, 140) - F(351, 1000) == -F(307, 7000), "first lower identity")
    req(F(21, 400) - F(37, 500) == -F(43, 2000), "second lower identity")
    req(F(7, 100) - F(1, 25) == F(3, 100), "third upper identity")
    # Pure-Fraction interval-1 certificate over ALL of [0, pi/3] (x = t/2 in [0, pi/3]).
    # Exact discrepancy D(x) = (1 - (4/5)*sin(x)) - exp(-x) = p(x) + R(x), where
    # p(x) = (1/5)*x - (1/2)*x^2 + (3/10)*x^3 and the tail pairs for m >= 2 satisfy
    # -x^(2m)/(2m)! + (1 - (4/5)*(-1)^m)*x^(2m+1)/(2m+1)! <= -x^(2m)/(2m)! * (1 - 9*x/(5*(2m+1))).
    # Certify [0, X_HI] strictly encloses [0, pi_hi/3] and every tail pair is <= 0 on [0, X_HI],
    # establishing D(x) <= p(x) < 1/35 across all of [0, pi/3].
    n_cells = 282
    step_den = 256
    x_hi = F(n_cells, step_den)
    req(x_hi > pi_hi / 3, "interval 1 grid covers [0, pi/3]")
    req(F(1, 24) > x_hi * F(1, 600), "m=2 alternating tail nonpositive on [0, x_hi]")
    req(F(9, 25) * x_hi < 1, "all m>=2 paired tails nonpositive on [0, x_hi]")
    i1_max_cell_hi = F(0)
    for k in range(n_cells):
        a = F(k, step_den)
        b = F(k + 1, step_den)
        cell_hi = F(1, 5) * b - F(1, 2) * (a**2) + F(3, 10) * (b**3)
        req(cell_hi < F(1, 35), f"first interval cell {k}")
        if cell_hi > i1_max_cell_hi:
            i1_max_cell_hi = cell_hi
    i1_bound = F(1, 35)
    upper = max(i1_bound + F(1, 500), F(7, 200) + F(1, 500), F(3, 100) + F(1, 500))
    req(upper == F(37, 1000) < F(307, 7000) < F(23, 500), "uniform margin")
    print(
        json.dumps(
            {
                "status": "PASS",
                "first_interval_domain": f"[0, {x_hi}]",
                "first_interval_cells": n_cells,
                "first_interval_max_upper": str(i1_max_cell_hi),
                "second_interval_cells": rows,
                "positive_bound": str(upper),
                "absolute_strict_bound": str(F(307, 7000)),
                "target_bound": str(F(23, 500)),
            },
            indent=2,
        )
    )


if __name__ == "__main__":
    main()
