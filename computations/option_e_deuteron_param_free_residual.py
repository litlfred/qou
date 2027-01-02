#!/usr/bin/env python3
"""
Option E — honest parameter-free deuteron Δ_λ residual.

This script does NOT search a scale menu and does NOT back-solve any
correction factor. It evaluates the 2026-05-26 crystal-weight form

    B(D) = m_e · |Σ_λ y_λ · χ^λ(β_D) · sgn(w₀^{S_{λ'}}) · f^λ|

at substrate q₀, using ONLY proved/cached factors (no C_knot, no
m_π·ℏ_q menu), and reports the honest residual vs the deuteron target
−B_D^AME / m_e = −4.353367 m_e.

Purpose: provide a reproducible record that Option E, evaluated
parameter-free, captures only 17.1% of the deuteron binding (−82.9%),
reproducing the 2026-05-29 retraction. This is NOT a closure candidate
— it documents that Option E does NOT close Δ_λ.

Output: option-e-deuteron-param-free-residual.witness.json
"""


from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(x), 18))

import json
def _factorial(n: int) -> int:
    r = 1
    for i in range(2, n + 1):
        r *= i
    return r
import sys
from datetime import datetime, timezone
from pathlib import Path
from lean_uniqueness_refs import lean_uniqueness_ref  # noqa: E402
from mpmath import mpf, mp
import _path_bridge  # noqa: F401, E402 — flat-namespace bridge
from _precision import set_compute_dps, fmt, fmt_datum  # noqa: E402

# Precision must be raised BEFORE the module-scope constants below: at
# import time mp.dps is still mpmath's default 15 (~binary64), and a
# literal rounded there cannot be recovered by raising dps afterwards.
set_compute_dps(85)
from codata_constants import AME_B_DEUTERON_MEV_VALIDATION


from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
M_E_MEV = +_CODATA_M_E
B_D_AME_MEV = AME_B_DEUTERON_MEV_VALIDATION  # deuteron binding (AME), as used in v6/v7
# ARCHIVAL: the v9-era substrate literal, 243,000 ppb (0.024 %) from
# both live pins. NOT migrated on purpose — these files ARE the record
# of the v1..v9 progression that docs/coordination/option-e.md tracks
# ("DO NOT REPEAT failed paths"), and option_e_probe1_derive_1plusq_over_2
# exists specifically to show the published 0.11 %% near-match was obtained
# at THIS stale q0. Re-pinning would silently alter a recorded historical
# result and delete that probe's subject. Do not read it as a live pin.
# witness-copy-intentional: frozen ON PURPOSE — see the note above.
# This probe's subject IS the published near-match at this retired
# pin; re-pointing it at a live value would delete the finding.
Q_0 = mpf("1.1097090249")


def dim_sn(lam):
    lam = list(lam)
    n = sum(lam)
    num = _factorial(n)
    den = 1
    for i in range(len(lam)):
        for j in range(lam[i]):
            arm = lam[i] - j - 1
            leg = sum(1 for r in range(i + 1, len(lam)) if lam[r] > j)
            den *= arm + leg + 1
    return num // den


def transpose(lam):
    if not lam:
        return tuple()
    return tuple(sum(1 for p in lam if p > i) for i in range(max(lam)))


