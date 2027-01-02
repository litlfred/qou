"""§4a Jacobi–Anger tower test, done with PHYSICAL Wenzl weights + cross-anchor.

The audit `docs/audits/2026-06-13-reeb-phase-qbessel-identification.md` §4a proposes
the falsifiable test: if the bar-odd brane-tower sector is the Hahn–Exton q-Bessel
(E_q(2) contraction) object, its `sinh((2m+1)η)` coefficients are the Bessel values
`2·J_{2m+1}(x)` at a SINGLE substrate-fixed `x = x(q₀)` — and the SAME `x(q₀)` must
reproduce the bar-odd data at BOTH anchors with no per-anchor refit.

The committed witness `qbeta-reeb-tower-jacobi-anger.witness.json` ran this only on
the **unit-weighted** block sum (over-determination residual 0.128 ≈ 12.8 %), with an
explicit note: *"NOT the physical Wenzl-weighted Markov trace."* This script runs the
**physical** version — the Markov/Jones–Wenzl weights `y_λ(q₀)` that actually appear
in `tr_M = Σ_λ y_λ χ^λ` — and adds the proton↔muon cross-anchor gate.

Per-block bar-odd `sinh(kη)`-order coefficients at n=3 (rational, q-independent;
reproduced from the committed witness / `sinh_order_coeffs`):
    (3)     : {3: -1/4, 5: -1/4}
    (2,1)   : {1: 10, 3: -17/2, 5: 6, 7: -7/2, 9: 1}   (canonical alternating-core words)
    (1,1,1) : {3: -1/4, 5: -1/4}
The PHYSICAL bar-odd tower coefficients are W_k(q₀) = Σ_λ y_λ(q₀)·coeff_{λ,k}.

On the canonical alternating-core words (word ruling 2026-09-05) the over-determination
residual is 255.57% at both anchors: the single-x reading is refuted. The preregistered
re-test over orders 1..9, for the classical and the Hahn–Exton q-Bessel, is
`computations/probes/qbeta_21_current_word_retest_probe.py` (PR #16634). The grouped word
the earlier runs used gave 6.84%.

Discipline: derive-or-refute; TIERED; no fit; nothing wired; c_3 stays cal-anchored.
A clean single-x at BOTH anchors (small over-determination residual, no refit) would be
the first PHYSICAL-weight structural identification of the bar-odd tower as the q-Bessel
matrix coefficient; a large residual is a clean refutation on the same footing as the
unit-weighted run, quantified.
"""
from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import _path_bridge  # noqa: E402, F401
sys.path.insert(0, str(Path(__file__).resolve().parent))

from fractions import Fraction as Fr  # noqa: E402
from flint import arb, fmpq  # noqa: E402
from mpmath import mp, mpf, besselj  # noqa: E402

from certified_roots import bracket_real_root, _frac  # noqa: E402
from wedderburn_jones_markov import y_lambda_at  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
try:
    from qou_substrate.constants import q_at, q_muon_at
except Exception:  # pragma: no cover
    from substrate.qou_substrate.constants import q_at, q_muon_at  # type: ignore

set_compute_dps()

# Per-block bar-odd sinh-order coefficients at n=3 (rational, anchor-independent).
BAR_ODD_COEFFS = {
    (3,):      {3: Fr(-1, 4), 5: Fr(-1, 4)},
    # Canonical alternating-core words (word ruling 2026-09-05; paper restated in PR #16461).
    (2, 1):    {1: Fr(10), 3: Fr(-17, 2), 5: Fr(6), 7: Fr(-7, 2), 9: Fr(1)},
    (1, 1, 1): {3: Fr(-1, 4), 5: Fr(-1, 4)},
}


def physical_W(q) -> dict[int, "mpf"]:
    """Physical Wenzl-weighted bar-odd tower coefficients W_k = Σ_λ y_λ·coeff_{λ,k}."""
    y = {tuple(k): mpf(str(v)) for k, v in y_lambda_at(3, q).items()}
    W: dict[int, "mpf"] = {1: mpf(0), 3: mpf(0), 5: mpf(0), 7: mpf(0), 9: mpf(0)}
    for lam, coeffs in BAR_ODD_COEFFS.items():
        yl = y[lam]
        for k, c in coeffs.items():
            W[k] += yl * mpf(c.numerator) / mpf(c.denominator)
    return W


