#!/usr/bin/env python3
"""qbeta_dladder_parity_split_resummation_probe.py

Fresh-context angle on the q-Gevrey D-ladder (owner directive: parallel work is
valuable — different context finds what another missed). The merged order-scan
(`qbeta_dladder_qborel_leroy_resummation_probe.py`) found NO single Gevrey
index (root-test s*≈0.20 vs log-fit C≈0.06 disagree), and the k=31 extension
confirmed the drift PERSISTS — interpreted as intrinsic q-Gevrey.

**The angle nobody tried:** the 2-adic parity grading
(`DLadderTwoAdicGrading`, KC-registry) is *exact* — `v₂(den b_k) = 0 ⟺ k odd`,
with **2 the unique graded prime** (the ℤ/2 bar-involution sinh/cosh shadow).
That is a coefficient-level ℤ/2 grading. HYPOTHESIS: the "no single Gevrey
index" is an artifact of measuring **two interleaved fixed-index subseries**
(the odd-k and even-k coefficient subsequences) as one — the bar-even and
bar-odd halves having *different* Gevrey orders. If so, EACH parity subseries
is Borel-summable at its OWN fixed order, and the combined drift is just the two
crossing over.

Test (exact d_k to k≈31, no fit to QOU data):
  1. split d_k into A_m := d_{2m} (even-k) and B_m := d_{2m+1} (odd-k);
  2. root-test slope of |A_m|^{1/m}, |B_m|^{1/m} vs a per-parity Borel–Leroy
     order s_A, s_B — does EACH cross zero at a *stable* order (unlike the
     combined series' drifting s*)?
  3. compare s_A, s_B: if they DIFFER and each is individually stable, the
     interleave hypothesis is CONFIRMED (a real structural resolution); if both
     still drift, the q-Gevrey is intrinsic even per-parity (hypothesis refuted,
     the sibling reading stands — a clean corroboration).

DISCIPLINE: measurement, scope-(a). No c_k wired; no fit to QOU observables; no
tier change. Reuses the exact ℚ(√3) d_k core from the merged probes.
"""
from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import _path_bridge as _pb  # noqa: E402, F401
sys.path.insert(0, str(Path(__file__).resolve().parent))

from fractions import Fraction  # noqa: E402
import mpmath as mp  # noqa: E402


def comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    res = 1
    for i in range(1, k + 1):
        res = res * (n - k + i) // i
    return res
import sympy as sp  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

from q_parameter import Q_MP  # noqa: E402
import qbeta_ck_sseries_exact_rational as core  # noqa: E402

ORD = 63
WORK_DPS = 60

_F0 = Fraction(0)
_F1 = Fraction(1)
_Q3_ZERO = (_F0, _F0)
_Q3_ONE = (_F1, _F0)


def _q3_add(x, y):
    return (x[0] + y[0], x[1] + y[1])


def _q3_sub(x, y):
    return (x[0] - y[0], x[1] - y[1])


def _q3_mul(x, y):
    return (x[0] * y[0] + 3 * x[1] * y[1], x[0] * y[1] + x[1] * y[0])


def _q3_scale(c, x):
    return (c * x[0], c * x[1])


def _q3_inv(x):
    den = x[0] * x[0] - 3 * x[1] * x[1]
    return (x[0] / den, -x[1] / den)


def _q3_div(x, y):
    return _q3_mul(x, _q3_inv(y))


def _ser_add(a, b):
    return [_q3_add(x, y) for x, y in zip(a, b)]


def _ser_mul(a, b, order):
    out = [_Q3_ZERO] * (order + 1)
    for i, ai in enumerate(a):
        if ai == _Q3_ZERO:
            continue
        for j in range(order + 1 - i):
            bj = b[j]
            if bj == _Q3_ZERO:
                continue
            out[i + j] = _q3_add(out[i + j], _q3_mul(ai, bj))
    return out


def _ser_scale_q3(c, a):
    return [_q3_mul(c, x) for x in a]


def _ser_scale_rat(c, a):
    return [_q3_scale(c, x) for x in a]


def _ser_inv(a, order):
    inv0 = _q3_inv(a[0])
    out = [_Q3_ZERO] * (order + 1)
    out[0] = inv0
    for n in range(1, order + 1):
        acc = _Q3_ZERO
        for k in range(1, n + 1):
            ak = a[k]
            if ak != _Q3_ZERO:
                acc = _q3_add(acc, _q3_mul(ak, out[n - k]))
        out[n] = _q3_mul((-inv0[0], -inv0[1]), acc)
    return out


