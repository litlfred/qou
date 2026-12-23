"""W-specific structural-correction search for the RT chain.

Per PR #1119 finding: at q_0, N=2:
  Z/H ratio = 0.703 vs SM 0.729 → -3.54% deviation (strong)
  W/Z ratio = 0.627 vs SM 0.882 → -28.85% deviation (weak)
  W/H ratio = 0.441 vs SM 0.643 → -31.37% deviation (weak)

Z/H matches; W ratios diverge by ~30%. This probe searches for a
W-specific structural correction factor that closes the W/Z and W/H
ratios while preserving Z/H.

## Candidate corrections (multiplicative on W only)

  - twist-count k: |J_N(T(2,4))| · k for k ∈ {1, 2, 3, 4, 5, 6}
  - twist-power k^p: |J_N(T(2,4))| · k^p for p ∈ {-1, -0.5, 0.5, 1, 2}
  - genus correction g: T(2,4) genus = 1; W needs factor of g+offset
  - charge factor: W has charge ±1, Z=H=0; multiplicative ×|Q|
  - component-count: same for W, Z, H (= 2) — null
  - quantum dim [N]_q at different N for W vs Z+H

Hypothesis: the W has charge ±1 (Z, H neutral) — categorical correction
should reflect this difference. If the correction is ×k_twist or
×k^p, the substrate-natural value of k_twist that makes W/Z and W/H
match SM identifies the categorical structure.

## Method

For each candidate correction C_W applied to |J_2(T(2,4))|, compute
new W/Z and W/H ratios; find C_W minimizing total deviation across
both ratios (preserving Z/H untouched).

Status: EXPLORATORY (per local/production-vs-exploratory-discipline).
"""


# Path bridge (subdirectory refactor — Phase 1, 2026-06-02).
# Keeps flat-namespace imports (`from witness_base import …`)
# working from the `probes/` cluster subdirectory. The bridge
# module also puts every other cluster subdir on sys.path so
# cross-cluster bare-name imports resolve. Idempotent.
import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
del _sys, _Path, _bridge

import json
import subprocess
import sys
from pathlib import Path

import mpmath as mp
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from mpmath import mpc, mpf
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()

Q_0 = mpf(Q_50_DIGIT_STR)  # canonical 50-digit substrate pin
M_W_MEV = mpf("80379.0")
M_Z_MEV = mpf("91187.6")
M_H_MEV = mpf("125100.0")

RATIO_W_Z_EXP = M_W_MEV / M_Z_MEV  # 0.882
RATIO_W_H_EXP = M_W_MEV / M_H_MEV  # 0.643
RATIO_Z_H_EXP = M_Z_MEV / M_H_MEV  # 0.729


def quantum_integer(N: int, q):
    sq = mp.sqrt(q)
    sqi = mpf(1) / sq
    return (sq ** N - sqi ** N) / (sq - sqi)


def colored_jones_T2n(N: int, n: int, q) -> mpc:
    bracket_N = quantum_integer(N, q)
    if abs(bracket_N) < mpf("1e-40"):
        return mp.nan
    total = mpc(0)
    for j in range(N):
        exponent = mpf(n) * (N - 1 - 2 * j) * (N + 1 - 2 * j) / 4
        sign = (-1) ** j
        total += sign * q ** exponent
    return total / bracket_N


