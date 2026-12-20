#!/usr/bin/env python3
"""EXPLORATORY re-test, PREREGISTERED: the q-beta single-x tower test on the current braid word.

Preregistration (committed before this file existed):
`docs/preregistrations/2026-12-20-qbeta-21-current-word-retest.md`. Owner card 2026-12-20,
"Preregistered re-test first".

The §4a test (`docs/audits/2026-06-13-reeb-phase-qbessel-identification.md`) asks whether the
physical Wenzl-weighted bar-odd tower W_k(q0) = sum_lambda y_lambda(q0) coeff_{lambda,k} is a
Jacobi–Anger row W_k ∝ J_k(x) at one x. PR #16461 restated the (2,1) character difference for
the canonical alternating-core words, whose bar-odd coefficients are
{1: 10, 3: -17/2, 5: 6, 7: -7/2, 9: 1}. This probe recomputes them exactly, then runs the two
preregistered readings with x solved from W_3/W_1 only:

  R1  classical Bessel J_k(x);
  R2  Hahn–Exton q-Bessel J_k(x; p) (Gasper–Rahman normalisation) at base p = q0^-2.

A reading passes only if every over-determined residual (orders 5, 7, 9) is below 1 % at both
anchors and the two roots differ by less than 1 %. Nothing is fitted, nothing is wired, and no
measured value enters any statement; q0 is the substrate anchor from qou_substrate.constants.
"""
from __future__ import annotations

import sys
from fractions import Fraction as Fr
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import _path_bridge  # noqa: E402, F401
import pathlib as _qou_pl  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in sys.path:
            sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break

import sympy as sp  # noqa: E402
from mpmath import mp, mpf, besselj, findroot  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
from hoefsmit_symbolic import chi_lambda_symbolic, Q  # noqa: E402
from canonical_braid_crossings import atom_canonical_crossings  # noqa: E402
from wedderburn_jones_markov import y_lambda_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from qou_substrate.constants import q_at, q_muon_at  # noqa: E402

set_compute_dps()

PREREG_TABLE = {
    (3,): {3: Fr(-1, 4), 5: Fr(-1, 4)},
    (2, 1): {1: Fr(10), 3: Fr(-17, 2), 5: Fr(6), 7: Fr(-7, 2), 9: Fr(1)},
    (1, 1, 1): {3: Fr(-1, 4), 5: Fr(-1, 4)},
}
ORDERS = (1, 3, 5, 7, 9)
GATE = mpf("0.01")


def bar_odd(lam):
    """Exact sinh(k eta) coefficients a_k - a_{-k} of chi_lam(beta_n - beta_p), current word."""
    bp = atom_canonical_crossings(1, 0, include_inter=False)
    bn = atom_canonical_crossings(0, 1, include_inter=False)
    e = sp.cancel(sp.together(chi_lambda_symbolic(lam, bn) - chi_lambda_symbolic(lam, bp)))
    num, den = sp.fraction(e)
    dp = sp.Poly(sp.expand(den), Q)
    assert len(dp.monoms()) == 1, den
    md, cd = dp.monoms()[0][0], dp.coeffs()[0]
    c = {m[0] - md: sp.Rational(v) / cd for m, v in zip(sp.Poly(sp.expand(num), Q).monoms(),
                                                       sp.Poly(sp.expand(num), Q).coeffs())}
    out = {}
    for k in sorted({abs(k) for k in c if k != 0}):
        v = c.get(k, 0) - c.get(-k, 0)
        if v != 0:
            out[k] = Fr(int(sp.numer(v)), int(sp.denom(v)))
    return out


def physical_W(q, table):
    y = {tuple(k): mpf(str(v)) for k, v in y_lambda_at(3, q).items()}
    W = {k: mpf(0) for k in ORDERS}
    for lam, co in table.items():
        for k, v in co.items():
            W[k] += y[lam] * mpf(v.numerator) / mpf(v.denominator)
    return W


def qpoch(a, p, n=None):
    """(a; p)_n, or (a; p)_inf when n is None (|p| < 1)."""
    r, t, k = mpf(1), a, 0
    while True:
        if n is not None and k >= n:
            return r
        f = 1 - t
        r *= f
        t *= p
        k += 1
        if n is None and abs(t) < mpf(10) ** (-mp.dps - 5):
            return r


def hahn_exton(nu, x, p):
    """Hahn–Exton q-Bessel J_nu(x; p), Gasper–Rahman normalisation, |p| < 1."""
    pref = x ** nu * qpoch(p ** (nu + 1), p) / qpoch(p, p)
    s, k = mpf(0), 0
    while True:
        t = (-1) ** k * p ** (mpf(k * (k - 1)) / 2) \
            / (qpoch(p, p, k) * qpoch(p ** (nu + 1), p, k)) * (p * x * x) ** k
        s += t
        if k > 8 and abs(t) < mpf(10) ** (-mp.dps - 5) * max(abs(s), mpf(1)):
            break
        k += 1
        if k > 4000:
            raise RuntimeError("Hahn–Exton series did not converge")
    return pref * s


def smallest_root(J, r31, xmax=60, step=mpf("0.05")):
    """Smallest positive x with J(3,x) - r31*J(1,x) = 0 (no poles), by scan and refine."""
    f = lambda x: J(3, x) - r31 * J(1, x)  # noqa: E731
    a, fa = step, f(step)
    while a < xmax:
        b = a + step
        fb = f(b)
        if fa == 0:
            return a
        if fa * fb < 0:
            return findroot(f, (a, b), solver="anderson")
        a, fa = b, fb
    return None


