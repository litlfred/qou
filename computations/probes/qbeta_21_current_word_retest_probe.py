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


def factorial(n: int) -> int:
    res = 1
    for i in range(2, n + 1):
        res *= i
    return res

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import _path_bridge  # noqa: E402, F401
import pathlib as _qou_pl  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in sys.path:
            sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break

import sympy as sp  # noqa: E402

from hoefsmit_symbolic import chi_lambda_symbolic, Q  # noqa: E402
from canonical_braid_crossings import atom_canonical_crossings  # noqa: E402
from wedderburn_jones_markov import y_lambda_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from qou_substrate.constants import q_at, q_muon_at  # noqa: E402

# Exact arithmetic throughout: every number below is a Fraction or a rational interval
# [lo, hi] with a proved enclosure. Interval endpoints are rounded OUTWARD to multiples of
# 2^-GRID_BITS, which keeps numerators bounded and never shrinks an enclosure.
PREREG_TABLE = {
    (3,): {3: Fr(-1, 4), 5: Fr(-1, 4)},
    (2, 1): {1: Fr(10), 3: Fr(-17, 2), 5: Fr(6), 7: Fr(-7, 2), 9: Fr(1)},
    (1, 1, 1): {3: Fr(-1, 4), 5: Fr(-1, 4)},
}
ORDERS = (1, 3, 5, 7, 9)
GATE = Fr(1, 100)
GRID_BITS = 256
TAIL_TOL = Fr(1, 2 ** 220)      # series stopped once the proved tail is below this
ROOT_WIDTH = Fr(1, 10 ** 40)    # final width of the isolating interval for x
SCAN_STEP = Fr(1, 20)
SCAN_MAX = Fr(60)