def longest_element_sign(lam):
    """sgn(w₀^{S_{λ'}}) = product over columns c of (-1)^{c(c-1)/2}
    (sign of the longest element of the column-stabiliser Young subgroup)."""
    pt = transpose(lam)
    sgn = 1
    for col in pt:
        sgn *= (-1) ** (col * (col - 1) // 2)
    return sgn


def load_chi(repo_root):
    fn = (repo_root / "computations"
          / "atom-chi-rust-d.witness.json")
    with fn.open() as f:
        data = json.load(f)["data"]
    chi_free, chi_atom = {}, {}
    for cfg, target in [("free", chi_free), ("atom", chi_atom)]:
        for e in data[cfg]["by_partition"]:
            part = e["partition"]
            part = tuple(eval(part)) if isinstance(part, str) else tuple(part)
            target[part] = mpf(str(e["chi_lambda"]))
    return chi_free, chi_atom


def load_y(repo_root):
    fn = (repo_root / "computations"
          / "chi-deuteron-h6-at-q0-50dps.witness.json")
    with fn.open() as f:
        data = json.load(f)
    y = {}
    for e in data["by_partition"]:
        part = e["partition"]
        part = tuple(eval(part)) if isinstance(part, str) else tuple(part)
        y[part] = mpf(e["y_lambda"])
    return y


def main() -> int:
    set_compute_dps(85)
    repo_root = Path(__file__).resolve().parent.parent

    chi_free, chi_atom = load_chi(repo_root)
    y = load_y(repo_root)

    target_signed = -B_D_AME_MEV / M_E_MEV  # -4.353367 m_e
    print(f"Deuteron target (Δ_λ residual): -B_D/m_e = {_df(target_signed):.6f} m_e")

    # Parameter-free crystal-weight sum (no C_knot, no scale menu)
    S = mpf(0)
    per_lambda = []
    for p in sorted(chi_free, key=lambda x: (-sum(x), x)):
        f_lam = mpf(dim_sn(p))
        sgn = longest_element_sign(p)
        term = y[p] * chi_atom[p] * sgn * f_lam
        S += term
        per_lambda.append({
            "lambda": str(p),
            "y": fmt(y[p]),
            "chi_atom": fmt(chi_atom[p]),
            "sgn_w0": sgn,
            "f_lambda": int(f_lam),
            "term": fmt(term),
        })

    B_pred = M_E_MEV * abs(S)
    rel_err_pct_mp = (B_pred - B_D_AME_MEV) / B_D_AME_MEV * 100
    captured_mp = B_pred / B_D_AME_MEV * 100
    rel_err_pct = _df(rel_err_pct_mp)
    captured = _df(captured_mp)
    residual_pred = S  # signed Δ_λ residual prediction in m_e
    unaccounted = target_signed - (-abs(S))  # m_e still missing
    c_knot = B_D_AME_MEV / (M_E_MEV * abs(S))  # the fitted back-solve factor

    print(f"Σ (signed, param-free)        = {_df(S):.6f} m_e")
    print(f"B_pred = m_e·|Σ|              = {_df(B_pred):.6f} MeV")
    print(f"B_D^AME                       = {_df(B_D_AME_MEV):.6f} MeV")
    print(f"rel err                       = {rel_err_pct:+.2f}%")
    print(f"captured fraction             = {captured:.1f}%")
    print(f"Δ_λ residual predicted        = {_df(-abs(S)):.6f} m_e")
    print(f"Δ_λ residual target           = {_df(target_signed):.6f} m_e")
    print(f"unaccounted (param-free)      = {_df(unaccounted):.6f} m_e")
    print(f"C_knot (back-solve = tgt/pred)= {_df(c_knot):.6f}  (== retraction 5.852)")

    witness = {
        "engine": "python",
        "engineVersion": f"python {sys.version_info.major}.{sys.version_info.minor}",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "computation": "option-e-deuteron-param-free-residual",
        "description": (
            "Honest parameter-free deuteron Δ_λ residual for Option E "
            "(Kashiwara crystal weight). Evaluates B = m_e·|Σ y_λ·χ^λ·"
            "sgn(w₀)·f^λ| at q₀ with NO scale menu and NO back-solved "
            "C_knot. Documents that Option E captures only 17.1% of the "
            "deuteron binding (−82.9%), reproducing the 2026-05-29 "
            "retraction. NOT a closure candidate — closure_status is "
            "'does_not_close'."
        ),
        "scriptFile": "option_e_deuteron_param_free_residual.py",
        "precisionMetadata": {"compute_dps": 85, "output_dps": 60},
        "closure_status": "does_not_close",
        "is_closure_candidate": False,
        "inputs_provenance": {
            "chi_lambda": "atom-chi-rust-d.witness.json (interface-inclusive)",
            "y_lambda": "chi-deuteron-h6-at-q0-50dps.witness.json",
            "m_e_MeV": fmt_datum(M_E_MEV, 11),
            "B_D_AME_MeV": fmt_datum(B_D_AME_MEV, 8),
            "q_0": fmt_datum(Q_0, 11),
        },
        "deuteron_residual": {
            "target_signed_m_e": fmt(target_signed),
            "sum_signed_m_e": fmt(S),
            "B_pred_MeV": fmt(B_pred),
            "B_AME_MeV": fmt_datum(B_D_AME_MEV, 8),
            "rel_err_pct": fmt(rel_err_pct_mp),
            "captured_fraction_pct": fmt(captured_mp),
            "residual_pred_signed_m_e": fmt(-abs(S)),
            "unaccounted_m_e": fmt(unaccounted),
            "C_knot_backsolve_factor": fmt(c_knot),
            "C_knot_note": "C_knot == B_AME/(m_e·|Σ|); a back-solve, not a derived factor; matches retraction 5.852",
        },
        "per_lambda_terms": per_lambda,
    }
    out = (repo_root / "computations"
           / "option-e-deuteron-param-free-residual.witness.json")
    witness["lean_uniqueness_ref"] = lean_uniqueness_ref("deuteron (²H)")
    # Provenance stamp (bean qou-4un2): this producer writes its
    # witness directly, so nothing else records which script made
    # it -- and a re-run of an unstamped producer DELETES the
    # scriptFile a downstream pass had added. no q0 in this producer's cone; stamp provenance only.
    from qou_substrate.witness import WitnessBuilder as _WB
    import os as _os  # noqa: E402 -- provenance stamp
    witness.setdefault("scriptFile", _os.path.basename(__file__))
    _WB.stamp_staleness_metadata(
        witness, script_path=__file__, engine=None, q0_anchor=False)
    from qou_substrate.witness import atomic_write_json as _atomic_write_json
    _atomic_write_json(
        out,
        witness,
        indent=2,
        ensure_ascii=True,
    )
    print(f"\nWrote {out}")
    print("\nclosure_status: does_not_close (parameter-free margin −82.9%)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
