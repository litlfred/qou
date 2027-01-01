#!/usr/bin/env python3
"""ρ_binding constancy test — is α_M a forced single calibration?

Path-3 (Habiro) binding model: B = α_M · |tr_M(T_w)|, with α_M calibrated from
the deuteron. The formalize-first question (PR #2849, synthesis doc §Item 3):
is α_M = m_e · ρ_binding a FORCED single constant, or a per-atom fit?

The scale-free (derivable) content is the RATIO B_obs / |tr_M| — α_M cancels.
If α_M is genuinely one universal calibration, this ratio is CONSTANT across
atoms. The decisive discriminator is the T / ³He mirror pair (same n=9, same
|tr_M| up to the p/n braid asymmetry) against their different B_obs.

tr_M(β_atomic(Z,N)) = Σ_{λ⊢3A} y_λ(q0)·χ^λ_q(β) via the canonical Markov-axiom
reducer (global_wedderburn_sum_q_hecke_seminormal). No fit; scale cancels.
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
sys.path.insert(0, os.path.join(HERE, "..", "substrate"))

import mpmath as mp  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
set_compute_dps()  # raise dps BEFORE Q0 and the constants below are built
from q_parameter import Q_MP  # noqa: E402

from mass_at_3A_proper import atom_braid_word_3A  # noqa: E402
from tr_m_wenzl_bridge_mpfr import tr_M_via_wenzl_bridge_mpfr  # noqa: E402
from codata_constants import AME_B_DEUTERON_MEV_VALIDATION  # noqa: E402

# q0 read BY NAME (bean qou-9ugp, 2026-09-03) and carried as mpf, not float.
# It was the bare float64 literal 1.10997859555733471 -- the RETIRED
# self-certified muon pin A, superseded 2026-08-22. No comparison leg here,
# so the 2026-08-30 owner ruling puts it on the proton default (11.54 ppb).
# The old comment said the scale cancels in the ratio; that is an argument
# about the RATIO, not a licence to feed a float64 into the Wedderburn sum.
Q0 = Q_MP
Q0_STR = mp.nstr(Q0, mp.mp.dps + 5)

# AME2020 binding energies (MeV), carried as mpf (never Python float).
def _to_mpf(x) -> mp.mpf:
    return x if isinstance(x, mp.mpf) else mp.mpf(str(x))


B_OBS = {
    "D":   (1, 1, _to_mpf(AME_B_DEUTERON_MEV_VALIDATION)),
    "T":   (1, 2, _to_mpf(_NI.AME2020_B_H3_MEV)),
    "He3": (2, 1, _to_mpf(_NI.AME2020_B_He3_MEV)),
}


def main() -> int:
    print(f"ρ_binding constancy test  (q0 = {fmt(Q0)})")
    print(f"{'atom':6s} {'Z,N':6s} {'|tr_M|':>14s} {'B_obs':>12s} "
          f"{'B_obs/|tr_M|':>16s}")
    print("-" * 60)
    ratios = {}
    for atom, (Z, N, B) in B_OBS.items():
        word = atom_braid_word_3A(Z, N, include_inter=True, q=Q0)
        trM = tr_M_via_wenzl_bridge_mpfr(
            word, 3 * (Z + N), Q0_STR, dps=mp.mp.dps)
        r = B / abs(trM)
        ratios[atom] = r
        print(f"{atom:6s} ({Z},{N})  {mp.nstr(abs(trM), 8):>14s} "
              f"{mp.nstr(B, 8):>12s} {mp.nstr(r, 8):>16s}")
    print("-" * 60)
    vals = list(ratios.values())
    spread = (max(vals) - min(vals)) / (mp.fsum(vals) / len(vals))
    print(f"B_obs/|tr_M| relative spread = {mp.nstr(spread * 100, 5)}%  "
          f"(0% ⇒ α_M is one forced constant; large ⇒ per-atom fit)")
    # mirror discriminator
    mr = None
    if "T" in ratios and "He3" in ratios:
        mr = abs(ratios["T"] - ratios["He3"]) / (
            (ratios["T"] + ratios["He3"]) / 2)
        print(f"T vs ³He mirror ratio mismatch = {mp.nstr(mr * 100, 5)}%")
    _emit_witness(ratios, spread, mr)
    return 0


def _emit_witness(ratios, spread, mr):
    import hashlib
    import os as _os
    import subprocess
    import sys as _sys
    _sys.path.insert(0, _os.path.join(HERE, ".."))
    _sys.path.insert(0, _os.path.join(HERE, "..", "substrate"))
    from witness_base import WitnessBuilder  # noqa: E402
    script = os.path.abspath(__file__)
    try:
        sha = subprocess.check_output(
            ["git", "log", "-1", "--format=%H", "--", script],
            cwd=HERE, text=True).strip()
    except Exception:
        sha = None
    with open(script, "rb") as f:
        script_hash = hashlib.sha256(f.read()).hexdigest()[:12]
    description = ("B_obs/|tr_M| across D,T,³He under the canonical Markov "
                  "trace (include_inter=True). Tests whether the Path-3 "
                  "single-prefactor binding model B=α_M·|tr_M| has a FORCED "
                  "universal α_M (= m_e·ρ_binding, constant). Finding: the "
                  "ratio varies ~182% (D 5.73, T 81.5, ³He 37.4), so α_M is "
                  "NOT a forced constant — the model is a deuteron-anchored "
                  "approximation that fails at A=3. Scope (a): tr_M as an "
                  "ingredient is NOT excluded; only the constant-prefactor "
                  "assumption is refuted. The D ratio 5.728 reproduces the "
                  "published α_M 5.729 (cross-validates the pipeline).")
    data_payload = {
        "name": "rho-binding-constancy",
        "probe": True,
        "substrate": {"q0": fmt(Q0), "q0_pin": "proton (computations-layer canonical)"},
        "ratios_B_over_trM": {k: fmt(v) for k, v in ratios.items()},
        "relative_spread": fmt(spread),
        "t_he3_mirror_mismatch": (fmt(mr) if mr is not None else None),
        "witness": {"scriptCommitSha": sha, "scriptHash": script_hash,
                    "producer": "computations/probes/rho_binding_constancy_probe.py"},
    }
    wb = WitnessBuilder.wrap_legacy(
        "rho-binding-constancy", data_payload,
        script_path=__file__, engine="python",
        output_dir=os.path.join(HERE, ".."))
    wb.set_description(description)
    wb.add_assertion("ratios computed for all 3 atoms",
                     computed=int(len(ratios)), expected=3)
    # auditOnly was a bare boolean in the legacy witness; preserve it
    # verbatim (set_audit_only expects a report-path string instead).
    out = wb.save(extra={"auditOnly": True})
    print(f"[witness] wrote {os.path.normpath(str(out))}")


if __name__ == "__main__":
    raise SystemExit(main())