def down(a: Fr) -> Fr:
    return Fr((a.numerator << GRID_BITS) // a.denominator, 1 << GRID_BITS)


def up(a: Fr) -> Fr:
    return -down(-a)


def iv(lo, hi=None):
    hi = lo if hi is None else hi
    return (down(lo), up(hi))


def iv_add(a, b):
    return (down(a[0] + b[0]), up(a[1] + b[1]))


def iv_sub(a, b):
    return (down(a[0] - b[1]), up(a[1] - b[0]))


def iv_mul(a, b):
    c = [a[0] * b[0], a[0] * b[1], a[1] * b[0], a[1] * b[1]]
    return (down(min(c)), up(max(c)))


def iv_div(a, b):
    assert b[0] > 0 or b[1] < 0, "division by an interval containing 0"
    return iv_mul(a, (down(1 / b[1]), up(1 / b[0])))


def iv_abs(a):
    if a[0] >= 0:
        return a
    if a[1] <= 0:
        return (-a[1], -a[0])
    return (Fr(0), max(-a[0], a[1]))


def series_iv(t0, step, ratio_bound):
    """Enclose sum_{k>=0} t_k with t_{k+1} = t_k * step(k), all as rational intervals.
    `ratio_bound(k)` is a rational upper bound on |t_{j+1}/t_j| for every j >= k, and is
    non-increasing in k; once it is <= 1/2 the tail after t_k is at most 2|t_{k+1}|."""
    s, t, k = (Fr(0), Fr(0)), t0, 0
    while True:
        s = iv_add(s, t)
        t = iv_mul(t, step(k))
        mag = max(abs(t[0]), abs(t[1]))
        if ratio_bound(k + 1) <= Fr(1, 2) and 2 * mag < TAIL_TOL:
            return iv_add(s, (-2 * mag, 2 * mag))
        k += 1
        if k > 5000:
            raise RuntimeError("series enclosure did not close")


def bessel_iv(n: int, x: Fr):
    """Classical J_n(x) = sum_k (-1)^k (x/2)^(2k+n) / (k! (k+n)!), x > 0 rational."""
    h = x / 2
    t0 = iv(h ** n / factorial(n))
    def step(k):
        return iv(-h * h / ((k + 1) * (k + 1 + n)))
    def rb(k):
        return h * h / ((k + 1) * (k + 1 + n))
    return series_iv(t0, step, rb)


def hahn_exton_iv(n: int, x: Fr, p_iv):
    """Hahn–Exton J_n(x; p), Gasper–Rahman normalisation, 0 < p < 1, integer n >= 0, with p
    given as a rational interval. (p^(n+1); p)_inf / (p; p)_inf = 1 / (p; p)_n exactly, so
    J_n(x; p) = x^n / (p; p)_n * sum_k t_k, t_0 = 1,
    t_{k+1} / t_k = -p^k * p x^2 / ((1 - p^(k+1)) (1 - p^(n+k+1)))."""
    one = (Fr(1), Fr(1))
    pp = one
    for j in range(1, n + 1):  # (p; p)_n
        pj = one
        for _ in range(j):
            pj = iv_mul(pj, p_iv)
        pp = iv_mul(pp, iv_sub(one, pj))
    pre = iv_div(iv(x ** n), pp)
    xx = iv(x * x)
    pows = [one]
    def pw(m):
        while len(pows) <= m:
            pows.append(iv_mul(pows[-1], p_iv))
        return pows[m]
    def step(k):
        num = iv_mul(iv_mul(pw(k + 1), xx), (Fr(-1), Fr(-1)))
        den = iv_mul(iv_sub(one, pw(k + 1)), iv_sub(one, pw(n + k + 1)))
        return iv_div(num, den)
    p_hi = p_iv[1]
    c = up(x * x / (1 - p_hi) ** 2)
    def rb(k):
        r = c
        for _ in range(k + 1):
            r = up(r * p_hi)
        return r
    return iv_mul(pre, series_iv(one, step, rb))


def bar_odd(lam):
    """Exact sinh(k eta) coefficients a_k - a_{-k} of chi_lam(beta_n - beta_p), current word."""
    bp = atom_canonical_crossings(1, 0, include_inter=False)
    bn = atom_canonical_crossings(0, 1, include_inter=False)
    e = sp.cancel(sp.together(chi_lambda_symbolic(lam, bn) - chi_lambda_symbolic(lam, bp)))
    num, den = sp.fraction(e)
    dp = sp.Poly(sp.expand(den), Q)
    assert len(dp.monoms()) == 1, den
    md, cd = dp.monoms()[0][0], dp.coeffs()[0]
    npoly = sp.Poly(sp.expand(num), Q)
    c = {m[0] - md: sp.Rational(v) / cd for m, v in zip(npoly.monoms(), npoly.coeffs())}
    out = {}
    for k in sorted({abs(k) for k in c if k != 0}):
        v = c.get(k, 0) - c.get(-k, 0)
        if v != 0:
            out[k] = Fr(int(sp.numer(v)), int(sp.denom(v)))
    return out


def physical_W(q: Fr, table):
    """W_k = sum_lambda y_lambda(q) coeff_{lambda,k}, exact rationals (convention D)."""
    y = {tuple(k): Fr(int(sp.numer(v)), int(sp.denom(v)))
         for k, v in y_lambda_at(3, q, exact=True).items()}
    W = {k: Fr(0) for k in ORDERS}
    for lam, co in table.items():
        for k, v in co.items():
            W[k] += y[lam] * v
    return W


def sign_of(a):
    return 1 if a[0] > 0 else (-1 if a[1] < 0 else 0)


def isolate_smallest_root(J, r31: Fr):
    """Smallest positive x with f(x) = J(3,x) - r31 J(1,x) = 0, as a rational interval of
    width <= ROOT_WIDTH, found by the preregistered scan (step 1/20 from 1/20) with every
    sign certified by interval arithmetic, then halved with certified signs."""
    f = lambda x: iv_sub(J(3, x), iv_mul(iv(r31), J(1, x)))  # noqa: E731
    a = SCAN_STEP
    sa = sign_of(f(a))
    assert sa != 0, "sign at the first scan point not certified"
    while a < SCAN_MAX:
        b = a + SCAN_STEP
        sb = sign_of(f(b))
        assert sb != 0, f"sign at scan point {b} not certified"
        if sa * sb < 0:
            while b - a > ROOT_WIDTH:
                m = (a + b) / 2
                sm = sign_of(f(m))
                if sm == 0:
                    break  # enclosure no longer separates the sign; [a, b] is the cut
                if sm == sa:
                    a = m
                else:
                    b = m
            return (a, b)
        a, sa = b, sb
    return None


def dec(a: Fr, digits: int = 12) -> str:
    """Decimal string of a rational, rounded toward zero, `digits` significant digits."""
    if a == 0:
        return "0"
    neg, a = a < 0, abs(a)
    e = 0
    while a >= 10:
        a /= 10
        e += 1
    while a < 1:
        a *= 10
        e -= 1
    m = int(a * 10 ** (digits - 1))
    s = str(m)
    s = s[0] + "." + s[1:]
    return ("-" if neg else "") + s + (f"e{e}" if e else "")


def run_reading(name, J, W):
    r31 = W[3] / W[1]
    cut = isolate_smallest_root(J, r31)
    if cut is None:
        return {"reading": name, "x": None, "residuals": None, "max_residual_lo": None}
    res = {}
    for k in (5, 7, 9):
        act = W[k] / W[1]
        lo_all, hi_all = None, None
        for x in cut:  # enclose at both ends of the isolating interval
            pred = iv_div(J(k, x), J(1, x))
            r = iv_div(iv_abs(iv_sub(pred, iv(act))), iv(abs(act)))
            lo_all = r[0] if lo_all is None else min(lo_all, r[0])
            hi_all = r[1] if hi_all is None else max(hi_all, r[1])
        res[k] = (lo_all, hi_all)
    return {"reading": name, "x": cut, "residuals": res,
            "max_residual_lo": max(r[0] for r in res.values())}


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

    # The anchors enter as the exact rationals given by their stated decimal digits.
    anchors = {"proton": Fr(str(q_at())), "muon": Fr(str(q_muon_at()))}
    results = {"R1": {}, "R2": {}}
    signs_alternate = {}
    Ws = {}
    for label, q in anchors.items():
        W = physical_W(q, PREREG_TABLE)
        Ws[label] = W
        signs_alternate[label] = all(W[ORDERS[i]] * W[ORDERS[i + 1]] < 0 for i in range(4))
        p = iv(1 / (q * q))
        results["R1"][label] = run_reading("R1", bessel_iv, W)
        results["R2"][label] = run_reading("R2", lambda n, x, p=p: hahn_exton_iv(n, x, p), W)

    verdict = {}
    for r in ("R1", "R2"):
        a, b = results[r]["proton"], results[r]["muon"]
        if a["x"] is None or b["x"] is None:
            verdict[r] = ("FAIL", "no positive root at one anchor")
            continue
        # A reading FAILS for certain when some residual's lower bound is >= the gate.
        fails = a["max_residual_lo"] >= GATE or b["max_residual_lo"] >= GATE
        swing_hi = (max(a["x"][1], b["x"][1]) - min(a["x"][0], b["x"][0])) / a["x"][0]
        verdict[r] = ("FAIL" if fails else "NOT REFUTED",
                      f"max residual lower bound proton {dec(a['max_residual_lo'], 6)}, "
                      f"muon {dec(b['max_residual_lo'], 6)}; x swing at most {dec(swing_hi, 3)}")

    for r in ("R1", "R2"):
        for label in anchors:
            d = results[r][label]
            xs = f"[{dec(d['x'][0], 14)}, {dec(d['x'][1], 14)}]" if d["x"] else "none"
            rs = ({k: dec(v[0], 6) for k, v in d["residuals"].items()} if d["residuals"] else None)
            print(f"  {r} {label:6s} x in {xs} residual lower bounds={rs}")
        print(f"  {r}: {verdict[r][0]} ({verdict[r][1]})")
    print(f"  P3 signs alternate: {signs_alternate}")

    def cut_json(c):
        return None if c is None else {"lo": str(c[0]), "hi": str(c[1]),
                                       "lo_decimal": dec(c[0], 20), "hi_decimal": dec(c[1], 20)}

    w = WitnessBuilder("qbeta-21-current-word-retest", engine="python-fractions")
    w.set_description(
        "EXPLORATORY, preregistered (docs/preregistrations/2026-12-20-qbeta-21-current-word-"
        "retest.md). The §4a single-x Jacobi–Anger tower test on the current (alternating-core) "
        "braid word, orders 1..9, physical Wenzl weights, both anchors. R1 classical Bessel, R2 "
        "Hahn–Exton q-Bessel at base q0^-2. Exact: W_k are rationals, the root x is a rational "
        "isolating interval found with interval-certified signs, Bessel values are rational "
        "enclosures with proved series tails, and each residual is a rational interval. A "
        "reading fails when a residual's lower bound is at least 1%. Nothing fitted or wired.")
    w.add_parameter("preregistration", "docs/preregistrations/2026-12-20-qbeta-21-current-word-retest.md")
    w.add_parameter("gate", "1/100")
    w.add_parameter("root_isolation_width", str(ROOT_WIDTH))
    w.add_data("bar_odd_coefficients", {str(list(l)): {str(k): str(v) for k, v in c.items()}
                                        for l, c in computed.items()})
    for r in ("R1", "R2"):
        w.add_data(r, {label: {
            "q": str(anchors[label]),
            "W": {str(k): str(v) for k, v in Ws[label].items()},
            "x_cut": cut_json(results[r][label]["x"]),
            "residual_intervals": ({str(k): {"lo_decimal": dec(v[0], 12), "hi_decimal": dec(v[1], 12)}
                                    for k, v in results[r][label]["residuals"].items()}
                                   if results[r][label]["residuals"] else None),
        } for label in anchors})
        w.add_data(r + "_verdict", {"verdict": verdict[r][0], "detail": verdict[r][1]})
    w.add_data("P3_signs_alternate", signs_alternate)
    w.add_assertion("bar_odd_table_matches_preregistration", str(ok_table), "True")
    w.add_assertion("P1_R1_fails", str(verdict["R1"][0] == "FAIL"), "True")
    w.add_assertion("P2_R2_fails", str(verdict["R2"][0] == "FAIL"), "True")
    w.add_assertion("P3_signs_alternate_both_anchors", str(all(signs_alternate.values())), "True")
    w.save(extra={"q0Anchor": "comparison",  # q0 stamp (qou-3f7a)
                  "q0Values": {"proton": str(q_at()), "muon": str(q_muon_at())},
                  "q0AnchorReason": "evaluates every route at both the proton and the muon anchor and reports each"})
    print("  witness written; predictions P1, P2, P3:",
          verdict["R1"][0] == "FAIL", verdict["R2"][0] == "FAIL", all(signs_alternate.values()))
    return 0


if __name__ == "__main__":
    sys.exit(main())
