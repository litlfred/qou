#!/usr/bin/env python3
"""
Phase A v2 of Test 1 from PR #1127 — Apollonius parametrization.

CAL-2 (|m_μ/m_e|) constrains q to an APOLLONIUS CIRCLE in ℂ:
  Vol(4_1) · |q|² / |q-1|² = 206.7682830  # noqa: P31 — docstring; Apollonius-circle target statement
  =>  |q-1| / |q| = √(Vol_4_1 / cal2_target)

The Apollonius locus {q : |q-1|/|q| = k} for 0 < k ≠ 1 is a circle
in the complex plane with:
  center = 1 / (1 - k²)  on the real axis
  radius = k / |1 - k²|

Parametrize q(θ) = center + radius · e^(iθ); CAL-2 holds for all θ.
Then CAL-3 becomes a 1D problem in θ:
  g(θ) := |Q_β(q(θ))| - 0.78233356 MeV
  Q_β(q) = m_e · |(q² − 2q − 1)(q+1) / (2q³)|   (ansatz, full modulus)

Scan θ ∈ [0, 2π], locate zeros of g(θ). The real solution is at θ ≈ 0
(or θ = π if q maps to negative real axis); complex solutions at
other θ values are the Schrödinger-moment candidates.

Audit-only; ansatz-dependent per PR #1127 fitting-finding audit.
"""

from __future__ import annotations

from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(x), 18))

import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import json
import sys
from datetime import datetime, timezone
from pathlib import Path

import mpmath as mp

sys.path.insert(0, str(Path(__file__).resolve().parent))
import _path_bridge  # noqa: F401, E402
from _precision import set_compute_dps, fmt, fmt_datum  # noqa: E402
set_compute_dps(85)
from codata_2022_source import M_MU_OVER_M_E  # noqa: E402
from codata_constants import M_E_MEV