def main():
    print("W-specific structural-correction search")
    print(f"50-dps mpmath; q_0 = {Q_0}; N = 2 (best ratio match level)")
    print("=" * 80)

    # Base |J_2| values
    j_W = abs(colored_jones_T2n(2, 4, Q_0))
    j_Z = abs(colored_jones_T2n(2, 6, Q_0))
    j_H = abs(colored_jones_T2n(2, 8, Q_0))

    print(f"\nBase |J_2(T(2,k))| at q_0:")
    print(f"  W = T(2,4): {mp.nstr(j_W, 8)}")
    print(f"  Z = T(2,6): {mp.nstr(j_Z, 8)}")
    print(f"  H = T(2,8): {mp.nstr(j_H, 8)}")

    print(f"\nBase ratios (uncorrected):")
    print(f"  W/Z = {mp.nstr(j_W/j_Z, 6)} (target {mp.nstr(RATIO_W_Z_EXP, 6)}, dev {mp.nstr((j_W/j_Z - RATIO_W_Z_EXP)/RATIO_W_Z_EXP*100, 5)}%)")
    print(f"  Z/H = {mp.nstr(j_Z/j_H, 6)} (target {mp.nstr(RATIO_Z_H_EXP, 6)}, dev {mp.nstr((j_Z/j_H - RATIO_Z_H_EXP)/RATIO_Z_H_EXP*100, 5)}%)")
    print(f"  W/H = {mp.nstr(j_W/j_H, 6)} (target {mp.nstr(RATIO_W_H_EXP, 6)}, dev {mp.nstr((j_W/j_H - RATIO_W_H_EXP)/RATIO_W_H_EXP*100, 5)}%)")

    # Try candidate W-specific corrections
    print("\n" + "=" * 80)
    print("Candidate W-only corrections (Z, H untouched)")
    print("=" * 80)
    print(f"{'correction':<30} {'W_corrected':>12} {'W/Z':>9} {'dev W/Z':>9} {'W/H':>9} {'dev W/H':>9} {'sum |dev|':>10}")
    print("-" * 92)

    candidates = []

    # (a) Multiplicative k_twist for W only
    for label, C_W in [
        ("× 1 (baseline)", mpf(1)),
        ("× 2", mpf(2)),
        ("× 3", mpf(3)),
        ("× 4 (W twist count)", mpf(4)),
        ("× 6 (Z twist count)", mpf(6)),
        ("× 8 (H twist count)", mpf(8)),
        ("× √4 = 2 (W √twist)", mp.sqrt(4)),
        ("× √(4/6) (W/Z twist)", mp.sqrt(mpf(4)/6)),
        ("× 6/4 (Z/W twist)", mpf(6)/4),
        ("× 8/4 = 2 (H/W twist)", mpf(8)/4),
        ("× cos(θ_W) = 0.8816", mpf("0.8816")),
        ("× 1/2 (component count factor)", mpf(1)/2),
        ("× h(q_0) ≈ 0.2086", Q_0 - 1/Q_0),
        ("× [4]_q", abs(quantum_integer(4, Q_0))),
        ("× [4]_q / [2]_q", abs(quantum_integer(4, Q_0))/abs(quantum_integer(2, Q_0))),
        ("× 1.405 (empirical W/Z fit)", mpf("1.405")),
    ]:
        W_new = j_W * C_W
        wz_new = W_new / j_Z
        wh_new = W_new / j_H
        dev_wz = (wz_new - RATIO_W_Z_EXP) / RATIO_W_Z_EXP * 100
        dev_wh = (wh_new - RATIO_W_H_EXP) / RATIO_W_H_EXP * 100
        total = abs(dev_wz) + abs(dev_wh)
        candidates.append({
            "label": label,
            "C_W": mp.nstr(C_W, 50),
            "W_corrected": mp.nstr(W_new, 50),
            "W_over_Z_pred": mp.nstr(wz_new, 50),
            "W_over_H_pred": mp.nstr(wh_new, 50),
            "deviation_W_over_Z_pct": mp.nstr(dev_wz, 50),
            "deviation_W_over_H_pct": mp.nstr(dev_wh, 50),
            "total_abs_deviation_pct": mp.nstr(total, 50),
        })
        print(f"{label:<30} {mp.nstr(W_new, 6):>12} {mp.nstr(wz_new, 6):>9} {mp.nstr(dev_wz, 5):>9} {mp.nstr(wh_new, 6):>9} {mp.nstr(dev_wh, 5):>9} {mp.nstr(total, 6):>10}")

    candidates.sort(key=lambda x: mpf(x["total_abs_deviation_pct"]))
    print("\n" + "=" * 80)
    print("BEST W-correction candidates (sorted by total |deviation|)")
    print("=" * 80)
    for i, c in enumerate(candidates[:5]):
        print(f"  {i+1}. {c['label']:<30} C_W = {mp.nstr(mpf(c['C_W']), 6)}, total |dev| = {mp.nstr(mpf(c['total_abs_deviation_pct']), 5)}%")
        print(f"     → W/Z = {mp.nstr(mpf(c['W_over_Z_pred']), 6)} (dev {mp.nstr(mpf(c['deviation_W_over_Z_pct']), 5)}%)")
        print(f"     → W/H = {mp.nstr(mpf(c['W_over_H_pred']), 6)} (dev {mp.nstr(mpf(c['deviation_W_over_H_pct']), 5)}%)")

    # Direct solve: what C_W minimizes simultaneous dev?
    # Want: (j_W * C_W) / j_Z = RATIO_W_Z_EXP  ⟹  C_W = RATIO_W_Z_EXP * j_Z / j_W
    # Also: (j_W * C_W) / j_H = RATIO_W_H_EXP  ⟹  C_W = RATIO_W_H_EXP * j_H / j_W
    C_W_from_wz = RATIO_W_Z_EXP * j_Z / j_W
    C_W_from_wh = RATIO_W_H_EXP * j_H / j_W
    C_W_avg = (C_W_from_wz + C_W_from_wh) / 2
    C_W_diff = C_W_from_wh - C_W_from_wz
    print("\n" + "=" * 80)
    print("Direct solve: ideal W-correction for each constraint")
    print("=" * 80)
    print(f"  C_W from W/Z target: {mp.nstr(C_W_from_wz, 8)}")
    print(f"  C_W from W/H target: {mp.nstr(C_W_from_wh, 8)}")
    print(f"  Average:             {mp.nstr(C_W_avg, 8)}")
    print(f"  Difference:          {mp.nstr(C_W_diff, 8)}")
    print(f"  → If a single C_W satisfies both, the values should match.")
    print(f"  → Δ = {mp.nstr(abs(C_W_diff), 6)} suggests {'CONSISTENT' if abs(C_W_diff) < mpf('0.01') else 'SLIGHT INCONSISTENCY'}")

    # Witness
    witness = {
        "compute": "rt_route_w_specific_correction_probe",
        "description": (
            "W-specific multiplicative-correction search for the RT-chain "
            "Z/H-matches-but-W-diverges finding from PR #1119. Tests 16 "
            "candidate corrections (twist counts, quantum dimensions, "
            "trigonometric factors, etc.) applied to |J_2(T(2,4))| only. "
            "Identifies the best correction by total |deviation| on "
            "W/Z and W/H ratios."
        ),
        "parameters": {
            "precision": "mpfr",
            "dps": 50,
            "Q_0": str(Q_0),
            "N_color": 2,
            "base_J_W": mp.nstr(j_W, 50),
            "base_J_Z": mp.nstr(j_Z, 50),
            "base_J_H": mp.nstr(j_H, 50),
        },
        "uncorrected_ratios": {
            "W_over_Z_pred": mp.nstr(j_W / j_Z, 50),
            "W_over_Z_exp": mp.nstr(RATIO_W_Z_EXP, 50),
            "Z_over_H_pred": mp.nstr(j_Z / j_H, 50),
            "Z_over_H_exp": mp.nstr(RATIO_Z_H_EXP, 50),
            "W_over_H_pred": mp.nstr(j_W / j_H, 50),
            "W_over_H_exp": mp.nstr(RATIO_W_H_EXP, 50),
        },
        "candidate_corrections": candidates,
        "direct_solve": {
            "C_W_to_match_W_over_Z": mp.nstr(C_W_from_wz, 50),
            "C_W_to_match_W_over_H": mp.nstr(C_W_from_wh, 50),
            "C_W_average": mp.nstr(C_W_avg, 50),
            "C_W_difference": mp.nstr(C_W_diff, 50),
            "is_consistent_single_C_W": bool(abs(C_W_diff) < mpf("0.01")),
        },
        "interpretation": (
            "If a single C_W satisfies BOTH W/Z and W/H ratios (within "
            "small Δ), there exists a structurally-consistent W-only "
            "correction. The value of that C_W identifies the missing "
            "categorical factor. Candidates: charge ±1 (W has |Q|=1 vs "
            "Z, H neutral), twist count k=4 (T(2,4) vs T(2,6), T(2,8)), "
            "quantum dimensions, or trigonometric factors. If no single "
            "C_W works, the W's structural correction is more complex "
            "(e.g., depends on N or involves a non-multiplicative "
            "modification)."
        ),
        "status": "exploratory",
        "tags": [
            "rt-route",
            "w-correction",
            "electroweak",
            "ratio-mismatch",
            "structural-search",
        ],
        "scriptCommitSha": (
            subprocess.check_output(["git", "rev-parse", "HEAD"])
            .decode().strip()
        ),
    }
    out_path = Path(__file__).parent / "rt-route-w-specific-correction-probe.witness.json"
    import os as _os, sys as _sys  # noqa: E402 — P30 rollup (bean cmiy)
    _d = _os.path.dirname(_os.path.abspath(__file__))
    while _d != _os.path.dirname(_d) and not _os.path.isdir(_os.path.join(_d, "substrate")):
        _d = _os.path.dirname(_d)
    _sys.path.insert(0, _os.path.join(_d, "substrate"))
    from witness_base import WitnessBuilder  # noqa: E402
    WitnessBuilder.stamp_staleness_metadata(witness, script_path=__file__, engine="mpmath")
    witness["scriptFile"] = _os.path.basename(__file__)
    out_path.write_text(json.dumps(witness, indent=2, sort_keys=True, default=_mpf_strict_json_default) + "\n")
    print(f"\nWitness: {out_path.relative_to(Path.cwd())}")


if __name__ == "__main__":
    main()