def run_reading(name, J, W):
    r31 = W[3] / W[1]
    x = smallest_root(J, r31)
    if x is None:
        return {"reading": name, "x": None, "residuals": None, "max_residual": None}
    res = {}
    for k in (5, 7, 9):
        pred = J(k, x) / J(1, x)
        act = W[k] / W[1]
        res[k] = abs(pred - act) / abs(act)
    return {"reading": name, "x": x, "residuals": res, "max_residual": max(res.values())}


def main() -> int:
    ok_table = True
    computed = {}
    for lam in PREREG_TABLE:
        computed[lam] = bar_odd(lam)
        ok_table &= computed[lam] == PREREG_TABLE[lam]
        print(f"  bar-odd {lam}: {dict((k, str(v)) for k, v in computed[lam].items())}")
    if not ok_table:
        print("  recomputed bar-odd table differs from the preregistered one; stopping.")
        return 1

    anchors = {"proton": mpf(str(q_at())), "muon": mpf(str(q_muon_at()))}
    results = {"R1": {}, "R2": {}}
    signs_alternate = {}
    for label, q in anchors.items():
        W = physical_W(q, PREREG_TABLE)
        signs_alternate[label] = all(W[ORDERS[i]] * W[ORDERS[i + 1]] < 0 for i in range(4))
        p = q ** -2
        results["R1"][label] = run_reading("R1", lambda n, x: besselj(n, x), W)
        results["R2"][label] = run_reading("R2", lambda n, x, p=p: hahn_exton(n, x, p), W)
        results["R1"][label]["W"] = W
        results["R2"][label]["W"] = W

    verdict = {}
    for r in ("R1", "R2"):
        a, b = results[r]["proton"], results[r]["muon"]
        if a["x"] is None or b["x"] is None:
            verdict[r] = ("FAIL", "no positive root at one anchor", None)
            continue
        swing = abs(a["x"] - b["x"]) / abs(a["x"])
        passed = a["max_residual"] < GATE and b["max_residual"] < GATE and swing < GATE
        verdict[r] = ("PASS" if passed else "FAIL",
                      f"max residual proton {mp.nstr(a['max_residual'], 6)}, "
                      f"muon {mp.nstr(b['max_residual'], 6)}; x swing {mp.nstr(swing, 6)}", swing)

    for r in ("R1", "R2"):
        for label in anchors:
            d = results[r][label]
            xs = mp.nstr(d["x"], 12) if d["x"] is not None else "none"
            rs = ({k: mp.nstr(v, 6) for k, v in d["residuals"].items()}
                  if d["residuals"] else None)
            print(f"  {r} {label:6s} x={xs} residuals={rs}")
        print(f"  {r}: {verdict[r][0]} ({verdict[r][1]})")
    print(f"  P3 signs alternate: {signs_alternate}")

    w = WitnessBuilder("qbeta-21-current-word-retest", engine="mpmath")
    w.set_description(
        "EXPLORATORY, preregistered (docs/preregistrations/2026-12-20-qbeta-21-current-word-"
        "retest.md). The §4a single-x Jacobi–Anger tower test on the current (alternating-core) "
        "braid word, orders 1..9, physical Wenzl weights, both anchors. R1 classical Bessel, R2 "
        "Hahn–Exton q-Bessel at base q0^-2. Pass = every over-determined residual < 1% at both "
        "anchors and root swing < 1%. Nothing fitted, nothing wired.")
    w.add_parameter("preregistration", "docs/preregistrations/2026-12-20-qbeta-21-current-word-retest.md")
    w.add_parameter("gate", "0.01")
    w.add_data("bar_odd_coefficients", {str(list(l)): {str(k): str(v) for k, v in c.items()}
                                        for l, c in computed.items()})
    for r in ("R1", "R2"):
        w.add_data(r, {label: {
            "q": mp.nstr(anchors[label], 30),
            "W": {str(k): mp.nstr(v, 20) for k, v in results[r][label]["W"].items()},
            "x": mp.nstr(results[r][label]["x"], 20) if results[r][label]["x"] is not None else None,
            "residuals": ({str(k): mp.nstr(v, 12) for k, v in results[r][label]["residuals"].items()}
                          if results[r][label]["residuals"] else None),
        } for label in anchors})
        w.add_data(r + "_verdict", {"verdict": verdict[r][0], "detail": verdict[r][1]})
    w.add_data("P3_signs_alternate", signs_alternate)
    w.add_assertion("bar_odd_table_matches_preregistration", str(ok_table), "True")
    w.add_assertion("P1_R1_fails", str(verdict["R1"][0] == "FAIL"), "True")
    w.add_assertion("P2_R2_fails", str(verdict["R2"][0] == "FAIL"), "True")
    w.add_assertion("P3_signs_alternate_both_anchors", str(all(signs_alternate.values())), "True")
    w.save()
    print("  witness written; predictions P1, P2, P3:",
          verdict["R1"][0] == "FAIL", verdict["R2"][0] == "FAIL", all(signs_alternate.values()))
    return 0


if __name__ == "__main__":
    sys.exit(main())