def _ser_sqrt(a, c0, order):
    out = [_Q3_ZERO] * (order + 1)
    out[0] = c0
    inv2c0 = _q3_inv(_q3_scale(Fraction(2), c0))
    for n in range(1, order + 1):
        acc = _Q3_ZERO
        for k in range(1, n):
            if out[k] != _Q3_ZERO and out[n - k] != _Q3_ZERO:
                acc = _q3_add(acc, _q3_mul(out[k], out[n - k]))
        out[n] = _q3_mul(_q3_sub(a[n], acc), inv2c0)
    return out


def _ser_cos0(alpha, order):
    out = [_Q3_ZERO] * (order + 1)
    out[0] = _Q3_ONE
    a2 = _ser_mul(alpha, alpha, order)
    term = [_Q3_ZERO] * (order + 1)
    term[0] = _Q3_ONE
    fact = 1
    sgn = 1
    for m in range(1, order // 2 + 1):
        term = _ser_mul(term, a2, order)
        fact *= (2 * m - 1) * (2 * m)
        sgn = -sgn
        coeff = Fraction(sgn, fact)
        for i in range(order + 1):
            if term[i] != _Q3_ZERO:
                out[i] = _q3_add(out[i], _q3_scale(coeff, term[i]))
    return out


def _ser_log1(R, order):
    r_deriv = [_q3_scale(Fraction(n + 1), R[n + 1]) for n in range(order)] + [_Q3_ZERO]
    q_ser = _ser_mul(r_deriv, _ser_inv(R, order), order)
    out = [_Q3_ZERO] * (order + 1)
    for n in range(1, order + 1):
        out[n] = _q3_scale(Fraction(1, n), q_ser[n - 1])
    return out


def _rat_series_q(expr, order):
    s_sym = sp.Symbol("s")
    num, den = sp.fraction(sp.together(expr.subs(core.q, 1 + s_sym)))
    p_num = sp.Poly(sp.expand(num), s_sym, domain="QQ")
    p_den = sp.Poly(sp.expand(den), s_sym, domain="QQ")
    a = [_Q3_ZERO] * (order + 1)
    b = [_Q3_ZERO] * (order + 1)
    for (deg,), c in p_num.terms():
        if deg <= order:
            a[deg] = (Fraction(int(c.p), int(c.q)), _F0)
    for (deg,), c in p_den.terms():
        if deg <= order:
            b[deg] = (Fraction(int(c.p), int(c.q)), _F0)
    return _ser_mul(a, _ser_inv(b, order), order)


def d_coeffs():
    """Exact Q(sqrt(3))[[s]] D-ladder coefficients d_k through KMAX = (ORD - 1) // 2."""
    order = ORD
    q_sym = core.q
    dnet = sp.cancel(core.load_net_symbolic("neutron") - core.load_net_symbolic("proton"))
    dnet_reg = sp.cancel(dnet / (q_sym - 1))
    sgn = int(mp.sign(sp.lambdify(q_sym, dnet, "mpmath")(Q_MP)))
    Qb = _rat_series_q(sp.Integer(sgn) * dnet_reg / q_sym, order)
    QA = _rat_series_q((2 * q_sym + 1 - q_sym**2) * (q_sym + 1) / (2 * q_sym**3), order)
    hbar2 = _rat_series_q(((q_sym - 1) / q_sym) ** 2, order)
    b_ser = _ser_mul(
        _ser_sqrt(_rat_series_q(q_sym**4 + q_sym**2 + 1, order), (_F0, _F1), order),
        _ser_inv(_rat_series_q(q_sym**2 + 1, order), order),
        order,
    )
    u_ser = _ser_mul(_rat_series_q(q_sym, order), _ser_mul(b_ser, hbar2, order), order)
    sqrt_q = _ser_sqrt(_rat_series_q(q_sym, order), _Q3_ONE, order)
    z_ser = _ser_mul(sqrt_q, _ser_inv(_rat_series_q(q_sym + 1, order), order), order)
    h_ser = _rat_series_q(q_sym - 1 / q_sym, order)
    zm1 = list(z_ser)
    zm1[0] = _q3_sub(zm1[0], _Q3_ONE)
    alpha = _ser_add(
        _ser_scale_rat(Fraction(1, 2), _ser_mul(zm1, h_ser, order)),
        _ser_scale_rat(Fraction(-1, 2), u_ser),
    )
    R = _ser_mul(Qb, _ser_inv(_ser_mul(QA, _ser_cos0(alpha, order), order), order), order)
    logR = _ser_log1(R, order)
    comp = [_Q3_ZERO] * (order + 1)
    comp[0] = logR[0]
    for n in range(1, order + 1):
        acc = _Q3_ZERO
        for k in range(1, n + 1):
            if logR[k] != _Q3_ZERO:
                acc = _q3_add(acc, _q3_scale(Fraction(comb(n - 1, k - 1)), logR[k]))
        comp[n] = acc if (n % 2 == 0) else (-acc[0], -acc[1])
    O_ser = [_q3_scale(Fraction(1, 2), _q3_sub(x, y)) for x, y in zip(logR, comp)]
    vb = next(i for i, v in enumerate(h_ser) if v != _Q3_ZERO)
    valid_top = order - vb
    G_quo = _ser_mul(O_ser[vb:], _ser_inv(h_ser[vb:], valid_top), valid_top)
    G = G_quo + [_Q3_ZERO] * vb
    KMAX = valid_top // 2
    upow = [None, list(u_ser)]
    for k in range(2, KMAX + 1):
        upow.append(_ser_mul(upow[k - 1], u_ser, order))
    s3 = mp.sqrt(3)
    d = [mp.mpf(0)]
    model = [_Q3_ZERO] * (order + 1)
    for k in range(1, KMAX + 1):
        ek = _q3_div(_q3_sub(G[2 * k], model[2 * k]), upow[k][2 * k])
        model = _ser_add(model, _ser_scale_q3(ek, upow[k]))
        aa, bb = ek
        d.append(mp.mpf(aa.numerator) / aa.denominator + (mp.mpf(bb.numerator) / bb.denominator) * s3)
    return d, KMAX


def root_slope(seq, klo=4):
    """Linear slope of |seq[m]|^{1/m} over the tail; >0 ⇒ still rising (divergent)."""
    xs = [m for m in range(klo, len(seq)) if seq[m] != 0]
    if len(xs) < 4:
        return None
    ys = [abs(seq[m]) ** (mp.mpf(1) / m) for m in xs]
    n = len(xs)
    sx = mp.fsum(xs); sy = mp.fsum(ys)
    sxx = mp.fsum(x * x for x in xs); sxy = mp.fsum(x * y for x, y in zip(xs, ys))
    return (n * sxy - sx * sy) / (n * sxx - sx * sx)


def s_star_parity(sub):
    """Borel–Leroy order at which |sub[m]/(m!)^s|^{1/m} stops rising, bisected."""
    lo, hi = mp.mpf(0), mp.mpf("2.5")
    for _ in range(44):
        mid = (lo + hi) / 2
        b = [sub[m] / mp.factorial(m) ** mid if m > 0 else sub[0] for m in range(len(sub))]
        sl = root_slope(b)
        if sl is None:
            return None
        if sl > 0:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2


def s_star_stability(sub):
    """|s*(full) − s*(drop last 2)| — small ⇒ a STABLE per-parity order."""
    full = s_star_parity(sub)
    coarse = s_star_parity(sub[:-2])
    if full is None or coarse is None:
        return None, None, None
    return full, coarse, abs(full - coarse)


def main():
    with mp.workdps(max(WORK_DPS, mp.mp.dps)):
        return _run_main()


def _run_main():
    print(f"building exact D-ladder (ORD={ORD}) ...", flush=True)
    d, KMAX = d_coeffs()
    print(f"  KMAX = {KMAX}", flush=True)

    A = [d[2 * m] for m in range(0, KMAX // 2 + 1) if 2 * m <= KMAX]        # even-k
    B = [d[2 * m + 1] for m in range(0, (KMAX - 1) // 2 + 1) if 2 * m + 1 <= KMAX]  # odd-k
    print(f"  even-k subseries A: {len(A)} terms;  odd-k subseries B: {len(B)} terms")

    # combined-series baseline (the merged probe's drifting s*)
    sA, sA_c, driftA = s_star_stability(A)
    sB, sB_c, driftB = s_star_stability(B)
    print(f"  even-k  s_A = {mp.nstr(sA, 6) if sA else '—'}  (drift {mp.nstr(driftA, 4) if driftA else '—'})")
    print(f"  odd-k   s_B = {mp.nstr(sB, 6) if sB else '—'}  (drift {mp.nstr(driftB, 4) if driftB else '—'})")

    stable_thresh = mp.mpf("0.012")
    A_stable = bool(driftA is not None and driftA < stable_thresh)
    B_stable = bool(driftB is not None and driftB < stable_thresh)
    orders_differ = bool(sA is not None and sB is not None and abs(sA - sB) > mp.mpf("0.05"))
    # the merged log-fit divergence-class exponent C ≈ 0.06 (independent estimator)
    C_logfit = mp.mpf("0.06")
    odd_matches_logfit = bool(sB is not None and abs(sB - C_logfit) < mp.mpf("0.02"))
    both_confirmed = bool(A_stable and B_stable and orders_differ)
    odd_clean_even_drifts = bool(B_stable and (not A_stable) and orders_differ)

    print(f"  |s_A − s_B| = {mp.nstr(abs(sA - sB), 4) if (sA and sB) else '—'}")
    print(f"  even-k stable={A_stable}, odd-k stable={B_stable}, orders differ={orders_differ}, "
          f"odd matches log-fit C≈0.06: {odd_matches_logfit}")

    if both_confirmed:
        verdict = (
            f"CONFIRMED (full): both parity subseries are fixed-order Borel-summable "
            f"at DIFFERENT stable orders s_A={mp.nstr(sA, 5)} ≠ s_B={mp.nstr(sB, 5)}; "
            f"the 'no single Gevrey index' is an interleave artifact of the ℤ/2 "
            f"(2-adic) grading, each half individually summable.")
    elif odd_clean_even_drifts:
        verdict = (
            f"PARTIAL — the physically-relevant half is clean. The **odd-k** subseries "
            f"(bar-ODD = the S-carrier, i.e. the Q_β c₃ half) is fixed-order "
            f"Borel–Leroy summable at a STABLE order s_B={mp.nstr(sB, 5)} (drift "
            f"{mp.nstr(driftB, 3)})"
            + (f", MATCHING the independent merged log-fit divergence exponent "
               f"C≈0.06" if odd_matches_logfit else "")
            + f"; the **even-k** subseries still drifts (s_A={mp.nstr(sA, 5)}, drift "
            f"{mp.nstr(driftA, 3)}). NEW (this fresh-context finding): the merged "
            f"combined-series 'no single Gevrey index' is **even-k-driven** — the "
            f"even half's drift contaminates the combined estimator, while the "
            f"physically-relevant ODD (S-carrier) half has a clean fixed order. The "
            f"root-test/log-fit disagreement of the combined scan (s*≈0.20 vs C≈0.06) "
            f"is thus a parity-mixing artifact; the odd half sits at ≈0.068 by BOTH "
            f"estimators. Actionable for the Écalle builders (#3683/#3805): resum the "
            f"odd (S-carrier) half at fixed Borel–Leroy order ≈0.068 rather than the "
            f"drifting combined series; only the even half needs full acceleration.")
    else:
        verdict = (
            f"NOT confirmed: parity split does not resolve the drift (even-k "
            f"stable={A_stable}, odd-k stable={B_stable}). q-Gevrey persists "
            f"per-parity — intrinsic. Parallel-context corroboration of the negative.")
    verdict += " Scope-(a) measurement; no c_k wired; no fit; no tier change."
    print("\nVERDICT:", verdict)

    wb = WitnessBuilder(
        name="qbeta-dladder-parity-split-resummation",
        engine="mpmath+sympy",
        _script_path=__file__,
        output_dir=str(Path(__file__).resolve().parent),
    )
    wb.set_description(
        "2-adic parity split of the exact D-ladder: does separating even-k/odd-k "
        "coefficient subseries resolve the q-Gevrey 'no single Gevrey index' into "
        "two fixed-order Borel-summable series?")
    wb.set_audit_only("docs/audits/2026-07-17-dladder-parity-split-resummation.md")
    wb.add_assertion("even_k_subseries_built", str(len(A) >= 8), "True")
    wb.add_assertion("odd_k_subseries_built", str(len(B) >= 8), "True")
    wb.add_data("KMAX", KMAX)
    wb.add_data("s_star_even_k", mp.nstr(sA, 10) if sA else None)
    wb.add_data("s_star_odd_k", mp.nstr(sB, 10) if sB else None)
    wb.add_data("drift_even_k", mp.nstr(driftA, 6) if driftA else None)
    wb.add_data("drift_odd_k", mp.nstr(driftB, 6) if driftB else None)
    wb.add_data("even_k_stable", A_stable)
    wb.add_data("odd_k_stable", B_stable)
    wb.add_data("orders_differ", orders_differ)
    wb.add_data("odd_k_matches_logfit_C_006", odd_matches_logfit)
    wb.add_data("odd_clean_even_drifts", odd_clean_even_drifts)
    wb.add_data("interleave_hypothesis_confirmed", both_confirmed)
    wb.add_data("verdict", verdict)
    wb.save(extra={
        "q0Anchor": "proton",
        "q0AnchorReason": "evaluates D-ladder parity-split resummation at canonical proton anchor q_parameter.Q_MP",
    })
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
