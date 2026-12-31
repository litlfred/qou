#!/usr/bin/env python3
"""
dilogarithm_kz_coefficient_probe.py -- preregistered test of the "dilogarithm clue"
(bean qou-8p6w, Job 2; audit docs/audits/2026-12-31-dilogarithm-kz-coefficient-test.md).

Clue: -Li2(-z) = int_0^z ln(1+t) dt/t is the depth-two iterated integral of dt/(1+t)
then dt/t, the two residue forms of the three-point KZ connection on P^1 minus
{0,-1,inf}. Questions: which KZ coefficient carries it, does it survive the closed trace
that defines mass, does ordinary KZ give the symmetric q-dilogarithm
Li2^q(z) = sum z^n/(n [n]_q), and what z would be.

Arithmetic: exact sympy (rationals, symbolic q, kappa, pi, zeta(3)) throughout; the
only numerics are mpmath quadratures at the session precision (>= 60 digits) that
confirm three convergent associator coefficients. No float64, no fitting, no measured
value anywhere.

Conventions. dG = Omega G with Omega = e0 dt/t + e1 dt/(1+t), so the coefficient of a
word e_{a1} e_{a2} ... is the iterated integral with the LEFTMOST letter integrated
LAST (outermost): int_{0<t_k<...<t_1<z} w_{a1}(t_1) ... w_{ak}(t_k).
"""
from __future__ import annotations

import sys as _sys
from pathlib import Path as _Path

import mpmath as mp
import sympy as sp

_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()
if mp.mp.dps < 60:
    mp.mp.dps = 60

_HERE = _Path(__file__).resolve().parent
checks: dict[str, bool] = {}
record: dict[str, object] = {}

z, t, q, h, n = sp.symbols("z t q h n")
L = sp.Symbol("L")  # log z, kept formal (the regularised inner integral of dt/t)
N = 40


def trunc(expr, var, order):
    """Exact truncation of a polynomial-in-var expression below var**order."""
    p = sp.Poly(sp.expand(expr), var)
    return sum(c * var**m[0] for m, c in zip(p.monoms(), p.coeffs()) if m[0] < order)


# ---------------------------------------------------------------- T2a
# e0 e1: inner int_0^t ds/(1+s) = log(1+t); outer int_0^z (.) dt/t.
log1p_t = sum(sp.Rational((-1) ** (k + 1), k) * t**k for k in range(1, N + 1))
c01 = sp.integrate(sp.expand(log1p_t / t), (t, 0, z))
negLi2_negz = sum(sp.Rational((-1) ** (k + 1), k**2) * z**k for k in range(1, N + 1))
checks["T2a_e0e1_coefficient_is_minus_Li2_minus_z_to_z40"] = sp.expand(c01 - negLi2_negz) == 0

# e1 e0: inner regularised int ds/s = log t (tangential base point at 0);
# outer int_0^z log t dt/(1+t), termwise: int_0^z t^m log t = z^{m+1}(L/(m+1) - 1/(m+1)^2).
c10 = sum((-1) ** m * z ** (m + 1) * (L / (m + 1) - sp.Rational(1, (m + 1) ** 2))
          for m in range(N))
log1p_z = sum(sp.Rational((-1) ** (k + 1), k) * z**k for k in range(1, N + 1))
Li2_negz = -negLi2_negz
checks["T2a_e1e0_coefficient_is_logz_log1pz_plus_Li2_minus_z"] = (
    sp.expand(c10 - (L * log1p_z + Li2_negz)) == 0)
# shuffle: c01 + c10 = log z * log(1+z); so the commutator part of log G at depth 2 is
# (c01 - c10)/2 = -Li2(-z) - (1/2) log z log(1+z).
checks["T2a_shuffle_c01_plus_c10_is_logz_log1pz"] = sp.expand(c01 + c10 - L * log1p_z) == 0

# ---------------------------------------------------------------- T2b
# B3 on V^{x3}, V = C^2. Omega_ab = P_ab - 1/2 (the sl2 Casimir, as in
# prop:mass-identity-kz-every-coupling with c = 1/2). K = diag(1, q^2).
def perm_matrix(perm):
    """8x8 matrix permuting the three tensor factors of (C^2)^{x3}."""
    M = sp.zeros(8, 8)
    for idx in range(8):
        bits = [(idx >> (2 - i)) & 1 for i in range(3)]
        nb = [0, 0, 0]
        for i in range(3):
            nb[perm[i]] = bits[i]
        j = (nb[0] << 2) | (nb[1] << 1) | nb[2]
        M[j, idx] = 1
    return M