def solve_single_x(W: dict[int, "mpf"]):
    """Solve x from the SCALE-FREE ratio W_3/W_1 = J_3(x)/J_1(x); then test the
    over-determined W_5/W_1 = J_5(x)/J_1(x).

    Transcendental Bessel root enclosed in a proved sign-change rational bracket
    via Arb ball arithmetic (`certified_roots.bracket_real_root`).
    Returns (x, overdet_rel_residual)."""
    r31_q = _frac(W[3] / W[1])

    def f_arb(t: arb) -> arb:
        return t.bessel_j(3) - arb(fmpq(r31_q.numerator, r31_q.denominator)) * t.bessel_j(1)

    # Scan consecutive rational intervals [k/2, (k+1)/2] for a proved sign change
    # where J_1(x) != 0 (genuine root of J_3(x)/J_1(x) = r31, not a pole).
    x = None
    for k in range(1, 20):
        lo, hi = Fr(k, 2), Fr(k + 1, 2)
        try:
            cand = bracket_real_root(f_arb, lo, hi)
            if abs(besselj(1, cand)) > mpf("1e-20"):
                x = cand
                break
        except ValueError:
            continue
    if x is None:
        return None, None
    # over-determination: predicted vs actual W_5/W_1
    pred_51 = besselj(5, x) / besselj(1, x)
    act_51 = W[5] / W[1]
    resid = abs(pred_51 - act_51) / abs(act_51)
    return x, resid


def main() -> int:
    out = {}
    print(" §4a Jacobi–Anger tower test — PHYSICAL Wenzl weights + cross-anchor")
    print(" (unit-weighted baseline over-determination residual was 0.128 = 12.8%)")
    print("-" * 78)
    for label, qf in [("proton", q_at()), ("muon", q_muon_at())]:
        q = mpf(str(qf))
        W = physical_W(q)
        x, resid = solve_single_x(W)
        out[label] = {
            "q": mp.nstr(q, 20),
            "W1": mp.nstr(W[1], 12), "W3": mp.nstr(W[3], 12), "W5": mp.nstr(W[5], 12),
            "single_x": (mp.nstr(x, 12) if x is not None else None),
            "overdet_rel_residual": (mp.nstr(resid, 6) if resid is not None else None),
        }
        print(f"  {label:7s} q={mp.nstr(q,18)}")
        print(f"          W_1={mp.nstr(W[1],10)}  W_3={mp.nstr(W[3],10)}  W_5={mp.nstr(W[5],10)}")
        print(f"          single x*={mp.nstr(x,10) if x else 'NO REAL ROOT'}  "
              f"over-det residual={mp.nstr(resid,6) if resid is not None else 'n/a'}")
    # cross-anchor: x swing
    if out["proton"]["single_x"] and out["muon"]["single_x"]:
        xp = mpf(out["proton"]["single_x"]); xm = mpf(out["muon"]["single_x"])
        swing = abs(xp - xm) / abs(xp)
        out["cross_anchor_x_swing_rel"] = mp.nstr(swing, 6)
        print("-" * 78)
        print(f"  cross-anchor single-x swing (rel) = {mp.nstr(swing,6)}")
    print("-" * 78)
    # verdict
    rp = out["proton"]["overdet_rel_residual"]
    rm = out["muon"]["overdet_rel_residual"]
    clean = (rp is not None and rm is not None
             and mp.mpf(str(rp)) < mp.mpf("0.01") and mp.mpf(str(rm)) < mp.mpf("0.01"))
    out["verdict"] = (
        "PASS (physical single-x q-Bessel identification: over-det residual <1% at both anchors)"
        if clean else
        "FAIL (physical weights do NOT collapse to a single-x q-Bessel at <1% — refutation, quantified)")
    print(f"  VERDICT: {out['verdict']}")
    import json
    print(json.dumps(out, indent=2, default=_mpf_strict_json_default))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
