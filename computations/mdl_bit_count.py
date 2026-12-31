#!/usr/bin/env python3
# EXPLORATORY (v1-partial) — honest-compression accounting, not a physics
# derivation.  Production-vs-exploratory discipline: this script reads
# existing witnesses + the pre-committed accounting file and emits an
# audit number; it introduces no predictions and wires into no derivation.
#
# Ref: docs/workplans (MDL discussion, 2026-06-10/11 session) and the
#      pre-commitment artifact mdl-accounting.json (same directory).
"""MDL bit-count v1 — "count the bits honestly".

Computes, from per-observable-100x-status.witness.json and the
pre-committed mdl-accounting.json:

  I        = Σ credited bits over non-anchor observables,
             bits_i = log2(prior_rel / max(err_rel, sigma_exp_rel))
  L_cal    = Σ log2(prior_rel / rel_precision_used) over calibrations
  L_choice = Σ log2(alternatives_considered) over counted choices
  C_upper  = I / (L_cal + L_choice)   [UPPER bound: L_framework_core
             is not yet counted — see accounting file]

The Koide calibration of the scale: one relation matched to ~1e-5 against
a comparably-sized formula space gives C ≈ 1, which is why a lone elegant
match stays "intriguing" for decades.  Evidence of real structure
requires C >> 1 under a pre-committed accounting.

Outputs `mdl-bit-count.witness.json`.
"""
from __future__ import annotations
def _save_silent_witness(_wb, extra=None):
    """Write a descriptive/exploratory witness without a vacuous allPassed claim (qou-srvu)."""
    import json as _json
    from qou_substrate.witness import (
        _check_raw_float64,
        _witness_builder_json_default,
        atomic_write_json,
    )
    _out_path = _wb._output_dir / f"{_wb.name}.witness.json"
    _payload = _wb.build()
    if extra:
        _payload.update(extra)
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
    return atomic_write_json(_out_path, _payload, default=_witness_builder_json_default)


import _path_bridge as _pb  # noqa: F401, E402 — substrate module bridge
import json
import sys
from pathlib import Path

import mpmath as mp
from _precision import fmt, set_compute_dps  # noqa: E402

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
set_compute_dps(85)


def _log2_mp(x: mp.mpf) -> mp.mpf:
    return mp.log(x) / mp.log(2)


def main() -> int:
    set_compute_dps(85)
    accounting = json.loads((HERE / "mdl-accounting.json").read_text())
    dash = json.loads(
        (HERE / "per-observable-100x-status.witness.json").read_text()
    )

    prior_rel = 10000  # uniform 4-decade convention (see accounting file)
    prior_mp = mp.mpf(prior_rel)

    rows_out = []
    I_total = mp.mpf(0)
    for row in dash["data"]["rows"]:
        role = row.get("role", "")
        err_rel = mp.mpf(str(row["err_ppb"])) * mp.mpf("1e-9")
        sig_rel = mp.mpf(str(row["sigma_exp_ppb"])) * mp.mpf("1e-9")
        floor = max(err_rel, sig_rel)
        is_anchor = ("anchor" in role.lower()) or ("cal" in role.lower())
        bits = mp.mpf(0) if is_anchor else _log2_mp(prior_mp / floor)
        if not is_anchor:
            I_total += bits
        rows_out.append({
            "obs": row["obs"],
            "role": role,
            "err_ppb": row["err_ppb"],
            "sigma_exp_ppb": row["sigma_exp_ppb"],
            "credited": not is_anchor,
            "bits": fmt(bits),
        })

    L_cal = mp.mpf(0)
    cal_out = []
    for c in accounting["L_calibrations"]:
        if c.get("bits_rule") == "0":
            bits = mp.mpf(0)
        else:
            bits = _log2_mp(prior_mp / mp.mpf(str(c["rel_precision_used"])))
        L_cal += bits
        cal_out.append({"name": c["name"], "bits": fmt(bits)})

    L_choice = mp.mpf(0)
    choice_out = []
    for ch in accounting["L_structural_choices"]:
        bits = _log2_mp(mp.mpf(str(ch["alternatives_considered"])))
        counted = ch.get("status") != "pending"
        if counted:
            L_choice += bits
        choice_out.append({
            "name": ch["name"],
            "bits": fmt(bits),
            "counted": counted,
            "status": ch.get("status", "counted"),
        })

    L_known = L_cal + L_choice
    C_upper = I_total / L_known if L_known > 0 else mp.mpf("inf")
    n_credited = sum(1 for r in rows_out if r["credited"])
    band = _log2_mp(mp.mpf(10)) * mp.mpf(n_credited)  # ±1 decade

    print("=" * 74)
    print(" MDL bit-count v1 — honest-compression accounting (UPPER bound)")
    print("=" * 74)
    print(f"\n {'obs':>10} {'role':<24} {'bits':>8}  credited")
    for r in rows_out:
        print(f" {r['obs']:>10} {r['role'][:24]:<24} {mp.nstr(mp.mpf(r['bits']), 4):>8}  {r['credited']}")
    print(f"\n  I (credited information)            = {mp.nstr(I_total, 5):>8} bits")
    print(f"  L_calibrations                      = {mp.nstr(L_cal, 4):>8} bits")
    print(f"  L_structural_choices (counted only) = {mp.nstr(L_choice, 4):>8} bits")
    print(f"  C_upper = I / L_known               = {mp.nstr(C_upper, 4):>8}")
    print(f"  prior sensitivity (±1 decade)       = ±{mp.nstr(band, 3)} bits on I")
    print("\n  CAVEAT: L_framework_core is NOT yet counted (v1) — C is an")
    print("  upper bound. Koide-scale reference: C ≈ 1.")

    from witness_base import WitnessBuilder
    builder = WitnessBuilder.wrap_legacy(
        "mdl-bit-count",
        {
            "description": (
                "EXPLORATORY v1-partial MDL accounting: information credit "
                "over the non-anchor rows of the 100x dashboard against the "
                "pre-committed 4-decade prior (mdl-accounting.json), charged "
                "against calibration precisions + counted structural "
                "choices.  C is an UPPER bound until L_framework_core is "
                "counted.  MDL credit is distinct from the L2 100x targets: "
                "a 210-ppb match still compresses."
            ),
            "exploratory": True,
            "accounting_file": "mdl-accounting.json",
            "data": {
                "prior_rel": prior_rel,
                "observables": rows_out,
                "L_calibrations": cal_out,
                "L_structural_choices": choice_out,
                "I_total_bits": fmt(I_total),
                "L_cal_bits": fmt(L_cal),
                "L_choice_bits_counted": fmt(L_choice),
                "C_upper_bound": fmt(C_upper),
                "prior_sensitivity_bits_per_decade": fmt(band),
                "koide_reference": "C ≈ 1 for a lone elegant relation",
            },
        },
        script_path=__file__,
        engine="mpmath",
    )
    from qou_substrate.witness import _q0_value_for_anchor
    out_path = _save_silent_witness(
        builder,
        extra={
            "q0Anchor": "proton",
            "q0Value": _q0_value_for_anchor("proton"),
            "q0AnchorReason": (
                "computes MDL information-credit upper bound from "
                "proton-anchored per-observable-100x-status.witness.json"
            ),
        },
    )
    print(f"\n  Wrote {Path(out_path).name}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