I8 = sp.eye(8)
P12 = perm_matrix([1, 0, 2])
P23 = perm_matrix([0, 2, 1])
O12 = P12 - I8 / 2
O23 = P23 - I8 / 2
Kq = sp.diag(1, q**2)
K3 = sp.kronecker_product(sp.kronecker_product(Kq, Kq), Kq)

checks["T2b_K3_commutes_with_Omega12_and_Omega23"] = (
    (K3 * O12 - O12 * K3) == sp.zeros(8, 8) and (K3 * O23 - O23 * K3) == sp.zeros(8, 8))
comm = O12 * O23 - O23 * O12
checks["T2b_commutator_nonzero_as_operator"] = comm != sp.zeros(8, 8)
tr_comm = sp.simplify((K3 * comm).trace())
checks["T2b_trace_K3_commutator_is_zero"] = tr_comm == 0
record["Tr(K3 Omega12 Omega23)"] = str(sp.factor((K3 * O12 * O23).trace()))

# (1) z-independence of a closed-loop trace. Transport T(z) through degree 2 in kappa,
# with the T2a coefficients kept as symbols D (= -Li2(-z)), L (= log z), l (= log(1+z)).
kappa, D, l = sp.symbols("kappa D l")
e0, e1 = kappa * O12, kappa * O23
X1 = L * O12 + l * O23
X2 = (L**2 / 2) * O12 * O12 + D * O12 * O23 + (L * l - D) * O23 * O12 + (l**2 / 2) * O23 * O23
T = I8 + kappa * X1 + kappa**2 * X2
Tinv = I8 - kappa * X1 + kappa**2 * (X1 * X1 - X2)


def expm_series(A, order):
    out, term = sp.eye(A.shape[0]), sp.eye(A.shape[0])
    for k in range(1, order + 1):
        term = term * A / k
        out = out + term
    return out


def kappa_trunc_matrix(M, order):
    return M.applyfunc(lambda e: sp.series(sp.expand(e), kappa, 0, order).removeO())


M_loop = expm_series(2 * sp.pi * sp.I * e1, 3)  # monodromy round -1, through kappa^2
closed = kappa_trunc_matrix(T * M_loop * Tinv, 3)
tr_closed = sp.expand((K3 * closed).trace())
checks["T2b_closed_loop_trace_free_of_D_L_l"] = all(
    sp.diff(tr_closed, s) == 0 for s in (D, L, l))
open_tr = sp.expand(kappa_trunc_matrix(T, 3).applyfunc(lambda e: e))
open_tr = sp.expand((K3 * open_tr).trace())
# Even the OPEN transport loses D under the K3-weighted trace at depth two:
checks["T2b_open_transport_trace_free_of_D_at_depth_two"] = sp.diff(open_tr, D) == 0
record["Tr(K3 T(z)) through kappa^2"] = str(sp.factor(open_tr.coeff(kappa, 2)))

# (3) Associator constants under the trace, loop round infinity.
# On x = -s, s in (0,1): dx/x = ds/s and dx/(x+1) = ds/(s-1), so the path 0 -> -1 is
# Drinfeld's dG/ds = (A/s + B/(s-1)) G with A = e0, B = e1 (Drinfeld 1991 eq. (2.1)).
# Phi = 1 + Lie series; log Phi = -zeta2 [A,B] - zeta3 ([A,[A,B]] + [B,[A,B]]) + O(4),
# from the three convergent coefficients AB, AAB, ABB checked numerically below.
cAB = mp.quad(lambda s: mp.log(1 - s) / s, [0, 1])
cAAB = mp.quad(lambda s: -mp.polylog(2, s) / s, [0, 1])
cABB = mp.quad(lambda s: mp.log(1 - s) ** 2 / (2 * s), [0, 1])
tol = mp.mpf(10) ** (-(mp.mp.dps - 10))
checks["T2b_associator_AB_is_minus_zeta2"] = abs(cAB + mp.zeta(2)) < tol
checks["T2b_associator_AAB_is_minus_zeta3"] = abs(cAAB + mp.zeta(3)) < tol
checks["T2b_associator_ABB_is_plus_zeta3"] = abs(cABB - mp.zeta(3)) < tol

