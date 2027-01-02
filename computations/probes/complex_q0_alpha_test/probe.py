"""Complex q0 from the muon and proton laws (modulus readout), tested on alpha. See PREREGISTRATION.md.

Certified version (2026-12-27): no root finder. q_mu is in closed form, q_p is enclosed
by a certified sign-change bisection, and the complex solution q_c of
|mu(q)| = MU, |prot(q)| = P is enclosed in a box by the Krawczyk theorem
(`_certified.krawczyk_2d`), which also proves it unique there. The box is centred on the earlier run's q_c, which serves
only as the place to look: a pass proves a solution in the box whatever its source.
Every reported number is an interval with a proof. The targets are the stated
decimals, as exact rationals.
"""
import json
import sys
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from mpmath import iv, mp  # noqa: E402
from _certified import CI, I, vol41, enclose_1d, bracket_1d, ends, krawczyk_2d, show  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

iv.dps = 60
VOL = vol41()
MU, P, AINV = (I(Fraction(s)) for s in ('206.7682827', '1836.152673426', '137.035999177'))


def qn(q, n):
    return (q**n - q**-n) / (q - 1 / q)


def hb(q):
    return 1 - 1 / q


def trM(q):
    h2 = (q - 1 / q)**2
    return (4 + h2 - 3 * h2**2 - h2**3) / (h2 + 4)


def fact3(q):
    return qn(q, 2) * qn(q, 3)


def mu(q):
    return hb(q)**-2 * VOL           # q first, so a complex-interval q works


S = 1                        # sign of tr_M at q_mu, checked below


def prot(q):
    return (S * trM(q) * fact3(q) / q**3) * (2 * VOL) / hb(q)**2 - 12


def alpha(q):
    return 1 / (q * qn(q, 9) * qn(q, 10))


# Muon in closed form: VOL/(1 - 1/q)^2 = MU, q > 1.
qm = 1 / (1 - iv.sqrt(VOL / MU))
assert trM(qm).a > 0                                      # so S = +1
lo, hi = enclose_1d(lambda q: prot(q) - P, *bracket_1d(lambda q: prot(q) - P, ends(qm)[0]))
qp = iv.mpf([I(lo).a, I(hi).b])


def g(x, y):
    q = CI(x, y)
    return mu(q).abs() - MU, prot(q).abs() - P


# The box: centred on the earlier run's q_c, half-widths r.
# reference-literal-intentional: X0 is Re(q_c), the real part of the complex
# point this probe certifies, not q0. It sits 1e-7 from q0 by construction, so
# the audit reads it as a divergent q0; routing it to Q_MP would move the box.
X0, Y0 = Fraction('1.1099784885775101918162658580993237620911422619654'), \
    Fraction('0.00014637880511407027364249269132928527625431659613041')
r = Fraction(1, 10**35)
box = ((X0 - r, X0 + r), (Y0 - r, Y0 + r))

certified, K = krawczyk_2d([mu, prot], [MU, P], box)

out = {'method': 'certified intervals: closed-form q_mu, sign-change enclosure for q_p, '
                 'Krawczyk box for q_c',
       'Vol41': show(VOL), 'sign_S': S, 'q_mu': show(qm), 'q_p': show(qp),
       'q_c_certified': certified}
a = {'q_p': show(alpha(qp) * AINV - 1), 'q_mu': show(alpha(qm) * AINV - 1)}
if certified:
    qc = CI(K[0], K[1])                                  # K holds the zero too
    a['q_c'] = show(alpha(qc).abs() * AINV - 1)
    out['q_c'] = [show(qc.re), show(qc.im)]
out['alpha_rel_miss'] = a
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
json.dump(out, open(Path(__file__).resolve().parent / 'result.json', 'w'), indent=1, default=_mpf_strict_json_default)