def main() -> int:
    set_compute_dps(85)

    # Vol(4_1) EXACT = 2*Cl_2(pi/3); the literal printed 53 digits, correct to 19 (qou-ckbv)
    Vol_4_1 = 2 * mp.clsin(2, mp.pi / 3)
    cal2_target = M_MU_OVER_M_E
    cal3_target = mp.mpf(str(__import__("codata_constants").Q_BETA_MEV))
    m_e = M_E_MEV

    # Apollonius circle from CAL-2
    k_sq = Vol_4_1 / cal2_target           # = (|q-1| / |q|)²
    k = mp.sqrt(k_sq)
    one_minus_k_sq = 1 - k_sq
    center = 1 / one_minus_k_sq
    radius = k / mp.fabs(one_minus_k_sq)

    print("=== Apollonius circle from CAL-2 ===")
    print(f"  k² = Vol(4_1) / 206.7682830  = {_df(k_sq):.10f}")  # noqa: P31 — descriptive print of CAL-2 target in Apollonius diagnostic
    print(f"  k  = |q-1| / |q|             = {_df(k):.10f}")
    print(f"  Circle center (real axis)    = {_df(center):.10f}")
    print(f"  Circle radius                = {_df(radius):.10f}")
    print(f"  Real-axis intercepts:")
    print(f"     q_+ = center + radius     = {_df(center + radius):.10f}")
    print(f"     q_- = center - radius     = {_df(center - radius):.10f}")
    print()

    # Verify Apollonius parametrization
    def q_on_circle(theta_mpf):
        return mp.mpc(center, 0) + radius * mp.exp(mp.mpc(0, 1) * theta_mpf)

    # Verify at θ=0: should give canonical q_0
    q0_check = q_on_circle(mp.mpf("0"))
    cal2_q0 = Vol_4_1 * mp.fabs(q0_check)**2 / mp.fabs(q0_check - 1)**2
    print(f"  Verification at θ=0: q=({_df(q0_check.real)}+{_df(q0_check.imag)}j), CAL-2 = {_df(cal2_q0):.10f} (target {_df(cal2_target):.10f}, diff {_df(cal2_q0 - cal2_target):+.2e})")
    print()

    # CAL-3 residual on the circle: g(θ) = |Q_β(q(θ))| - cal3_target
    def cal3_residual(theta_mpf):
        q = q_on_circle(theta_mpf)
        num = (q*q - 2*q - 1) * (q + 1)
        den = 2 * q**3
        q_beta = m_e * mp.fabs(num / den)
        return q_beta - cal3_target

    # Scan θ ∈ [0, 2π] with N points; locate sign changes
    print("=== CAL-3 residual scan on Apollonius circle ===")
    N = 360                                  # 1-degree resolution for sign-change scan
    thetas = [mp.mpf(i) * 2 * mp.pi / N for i in range(N + 1)]
    residuals = []
    for theta in thetas:
        try:
            r = cal3_residual(theta)
            residuals.append((theta, r, _df(r)))
        except Exception:
            residuals.append((theta, None, None))

    # Print every 30th sample for the verbose user
    print(f"  θ (deg)     q (complex)                                |Q_β| (MeV)     residual (MeV)")
    for i in range(0, N + 1, 30):
        theta, r, rf = residuals[i]
        q = q_on_circle(theta)
        deg = _df(theta * 180 / mp.pi)
        print(f"  {deg:7.1f}    {_df(q.real):+.8f} {_df(q.imag):+.8f}j     {_df(cal3_target + r):.8f}      {rf:+.6e}")

    # Locate sign changes (= zeros of g(θ))
    print()
    print("=== Sign changes of g(θ) on the circle ===")
    sign_changes = []
    for i in range(N):
        _, r1, rf1 = residuals[i]
        _, r2, rf2 = residuals[i + 1]
        if rf1 is None or rf2 is None:
            continue
        if rf1 * rf2 < 0:
            sign_changes.append((i, thetas[i], thetas[i + 1], rf1, rf2))
            deg1 = _df(thetas[i] * 180 / mp.pi)
            deg2 = _df(thetas[i + 1] * 180 / mp.pi)
            print(f"  sign change between θ={deg1:.2f}° and θ={deg2:.2f}° (residuals {rf1:+.2e} → {rf2:+.2e})")

    if not sign_changes:
        print(f"  NO SIGN CHANGES found in {N} samples — g(θ) has constant sign on the circle.")
        # Show min |residual|
        min_idx = min(range(N + 1), key=lambda i: abs(residuals[i][1]) if residuals[i][1] is not None else mp.inf)
        theta_min = thetas[min_idx]
        r_min = residuals[min_idx][2]
        deg_min = _df(theta_min * 180 / mp.pi)
        print(f"  Closest approach at θ={deg_min:.2f}°: residual = {r_min:+.6e} MeV")

    # Refine each sign change to high precision
    print()
    print("=== Refined zeros (mpmath findroot, 50 dps) ===")
    refined = []
    for idx, t1, t2, _, _ in sign_changes:
        try:
            theta_zero = mp.findroot(lambda t: cal3_residual(t), (t1 + t2) / 2, tol=mp.mpf("1e-40"))  # measured-inverse: CAL-3 pin to the measured Q_beta
            q_zero = q_on_circle(theta_zero)
            r_check = cal3_residual(theta_zero)
            cal2_check = Vol_4_1 * mp.fabs(q_zero)**2 / mp.fabs(q_zero - 1)**2 - cal2_target
            refined.append({
                "theta": fmt(theta_zero),
                "theta_deg": fmt(theta_zero * 180 / mp.pi),
                "q_real": fmt(q_zero.real),
                "q_imag": fmt(q_zero.imag),
                "cal2_residual": fmt(cal2_check),
                "cal3_residual_MeV": fmt(r_check),
                "abs_q": fmt(mp.fabs(q_zero)),
                "is_real_axis": mp.fabs(q_zero.imag) < mp.mpf("1e-15"),
            })
            deg = _df(theta_zero * 180 / mp.pi)
            print(f"  θ = {deg:+.6f}°  =>  q = {_df(q_zero.real):+.10f} + {_df(q_zero.imag):+.10f}i")
            print(f"     CAL-2 residual = {_df(cal2_check):+.4e}   CAL-3 residual = {_df(r_check):+.4e} MeV")
            print(f"     |q| = {_df(mp.fabs(q_zero)):.10f}, on-axis = {mp.fabs(q_zero.imag) < mp.mpf('1e-15')}")
        except Exception as e:
            print(f"  refinement failed at θ ∈ [{_df(t1)}, {_df(t2)}]: {e}")

    # Classify
    n_real = sum(1 for r in refined if r["is_real_axis"])
    n_complex = sum(1 for r in refined if not r["is_real_axis"])

    print()
    print(f"=== Outcome ===")
    print(f"  Real-axis solutions:   {n_real}")
    print(f"  Complex solutions:     {n_complex}")
    if n_real == 0 and n_complex == 0:
        outcome = "d"
        outcome_msg = "NO joint solution found anywhere on the Apollonius circle — ansatz cannot simultaneously fit CAL-2 + CAL-3 for ANY complex q"
    elif n_real >= 1 and n_complex == 0:
        outcome = "a"
        outcome_msg = "Only real-axis solution(s); no complex q closes both CAL-2 + CAL-3 under this ansatz"
    elif n_complex >= 1 and n_real == 0:
        outcome = "c"
        outcome_msg = "ONLY complex solution(s) — Schrödinger-moment candidate"
    elif n_real >= 1 and n_complex >= 1:
        outcome = "(a)+(c)"
        outcome_msg = "Both real and complex solutions — ansatz UNDER-determines q"
    else:
        outcome = "b"
        outcome_msg = "Multiple real solutions, no complex — degenerate"

    print(f"  Outcome class: ({outcome})")
    print(f"  {outcome_msg}")

    witness = {
        "description": "Test 1 Phase A v2 — Apollonius parametrization on (CAL-2, CAL-3) for complex q under Q_β ansatz",
        "computation": "q_beta_complex_q_test1_phaseA_v2",
        "audit_only": True,
        "precision_dps": 85,
        "context": {
            "method": "1D parametrization on CAL-2 Apollonius circle; CAL-3 residual scanned on the circle then refined at sign changes",
            "source_audits": [
                "docs/audits/2026-05-24-q-beta-net-ansatz-fitting-finding.md",
                "docs/audits/2026-05-24-complex-q-historical-trajectory.md",
            ],
            "ansatz_form": "Q_β(q) = m_e · |(q²−2q−1)(q+1)/(2q³)|",
            "ansatz_status": "ANSATZ (per pre-archimedean-derivation-chain.md:391 'by construction')",
        },
        "constants": {
            "Vol_4_1": fmt(Vol_4_1),
            "cal2_target_m_mu_over_m_e": fmt_datum(cal2_target, 10),
            "cal3_target_Q_beta_MeV": fmt_datum(cal3_target, 11),
            "m_e_MeV": fmt_datum(m_e, 11),
        },
        "apollonius_circle": {
            "k_squared": fmt(k_sq),
            "k": fmt(k),
            "center_real": fmt(center),
            "radius": fmt(radius),
            "real_axis_intercepts": [fmt(center + radius), fmt(center - radius)],
        },
        "scan": {
            "N_samples": N,
            "n_sign_changes": len(sign_changes),
        },
        "refined_zeros": refined,
        "summary": {
            "n_real": n_real,
            "n_complex": n_complex,
            "outcome_class": outcome,
            "outcome_description": outcome_msg,
        },
        "timestamp": datetime.now(timezone.utc).isoformat(timespec="seconds"),
        # bean qou-6irj: q0 here is SOLVED from the CAL-2 relation on the
        # CODATA-2022 muon ratio (the real-axis intercept), i.e. the ideal
        # CAL-2 muon layer (exception E2 of the 2026-08-30 ruling).
        "q0Anchor": "muon",
        "q0AnchorReason": "q0 is the real intercept of the CAL-2 (m_mu/m_e) Apollonius circle",
    }

    from witness_base import WitnessBuilder  # noqa: E402 — P30 rollup (bean cmiy)
    out = _save_silent_witness(WitnessBuilder.wrap_legacy(
        "q-beta-complex-q-test1-phasea-v2", witness,
        script_path=__file__, engine="mpmath",
    ))
    print(f"\nWitness: {out}")

    return 0


def _save_silent_witness(_wb):
    """Write a descriptive/exploratory witness without a vacuous allPassed claim (qou-srvu)."""
    import json as _json
    from qou_substrate.witness import _check_raw_float64, atomic_write_json
    _out_path = _wb._output_dir / f"{_wb.name}.witness.json"
    _payload = _wb.build()
    if _out_path.exists():
        try:
            _existing = _json.loads(_out_path.read_text(encoding="utf-8"))
            for _k, _v in _existing.items():
                if _k.startswith("q0") and _k not in _payload:
                    _payload[_k] = _v
        except Exception:
            pass
    if not _payload.get("assertions"):
        _payload.pop("allPassed", None)
        _payload.pop("assertions", None)
    _check_raw_float64(_payload, _out_path.name)
    return atomic_write_json(_out_path, _payload)


if __name__ == "__main__":
    sys.exit(main())