zeta3 = sp.Symbol("zeta3")
A, B = e0, e1
AB_ = A * B - B * A
Lphi = -(sp.pi**2 / 6) * AB_ - zeta3 * (A * AB_ - AB_ * A + B * AB_ - AB_ * B)
ORD = 5  # keep through kappa^4
Phi = kappa_trunc_matrix(expm_series(Lphi, 2), ORD)
Phiinv = kappa_trunc_matrix(expm_series(-Lphi, 2), ORD)
EA = kappa_trunc_matrix(expm_series(2 * sp.pi * sp.I * A, 4), ORD)
EB = kappa_trunc_matrix(expm_series(2 * sp.pi * sp.I * B, 4), ORD)
Einf = kappa_trunc_matrix(expm_series(2 * sp.pi * sp.I * (A + B), 4), ORD)
target = sp.expand((K3 * Einf).trace())
res = {}
for name, prod in (("EA.Phi^-1.EB.Phi", EA * Phiinv * EB * Phi),
                   ("EA.Phi.EB.Phi^-1", EA * Phi * EB * Phiinv)):
    tr = sp.expand((K3 * kappa_trunc_matrix(prod, ORD)).trace())
    diff = sp.expand(tr - target)
    res[name] = {
        "zeta3_coefficient_zero": sp.expand(diff.coeff(zeta3)) == 0,
        "equals_Tr_K3_exp_2pii(A+B)_through_kappa4": sp.simplify(diff) == 0,
    }
record["associator_loop_round_infinity"] = res
checks["T2b_associator_zeta3_cancels_in_trace_both_orderings"] = all(
    v["zeta3_coefficient_zero"] for v in res.values())
checks["T2b_associator_loop_trace_equals_exp_2pii(A+B)_some_ordering"] = any(
    v["equals_Tr_K3_exp_2pii(A+B)_through_kappa4"] for v in res.values())

# (4) Unipotent case (coordinator's question). In the 3x3 nilpotent representation
# e0 = E12, e1 = E23 (the one in which the dilogarithm is a matrix entry), the depth-two
# word e0 e1 = E13 and e1 e0 = 0, so the transport is unipotent with -Li2(-z) in the corner.
E12 = sp.Matrix([[0, 1, 0], [0, 0, 0], [0, 0, 0]])
E23 = sp.Matrix([[0, 0, 0], [0, 0, 1], [0, 0, 0]])
Gu = sp.eye(3) + L * E12 + l * E23 + (L**2 / 2) * E12 * E12 + D * E12 * E23 \
    + (L * l - D) * E23 * E12 + (l**2 / 2) * E23 * E23
checks["T2b_unipotent_rep_corner_entry_is_D"] = Gu[0, 2] == D
checks["T2b_unipotent_rep_trace_is_dimension"] = sp.simplify(Gu.trace() - 3) == 0
Mu = expm_series(2 * sp.pi * sp.I * E23, 3)
Mz = sp.simplify(Gu * Mu * Gu.inv())
checks["T2b_unipotent_closed_loop_trace_is_dimension"] = sp.simplify(Mz.trace() - 3) == 0
record["unipotent closed-loop monodromy based at z (round -1)"] = str(Mz.tolist())

# ---------------------------------------------------------------- T3a
NQ = 30


def qint(k):
    """symmetric q-integer [k]_q"""
    return (q**k - q**-k) / (q - q**-1)


ln_q = sum((-1) ** (k + 1) * t**k / qint(k) for k in range(1, NQ + 1))  # J_q of 1/(1+s)


def Dq(f):
    return (f.subs(t, q * t) - f.subs(t, t / q)) / ((q - 1 / q) * t)


geom = sum((-t) ** m for m in range(NQ))
dq_ln = sp.expand(sp.simplify(Dq(ln_q)))
# compare coefficients of t^0..t^{NQ-1}
ok = True
for m in range(NQ):
    if sp.simplify(sp.expand(dq_ln).coeff(t, m) - (-1) ** m) != 0:
        ok = False
        break
checks["T3a_symmetric_Dq_of_lnq_is_1_over_1_plus_t"] = ok
neg_Li2q_negz = sum((-1) ** (k + 1) * z**k / (k * qint(k)) for k in range(1, NQ + 1))
outer = sum((-1) ** (k + 1) * z**k / (qint(k) * k) for k in range(1, NQ + 1))  # int_0^z ln_q dt/t
checks["T3a_ordinary_int_of_lnq_over_t_is_minus_Li2q_minus_z"] = sp.simplify(outer - neg_Li2q_negz) == 0
# reverse order: classical inner log(1+t), symmetric Jackson outer of log(1+t)/t:
# J_q(t^{k-1}) = t^k/[k]_q, giving (-1)^{k+1} z^k / (k [k]_q) again.
lp = sp.expand(sum(sp.Rational((-1) ** (k + 1), k) * t**k for k in range(1, NQ + 1)) / t)
reverse = sum(lp.coeff(t, k - 1) * z**k / qint(k) for k in range(1, NQ + 1))
checks["T3a_reverse_order_gives_same_series"] = sp.simplify(reverse - neg_Li2q_negz) == 0
# product / q-difference structure: Li2^q(z) = -(q - q^-1) sum_k log(1 - z q^{-2k-1})
prod_ok = all(sp.simplify((q - 1 / q) * q**-k / (1 - q**(-2 * k)) / k - 1 / (k * qint(k))) == 0
              for k in range(1, 13))
