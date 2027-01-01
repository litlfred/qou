#!/usr/bin/env python3
"""
H₂O angle — GB-truncation INVERSE probe (owner: "explore the exact
GB-truncation fraction that lands on 104.5°").

The bracketing result (`h2o_angle_activeset_gb.py`): the leading weighting
gives 107.19°, the full L₊ quadratic on the lone gives 98.99° — observed
104.5° sits between. The open non-fitted question is whether the truncation
fraction that interpolates to 104.5° is a DERIVED constant of the framework
(a q-integer weight, a Markov weight, a Wedderburn weight) rather than a fit.

THE PROBE (inverse problem — solve, then COMPARE, never wire):
  Model:  w_H = tr_M(σ) = z,   w_L(f) = tr_M(e⁻) + f · tr_M(L₊)
                               = (h z² + z) + f · z² .
  1. Solve θ_VSEPR(f*) = 104.5° for f* by bisection (and the equivalent
     direct ratio r* = w_L/w_H with θ(r*) = 104.5°).
  2. Compare f* (and r*) against a battery of DERIVED candidates —
     q-integers ([2]_q, [3]_q and inverses), Markov data (z, z², h, hz),
     Wedderburn weights (W_SYM, W_STD), simple rationals (1/2, 1/3 — the
     benzene ½-shared-pair precedent) — and report % deviation, tiered:
     |dev| < 0.1% exact-class; < 1% near-match; < 5% weak; else no-match.
  3. Forward-evaluate the top structural candidates and report their angles.

DISCIPLINE. This is an inverse PROBE, not a wiring: nothing here feeds any
production weight. A near-match is reported as a tiered observation (per the
c_k tiered convention) for the selection question "which GB truncation order
is physically correct"; wiring would need a derivation of WHY that fraction
(e.g. the L₊ pair shared between the two lone-pair domains ⇒ ½, or a
[3]_q⁻¹ quantum-dimension normalisation), plus cross-anchor stability.
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

from decimal import Decimal
import sys
from pathlib import Path

import mpmath as mp

_HERE = Path(__file__).resolve().parent
_QOU_ROOT = next((_a for _a in Path(__file__).resolve().parents
                      if (_a / "tools" / "qou-substrate" / "python").is_dir()), _HERE.parents[1])
for _p in (str(_HERE),
           str(_QOU_ROOT / "tools" / "pyhecke" / "python"),
           str(_QOU_ROOT / "tools" / "qou-substrate" / "python")):
    if _p not in sys.path:
        sys.path.insert(0, _p)
import _path_bridge  # noqa: F401
from _precision import fmt, set_compute_dps  # noqa: E402

DPS = 85
set_compute_dps(DPS)

from vsepr_c2v_stationary import c2v_vsepr_stationary  # noqa: E402 — certified stationary point (Krawczyk cut)
from witness_base import WitnessBuilder
from pyhecke.gram import _nf_of_word_mp
from q_parameter import q_at

q0 = q_at(DPS)
qi = mp.mpf(1) / q0
h = q0 - qi
z = q0 ** 3 / (q0 ** 2 + 1)
_q2 = q0 ** 2
_denom_w = _q2 ** 2 + 4 * _q2 + 1
W_SYM = _q2 / _denom_w
W_STD = (_q2 + 1) ** 2 / _denom_w
_TR_M = [mp.mpf(1), z, z, z ** 2, z ** 2, h * z ** 2 + z]

THETA0_STR = str(_NI.TETRAHEDRAL_ANGLE_DEG_4DP)
THETA_OBS_STR = str(_NI.ANGLE_H2O_HOH_DEG_TEXTBOOK)
THETA0 = mp.mpf(THETA0_STR)
THETA_OBS = mp.mpf(THETA_OBS_STR)


def _tr_word_mp(word) -> mp.mpf:
    nf = _nf_of_word_mp(word, h)
    return mp.fsum(nf[i] * _TR_M[i] for i in range(6))


def _fmt(v) -> str:
    return fmt(v, strip_zeros=True)


def _d(x) -> Decimal:
    return Decimal(mp.nstr(x, 20))


def vsepr_angle(wH, wL, theta0, n: int = 1) -> mp.mpf:
    """H–A–H angle (deg) at the minimum of the C2v two-weight energy.

    Was scipy Nelder–Mead from (theta0, theta0); now the certified stationary
    point (vsepr_c2v_stationary) at 85-dps Arb ball precision. theta0 is kept
    for the call signature."""
    return c2v_vsepr_stationary(wH, wL, n, dps=DPS)[0]


def _bisect(fun, lo, hi, target, tol=None, iters: int = 240) -> mp.mpf:
    lo_m = mp.mpf(lo)
    hi_m = mp.mpf(hi)
    tgt_m = mp.mpf(target)
    tol_m = mp.mpf("1e-70") if tol is None else mp.mpf(tol)
    half = mp.mpf(1) / 2
    flo, fhi = fun(lo_m) - tgt_m, fun(hi_m) - tgt_m
    if flo * fhi > 0:
        raise SystemExit("bisection bracket failure")
    for _ in range(iters):
        mid = half * (lo_m + hi_m)
        fm = fun(mid) - tgt_m
        if abs(fm) < tol_m:
            return mid
        if flo * fm <= 0:
            hi_m, fhi = mid, fm
        else:
            lo_m, flo = mid, fm
    return half * (lo_m + hi_m)


def main() -> None:
    # Witness built up front so durationMs covers the compute (per review).
    w = WitnessBuilder("h2o-angle-gb-truncation-inverse", engine="mpmath")
    w_sigma = _tr_word_mp((0,))        # z
    w_eminus = _tr_word_mp((0, 1, 0))  # h z² + z
    w_Lplus = _tr_word_mp((0, 1))      # z²

    print("=" * 72)
    print("H₂O angle — GB-truncation INVERSE probe (compare, don't wire)")
    print("=" * 72)
    print(f"  q₀={_d(q0):.10f}  z={_d(z):.10f}  h={_d(h):.10f}")

    # 1. inverse solves
    f_star = _bisect(
        lambda f: vsepr_angle(w_sigma, w_eminus + f * w_Lplus, THETA0),
        0, 1, THETA_OBS)
    r_star = (w_eminus + f_star * w_Lplus) / w_sigma
    r_star_direct = _bisect(
        lambda r: vsepr_angle(mp.mpf(1), r, THETA0), 1, 2, THETA_OBS)
    print(f"\n  f* (fraction of L₊ on the lone) = {_d(f_star):.6f}")
    print(f"  r* = w_L/w_H at 104.5°          = {_d(r_star):.6f} "
          f"(direct: {_d(r_star_direct):.6f})")

    # 2. derived-candidate batteries
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    two_q = q0 + qi                     # [2]_q
    three_q = q0 ** 2 + one + qi ** 2   # [3]_q
    f_cands = {
        "1/3": one / three, "1/2": one / two, "z": z, "z^2": z ** 2,
        "h": h, "h*z": h * z, "2*h*z": two * h * z,
        "1/[2]_q": one / two_q, "1/[2]_q^2": one / (two_q ** 2),
        "1/[3]_q": one / three_q, "2/[3]_q": two / three_q,
        "W_SYM": W_SYM, "W_STD": W_STD,
        "h*[2]_q": h * two_q, "q-1": q0 - one,
        "(q-1)*2": two * (q0 - one), "1-z": one - z,
    }
    r_cands = {
        "1+h*z (leading)": one + h * z, "1+h": one + h,
        "q": q0, "q^2": q0 ** 2,
        "1+2hz": one + two * h * z, "(1+hz)^2": (one + h * z) ** 2,
        "1+hz+z^2": one + h * z + z ** 2,
        "1+hz+z^3": one + h * z + z ** 3,
        "[3]_q/[2]_q": three_q / two_q,
        "[2]_q^2/[3]_q": (two_q ** 2) / three_q,
        "(q^2+1)/[2]_q": (q0 ** 2 + one) / two_q,
        "1+z/2": one + z / two, "1+h+h*z^2": one + h + h * (z ** 2),
        "sqrt(q)": mp.sqrt(q0),
    }

    def tier(dev):
        a = abs(dev)
        return ("EXACT-class" if a < mp.mpf("0.1") else
                "near-match" if a < one else
                "weak" if a < mp.mpf(5) else "no")

    def battery(name, val, cands):
        print(f"\n  {name} = {_d(val):.6f} — derived-candidate battery:")
        rows = []
        for label, c in sorted(cands.items(), key=lambda kv: abs(kv[1] - val)):
            dev = mp.mpf(100) * (c - val) / val
            rows.append({"candidate": label, "value": _fmt(c),
                         "deviation_pct": _fmt(dev), "tier": tier(dev),
                         "_val": c, "_dev": dev})
        for rrow in rows[:6]:
            print(f"    {rrow['candidate']:<28}{_d(rrow['_val']):>10.6f}"
                  f"{_d(rrow['_dev']):>+9.3f}%   {rrow['tier']}")
        for rrow in rows:
            rrow.pop("_val", None)
            rrow.pop("_dev", None)
        return rows

    f_rows = battery("f*", f_star, f_cands)
    r_rows = battery("r*", r_star, r_cands)

    # 3. forward-evaluate top structural candidates
    print(f"\n  forward check (top candidates → angle):")
    fwd = {}
    for label, c in [("f=1/3", one / three), ("f=1/[3]_q", one / three_q),
                     ("f=z^2", z ** 2), ("f=h", h),
                     ("f=1/2", one / two)]:
        th = vsepr_angle(w_sigma, w_eminus + c * w_Lplus, THETA0)
        fwd[label] = {"fraction": _fmt(c), "theta_deg": _fmt(th),
                      "miss_deg": _fmt(th - THETA_OBS)}
        print(f"    {label:<12} f={_d(c):.6f} → θ = {_d(th):8.3f}°  "
              f"(miss {_d(th - THETA_OBS):+.3f}°)")

    # 4. kernel-robustness scan — the tiering gate for the r* candidates
    q2 = q0 ** 2
    one_zhalf = one + z / two
    print(f"\n  kernel-robustness of r* (tiering gate; n=1 Coulomb is the "
          f"physical kernel):")
    kern = {}
    for n_k in (1, 2, 3, 6):
        rs = _bisect(lambda r, nk=n_k: vsepr_angle(one, r, THETA0, nk),
                     1, 4, THETA_OBS)
        dev_q2 = mp.mpf(100) * (q2 - rs) / rs
        dev_1zh = mp.mpf(100) * (one_zhalf - rs) / rs
        kern[f"n={n_k:g}"] = {
            "r_star": _fmt(rs),
            "dev_q2_pct": _fmt(dev_q2),
            "dev_1_plus_z_half_pct": _fmt(dev_1zh),
        }
        print(f"    n={n_k:<4g} r*={_d(rs):.6f}  dev(q²)={_d(dev_q2):+.3f}%  "
              f"dev(1+z/2)={_d(dev_1zh):+.3f}%")
    print("    → both candidates are near-matches ONLY at the Coulomb kernel "
          "(n=1); kernel-conditional.")

    best_f = f_rows[0]
    w.set_description(
        "Inverse probe for the GB-truncation fraction in the H₂O angle "
        "(owner: explore the exact fraction landing on 104.5°). Solves "
        "θ_VSEPR(f*)=104.5° for the fraction f* of the L₊ quadratic on the "
        "lone-pair weight (w_L = tr_M(e⁻)+f·tr_M(L₊), w_H=tr_M(σ)) and the "
        "equivalent ratio r*, then compares both against derived q-integer / "
        "Markov / Wedderburn candidates with tiered deviations. COMPARISON "
        "ONLY — nothing wired; a near-match is a selection hypothesis "
        "requiring a derivation + cross-anchor stability before any wiring."
    )
    w.set_content_block("prop:h2o-bond-angle-shift")
    w.add_parameter("q", _fmt(q0))
    w.add_parameter("z", _fmt(z))
    w.add_parameter("h", _fmt(h))
    w.add_data("theta_observed_deg", THETA_OBS_STR)
    w.add_data("f_star", _fmt(f_star))
    w.add_data("r_star", _fmt(r_star))
    w.add_data("r_star_direct", _fmt(r_star_direct))
    w.add_data("f_candidates_ranked", f_rows)
    w.add_data("r_candidates_ranked", r_rows)
    w.add_data("forward_checks", fwd)
    w.add_data("kernel_robustness_scan", kern)
    w.add_data("best_f_candidate", best_f)
    w.add_assertion(
        "inverse solve reproduces the observed angle",
        computed=bool(abs(vsepr_angle(
            w_sigma, w_eminus + f_star * w_Lplus, THETA0) - THETA_OBS) < mp.mpf("1e-12")),
        expected=True,
        source="bisection on the VSEPR minimiser",
    )
    w.add_data(
        "finding",
        f"f* = {_d(f_star):.6f} (fraction of the L₊ quadratic on the lone pair "
        f"that lands exactly on 104.5°); best derived candidate: "
        f"{best_f['candidate']} = {_d(mp.mpf(best_f['value'])):.6f} "
        f"({_d(mp.mpf(best_f['deviation_pct'])):+.3f}%, {best_f['tier']}). r* = "
        f"{_d(r_star):.6f}. Tiered comparison only — no wiring; promoting a "
        "candidate requires a structural derivation (e.g. sharing of the L₊ "
        "pair between domains, or a quantum-dimension normalisation) plus "
        "stability checks. KERNEL SCAN (demotion): the q² and 1+z/2 "
        "near-matches hold ONLY at the Coulomb kernel (n=1; at n=2/3/6 r* "
        "drifts to ≈1.28/1.32/1.45) — kernel-conditional near-matches. "
        "Coulomb is the physically canonical kernel for charged-domain "
        "repulsion, but the identification inherits that assumption.",
    )
    w.save()
    print("\nDone. Witness saved (h2o-angle-gb-truncation-inverse).")


if __name__ == "__main__":
    main()
