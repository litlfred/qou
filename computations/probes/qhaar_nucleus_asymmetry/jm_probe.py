"""Hecke Jucys-Murphy content sum on the two-row isospin shape vs the asymmetry A-law (prereg 2).

J_q(a,b) = sum over boxes of q^c [c]_q = sum (q^{2c} - 1)/(q - 1/q); rows of length a = A/2+T (contents
0..a-1) and b = A/2-T (contents -1..b-2); closed geometric sums, valid for real a, b.
Exact (owner 2026-12-18, "exact where possible"): q0 is the exact rational it is, A, T and the
comparison values g are the exact rationals their decimal strings print, the classical sums are
exact rationals, and Q^a for a rational, non-integer row length a is a certified Arb ball
(exp(a ln Q), a closed-form cut). Orderings and the pass tests are decided on separated cuts;
printing rounds an exact midpoint.
"""
import json, sys
from fractions import Fraction
from pathlib import Path
HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
for r in ("tools/qou-substrate/python", "computations/substrate", "computations", "computations/probes"):
    sys.path.insert(0, str(REPO / r))
from flint import ctx
from exact_print import ball, ball_lt, frac, nstr
from q_parameter import q_at
from qou_substrate.exact import to_fraction
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)

qf = to_fraction(q_at(50))          # q0 as the exact rational it is
WORKBITS = 400


def qpow(x: Fraction):  # Q^x = q^(2x): exact for integer x, a certified ball otherwise
    if x.denominator == 1:
        return ball(qf ** (2 * int(x)))
    return (ball(qf * qf).log() * ball(x)).exp()


def row(start, length):  # sum_{c=start}^{start+length-1} (q^{2c}-1)/h
    Q, h = qf * qf, qf - 1 / qf
    return (ball(Q ** start) * (qpow(length) - 1) / ball(Q - 1) - ball(length)) / ball(h)


def row1(start, length):  # classical sum of contents (exact rational)
    return length * start + length * (length - 1) / 2


def J(A, T, f):
    a, b = A / 2 + T, A / 2 - T
    return f(0, a) + f(-1, b)


def bmax(xs):
    m = xs[0]
    for x in xs[1:]:
        if ball_lt(m, x):
            m = x
    return m


def bmin(xs):
    m = xs[0]
    for x in xs[1:]:
        if ball_lt(x, m):
            m = x
    return m


with ctx.workprec(WORKBITS):
    A = [Fraction(x) for x in (28, 65, 120, 200)]
    T = [frac(x) for x in ("2.6", "4.643", "9.5", "18.5")]
    g = [frac(x) for x in ("85.4", "80.2", "55.0", "32.3")]
    f = [(J(a, t, row) - J(a, 0, row)) / ball(J(a, t, row1) - J(a, 0, row1)) for a, t in zip(A, T)]
    ratio = [ball(gi) / fi for gi, fi in zip(g, f)]
    spread = bmax(ratio) / bmin(ratio)
    res = {"f": [nstr(x, 8) for x in f], "g_over_f_E0": [nstr(x, 6) for x in ratio],
           "spread": nstr(spread, 6), "check_dirac": nstr(J(A[0], T[0], row1) - J(A[0], 0, row1) - T[0] * (T[0] + 1), 5),
           "P1_overshoot_f_A200_gt_100": bool(ball_lt(ball(100), f[-1])),
           "pass": not ball_lt(ball(frac("1.3")), spread)}
(HERE / "result.json").write_text(json.dumps(res, indent=2, default=_mpf_strict_json_default) + "\n"); print(json.dumps(res, indent=2, default=_mpf_strict_json_default))