checks["T3a_Li2q_is_(q-1/q)_log_of_q_Pochhammer"] = prod_ok
qdiff_ok = all(sp.simplify((q**(2 * k) - 1) / (k * qint(k)) - (q - 1 / q) * q**k / k) == 0
               for k in range(1, 13))
checks["T3a_q_difference_eq_Li2q(q2z)-Li2q(z)=-(q-1/q)log(1-qz)"] = qdiff_ok

# ---------------------------------------------------------------- T3b
nn = sp.Symbol("nn", positive=True)
ser = sp.series(sp.sinh(h) / (nn * sp.sinh(nn * h)), h, 0, 5).removeO()
c0 = sp.simplify(ser.coeff(h, 0))
c2 = sp.simplify(ser.coeff(h, 2))
c4 = sp.factor(ser.coeff(h, 4))
record["1/(n[n]_q) expansion in h=log q"] = {"h0": str(c0), "h2": str(sp.factor(c2)), "h4": str(c4)}
checks["T3b_h0_term_is_1_over_n2"] = sp.simplify(c0 - 1 / nn**2) == 0
checks["T3b_h2_term_is_(1-n^2)/(6n^2)"] = sp.simplify(c2 - (1 - nn**2) / (6 * nn**2)) == 0
# so -Li2^q(-z) = -Li2(-z) + (h^2/6)(-Li2(-z) + sum (-1)^{n+1} z^n) + O(h^4)
#              = -Li2(-z) + (h^2/6)(-Li2(-z) + z/(1+z)) + O(h^4):
s2 = sum((-1) ** (k + 1) * z**k * (1 - k**2) / (6 * k**2) for k in range(1, N + 1))
rational_part = sum((-1) ** (k + 1) * z**k for k in range(1, N + 1))  # z/(1+z) truncated
checks["T3b_h2_coefficient_is_(1/6)(-Li2(-z)+z/(1+z))"] = sp.expand(
    s2 - sp.Rational(1, 6) * (negLi2_negz - rational_part)) == 0
checks["T3b_z_over_1_plus_z_series_check"] = sp.expand(
    trunc(sp.series(z / (1 + z), z, 0, N + 1).removeO(), z, N + 1) - rational_part) == 0
# The h^2 term carries z/(1+z): a POLE at z = -1. Iterated integrals of dt/t, dt/(1+t)
# grow at most logarithmically at the punctures, so no KZ coefficient produces it.
checks["T3b_rational_term_with_pole_present"] = sp.expand(
    s2 - sp.Rational(1, 6) * negLi2_negz) != 0

# ---------------------------------------------------------------- summary
npass = sum(checks.values())
for k, v in checks.items():
    print(("PASS " if v else "FAIL ") + k)
for k, v in record.items():
    print(k, "=", v)
print(f"{npass}/{len(checks)} checks hold")

witness = {
    "schema": "probe-witness/v1",
    "probe": "dilogarithm_kz_coefficient_probe",
    "beans": ["qou-8p6w", "qou-3mzf"],
    "audit": "docs/audits/2026-12-31-dilogarithm-kz-coefficient-test.md",
    "source": "Drinfeld 1991 eq. (2.1) and Theorem A''; Le-Murakami 1996 Theorem 8 and Corollary",
    "checks": checks,
    "record": record,
    "series_order": N,
    "q_series_order": NQ,
    "verdicts": {
        "T2a": "PASS: -Li2(-z) is the e0e1 coefficient of the three-point KZ path solution",
        "T2b": "DOES NOT SURVIVE: closed-loop trace z-independent; depth-two commutator traceless; zeta(3) cancels",
        "T3a": "PASS: one symmetric Jackson plus one ordinary integration (already observed in qou-3mzf)",
        "T3b": "FAIL: ordinary KZ cannot give Li2^q (pole z/(1+z) at order h^2; branch points at -q^(2k+1))",
        "T4": "IDENTIFICATION: z is a free endpoint of an open path",
    },
    "scope": "scope-(b) for T2b (invariant: conjugation invariance of the trace and flatness) and T3b "
             "(invariant: at-most-logarithmic growth of iterated integrals of dlog forms at punctures)",
}
import os as _os  # noqa: E402
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
witness.setdefault("scriptFile", _os.path.basename(__file__))
_WB.stamp_staleness_metadata(witness, script_path=__file__, engine=None, q0_anchor=False)
from qou_substrate.witness import atomic_write_json as _atomic_write_json  # noqa: E402
_atomic_write_json(_HERE / "dilogarithm_kz_coefficient.witness.json", witness,
                   indent=1, ensure_ascii=True)
_sys.exit(0 if npass == len(checks) else 1)
