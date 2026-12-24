#!/usr/bin/env python3
"""R1 / M2 of the 2026-11-30 owner cards (bean qou-2k68): the Dirac datum on the module V_(2,1)
with the split real form sl_2(R).

Datum. On the 2-dimensional Hecke irrep V_(2,1) in the ORTHOGONAL seminormal form (every sigma_i
symmetric, so the Hecke-invariant inner product is the standard one), an even-length braid beta has
det rho(beta) = +1 and rho(beta) in SL_2(R) (mass-theory/photon-vertex-sl2). Put X_beta = log rho(beta)
in sl_2(R) when it exists, and split X = k + p with k skew (compact part: the Reeb rotation, skew as
R1 requires) and p symmetric (non-compact part: horizontal). Then, with the 2x2 trace,
    A = tr(k^2) = -2 w^2,   B = tr(kp + pk) = 0,   C = tr(p^2) = 2 u^2,
where w = k_12 and u^2 = p_11^2 + p_12^2. Covariance (B = 0, A = -c_q^2 C) holds iff u^2/w^2 = (q-1)^2.
For elliptic rho(beta) (|tr| < 2) X = theta/sin(theta) (M - cos(theta) I), so the factor
theta/sin(theta) cancels in u^2/w^2: the ratio is an exact algebraic function of rho(beta).
No relative scale between k and p is introduced (owner: not to be fitted).

PRE-REGISTERED PREDICTIONS (written before the first run):
  M2a  B = 0 for every braid (trace of skew times symmetric vanishes).
  M2b  trivial braid: X = 0, the datum is degenerate (covariant only with k = 0).
  M2c  no tested non-trivial braid has u^2/w^2 = (q-1)^2 identically in q.
  M2d  the photon vertex sigma_0 sigma_1^-1 is elliptic (timelike, w^2 > u^2) for 1 < q < phi and
       hyperbolic for q > phi (photon-vertex-sl2).
Exact sympy over Q(q, sqrt(q^4+q^2+1)); point values at the proton-pinned q0 with mpmath, 80 dps.
"""
from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import atomic_write_json  # noqa: E402
import json
import sys
from pathlib import Path

import mpmath as mp
import sympy as sp

mp.mp.dps = 80
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
q = sp.symbols("q", positive=True)
h = q - 1 / q
bq = sp.sqrt(q**4 + q**2 + 1) / (q**2 + 1)
S1 = sp.diag(q, -1 / q)
S2 = sp.Matrix([[-1 / (q**3 + q), bq], [bq, h + 1 / (q**3 + q)]])
PHI = (1 + sp.sqrt(5)) / 2


def check_rep():
    assert sp.simplify(S1 * S2 * S1 - S2 * S1 * S2) == sp.zeros(2)
    for s in (S1, S2):
        assert sp.simplify(s * s - h * s - sp.eye(2)) == sp.zeros(2)
        assert s.T == s


def rho(word):
    M = sp.eye(2)
    for g in word:
        G = S1 if abs(g) == 1 else S2
        M = M * (G if g > 0 else G.inv())
    return M.applyfunc(sp.simplify)


def split(M):
    k12 = sp.simplify((M[0, 1] - M[1, 0]) / 2)
    p11 = sp.simplify((M[0, 0] - M[1, 1]) / 2)
    p12 = sp.simplify((M[0, 1] + M[1, 0]) / 2)
    return k12, p11, p12


def q0_proton():
    sys.path.insert(0, str(ROOT / "tools/qou-substrate/python"))
    from qou_substrate.constants import Q_50_DIGIT_STR  # proton pin (owner directive 2026-08-07)
    return Q_50_DIGIT_STR


def num(e, qv):
    return mp.nstr(mp.mpf(str(sp.N(e.subs(q, qv), 90))), 30)


def main():
    check_rep()
    q0 = sp.Rational(q0_proton())
    cases = [[1, -1], [1, -2], [1, 2], [1, 1], [1, -2, 1, -2], [1, 2, 1, 2], [1, -2, 1, -2, 1, -2]]
    rows = []
    M2a = M2b = M2c = True
    for word in cases:
        M = rho(word)
        assert sp.simplify(M.det() - 1) == 0
        t = sp.simplify(M.trace())
        k12, p11, p12 = split(M)
        w2, u2 = sp.simplify(k12**2), sp.simplify(p11**2 + p12**2)
        # B = tr(k p + p k) for k = [[0,k12],[-k12,0]], p = [[p11,p12],[p12,-p11]]
        K = sp.Matrix([[0, k12], [-k12, 0]]); P = sp.Matrix([[p11, p12], [p12, -p11]])
        B = sp.simplify((K * P + P * K).trace())
        M2a &= B == 0
        trivial = sp.simplify(M - sp.eye(2)) == sp.zeros(2)
        if trivial:
            M2b &= w2 == 0 and u2 == 0
            ratio, covariant = None, None
        else:
            ratio = sp.simplify(u2 / w2) if w2 != 0 else sp.oo
            covariant = sp.simplify(ratio - (q - 1) ** 2) == 0
            M2c &= not covariant
        row = {"word": word, "trace": str(t), "w2_over_theta_factor": str(w2), "u2_over_theta_factor": str(u2),
               "B": str(B), "u2_over_w2": str(ratio), "covariant_identically": covariant,
               "trace_at_q0": num(t, q0), "trace_at_q1": str(sp.limit(t, q, 1))}
        if not trivial and w2 != 0:
            row["u2_over_w2_at_q0"] = num(ratio, q0)
            row["required_(q-1)^2_at_q0"] = num((q - 1) ** 2, q0)
        rows.append(row)
        print(word, "tr =", t, "| u2/w2 at q0 =", row.get("u2_over_w2_at_q0"), "| covariant:", covariant)
    tv = sp.simplify(rho([1, -2]).trace())
    ell_q0 = abs(sp.N(tv.subs(q, q0), 60)) < 2
    ell_15 = abs(sp.N(tv.subs(q, sp.Rational(3, 2)), 60)) < 2
    hyp_17 = abs(sp.N(tv.subs(q, sp.Rational(17, 10)), 60)) > 2
    null_phi = sp.simplify(sp.nsimplify(tv.subs(q, PHI)) ** 2 - 4) == 0 or abs(sp.N(tv.subs(q, PHI), 60)) - 2 < sp.Float("1e-50")
    M2d = bool(ell_q0 and ell_15 and hyp_17 and null_phi)
    preds = {"M2a": M2a, "M2b": M2b, "M2c": M2c, "M2d": M2d}
    print(preds)
    out = {"description": "qou-2k68 R1/M2: Dirac datum on V_(2,1), sl_2(R) Cartan split of log rho(beta)",
           "workdps": "80", "predictions": preds, "photon_vertex_trace": str(tv), "rows": rows}
    from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
    WitnessBuilder.stamp_staleness_metadata(out, script_path=__file__, engine="sympy", q0_anchor="proton")
    p = HERE / "sl2r-module-datum.witness.json"
    atomic_write_json(p, out, indent=2, ensure_ascii=True)
    print("wrote", p)


if __name__ == "__main__":
    main()
