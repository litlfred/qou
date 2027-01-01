"""Mass readouts in the quadratic extension; see PREREGISTRATION.md.

Certified version (2026-12-27): no root finder. Each muon equation is solved in closed
form (a square root or a quadratic), each proton equation is enclosed by a certified
sign-change bisection (`_certified.enclose_1d`), and every reported number is an
interval with a proof. The targets MU and P are the stated decimals, as exact rationals.
"""
import json
import sys
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from mpmath import iv, mp  # noqa: E402
from _certified import I, vol41, enclose_1d, bracket_1d, ends, show  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

iv.dps = 60
VOL = vol41()
MU, P = I(Fraction('206.7682827')), I(Fraction('1836.152673426'))


def qn(q, n):
    return (q**n - q**-n) / (q - 1 / q)


def trM(q):
    h2 = (q - 1 / q)**2
    return (4 + h2 - 3 * h2**2 - h2**3) / (h2 + 4)


dl = lambda q: q + 1 / q
b = lambda q: trM(q) * qn(q, 2) * qn(q, 3)          # bar-even
a_mu = lambda q: VOL / (dl(q) - 2)
a_p = lambda q: 2 * VOL * b(q) / (dl(q) - 2)
x_mu = lambda q: q * a_mu(q); xb_mu = lambda q: a_mu(q) / q
x_p = lambda q: a_p(q) / q**2 - 12; xb_p = lambda q: a_p(q) * q**2 - 12
R = {'R0': (lambda q: x_mu(q), lambda q: x_p(q)),
     'R1': (lambda q: iv.sqrt(x_mu(q) * xb_mu(q)), lambda q: iv.sqrt(x_p(q) * xb_p(q))),
     'R2': (lambda q: (x_mu(q) + xb_mu(q)) / 2, lambda q: (x_p(q) + xb_p(q)) / 2)}


def larger_root(a, b_, c):
    """Larger root of a q^2 + b q + c = 0 (real roots)."""
    return (-b_ + iv.sqrt(b_ * b_ - 4 * a * c)) / (2 * a)


# Muon equations in closed form (q > 1):
#  R0: VOL q^2/(q-1)^2 = MU          ->  q = 1 / (1 - sqrt(VOL/MU))
#  R1: VOL q/(q-1)^2 = MU            ->  MU q^2 - (2 MU + VOL) q + MU = 0
#  R2: VOL (q^2+1)/(2 (q-1)^2) = MU  ->  (2MU - VOL) q^2 - 4 MU q + (2MU - VOL) = 0
Q_MU = {'R0': 1 / (1 - iv.sqrt(VOL / MU)),
        'R1': larger_root(MU, -(2 * MU + VOL), MU),
        'R2': larger_root(2 * MU - VOL, -4 * MU, 2 * MU - VOL)}

out = {'method': 'certified intervals: closed-form muon roots, sign-change enclosure for the proton'}
for k, (fm, fp) in R.items():
    qm = Q_MU[k]
    assert (fm(qm) - MU).a <= 0 <= (fm(qm) - MU).b
    centre = ends(qm)[0]              # a rational seed for the bracket
    lo, hi = enclose_1d(lambda q: fp(q) - P, *bracket_1d(lambda q: fp(q) - P, centre))
    qp = iv.mpf([I(lo).a, I(hi).b])
    out[k] = {'q_mu': show(qm), 'q_p': show(qp), 'q_p/q_mu-1': show(qp / qm - 1),
              'proton_miss_at_q_mu_ppb': show((fp(qm) / P - 1) * 10**9)}
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
json.dump(out, open(Path(__file__).resolve().parent / 'result.json', 'w'), indent=1, default=_mpf_strict_json_default)
