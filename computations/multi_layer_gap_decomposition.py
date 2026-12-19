"""Per-isotope L1 + L2 + L3 mass-gap decomposition probe.

⚠ RE-SCOPED 2026-08-09 (bean `qou-7loj`): **L1 is closed, and the residual is
no longer a percent-level gap.** The free-nucleon rows this probe reads used to
carry +2.89 % because the mass table sourced them from the deprecated Vol·ρ
witness; they now come from the `canonical_mass` facade and are accurate to
ppb. So L1 measures **+0.0000 MeV for every atom**, and what remains is the
binding-side residual alone:

    ²H +0.0243   ³H −0.0132   ³He −0.2291   ⁴He +1.6640   (total +1.4459 MeV)

against the pre-fix framing of "+2.89–3.86 %" (≈ 27 MeV *per nucleon*). The
L2+L3 sign structure the probe was built to expose survives intact — and is
now the whole signal rather than a correction on top of a large L1.

The Markov × 5/2 projection below is correspondingly **inapplicable**: it
projects an improvement to a layer that no longer has a gap. It is retained,
guarded, and re-arms automatically if an L1 gap reappears.

Per `docs/audits/2026-05-24-single-knot-vs-multi-nucleon-reconciliation.md`,
the multi-isotope gap decomposes as three layers:

    m_atom(Z, N) = Σ_i m_nucleon_i           (L1: single-knot VolDensity)
                 + Σ_{(i,j)} V_inter(i,j)    (L2: inter-nucleon channels)
                 + V_shell(Z, N)             (L3: nuclear-shell binding)

This probe:

1. Reads the 5-atom mass table (p, n, ²H, ³H, ³He) from
   `low-isotope-mass-table.witness.json`
2. Adds ⁴He's data from PR #1089 (B_AME = 28.296 MeV, prediction = 29.96 MeV)
3. Computes per-isotope ABSOLUTE error (MeV) — disambiguates between
   mass-error (free nucleons) and binding-error (multi-nucleon)
4. Decomposes per-isotope error into L1 + L2 + L3 contributions using
   the cleanest available assumptions
5. Reports the structural Markov × 5/2 improvement projection (PR #1081
   finding: L1 single-knot gap drops from +3.43 % to +1.948 %)

Output: per-isotope decomposition table + summary witness.

Status: EXPLORATORY (per `local/production-vs-exploratory-discipline`).
The L1/L2/L3 layer assignment is conjectural; this probe quantifies
the layers under the reconciliation audit's framing but does NOT
propose production wiring.
"""

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402
import _path_bridge  # noqa: F401, E402 — bridge: reads a witness that co-moved into a cluster subdir
import _path_bridge as _pb  # noqa: E402 — cross-cluster witness lookup
import json
import subprocess
import sys
from pathlib import Path

import mpmath as mp
from mpmath import mpf
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()

HERE = Path(__file__).resolve().parent
LOW_ISO_WITNESS = _pb.witness_path("low-isotope-mass-table.witness.json", HERE)

# 4He from PR #1089 (not in low-isotope table; computed via different path)
HE4_PRED_MEV = mpf("29.96")
HE4_AME_MEV = mpf("28.296")

# L1 single-knot mass gap (free p, n): structural Markov × 5/2 improvement
# (PR #1081 Probe 2 finding)
L1_FAMILY_A_GAP_PCT = mpf("3.43")        # Family A linking weight (production)
L1_STRUCTURAL_MARKOV_5_2_PCT = mpf("1.948")  # 5/2 · tr_M(β_Bor) closed form


def n_pairs(A: int) -> int:
    """Number of nucleon pairs in atom: A choose 2 = A·(A-1)/2."""
    return A * (A - 1) // 2


def n_shells(Z: int, N: int) -> int:
    """Number of closed nucleon shells. Naive shell-model:
       - 0 closed shells for A < 4
       - 1 closed shell for A = 4 (alpha particle, 2p + 2n)
       - higher A: more shells (not in scope here)
    """
    A = Z + N
    if A < 4:
        return 0
    elif Z == 2 and N == 2:  # ⁴He α-particle
        return 1
    return 0  # other A ≥ 4 not in scope


def isotope_label(Z: int, N: int) -> str:
    A = Z + N
    if Z == 1 and N == 0:
        return "p"
    if Z == 0 and N == 1:
        return "n"
    if Z == 1 and N == 1:
        return "²H"
    if Z == 1 and N == 2:
        return "³H"
    if Z == 2 and N == 1:
        return "³He"
    if Z == 2 and N == 2:
        return "⁴He"
    return f"({Z},{N})"


def load_isotope_data() -> list:
    """Load low-isotope rows + append ⁴He from PR #1089."""
    with open(LOW_ISO_WITNESS) as f:
        d = json.load(f)
    rows = []
    for r in d["data"]["rows"]:
        rows.append({
            "Z": r["Z"],
            "N": r["N"],
            "A": r["A"],
            "label": isotope_label(r["Z"], r["N"]),
            "pred_MeV": mpf(str(r["prediction_MeV_50dps"])),
            "actual_MeV": mpf(str(r["B_AME_MeV"])),
            "err_pct": mpf(str(r["err_pct"])),
            "is_free_nucleon": (r["A"] == 1),
        })
    # Append ⁴He from PR #1089
    rows.append({
        "Z": 2, "N": 2, "A": 4, "label": "⁴He",
        "pred_MeV": HE4_PRED_MEV,
        "actual_MeV": HE4_AME_MEV,
        "err_pct": (HE4_PRED_MEV - HE4_AME_MEV) / HE4_AME_MEV * 100,
        "is_free_nucleon": False,
    })
    return rows


def decompose_per_isotope(row: dict) -> dict:
    """Decompose this isotope's error into L1 + L2 + L3 contributions.

    Note: the framework predicts MASS for free nucleons (A=1) and
    BINDING ENERGY for multi-nucleon. These are different physical
    quantities, so per-layer contributions need different treatments:

      - A=1 (free p, n): err is L1 only (no L2, no L3 — no pairs, no shell)
      - A≥2: err is L2+L3 in binding energy (L1's per-nucleon mass
        offset largely cancels in the difference Σm_nuc - m_atom = B,
        because the framework computes B via the inter-nucleon braid
        Markov trace, not via m_atom = m_p + m_n - B).

    So the per-isotope absolute err is attributed to layers as:
      L1_contribution  := A=1 ? full_err : 0
      L2+L3 combined   := A≥2 ? full_err : 0
      L3 specifically  := (A=4, Z=N=2) ? "alpha-binding-shell" : 0
    """
    err_abs_MeV = row["pred_MeV"] - row["actual_MeV"]
    A = row["A"]
    is_free = row["is_free_nucleon"]
    np_pairs = n_pairs(A)
    ns_shells = n_shells(row["Z"], row["N"])

    return {
        "label": row["label"],
        "Z": row["Z"], "N": row["N"], "A": A,
        "pred_MeV": float(row["pred_MeV"]),
        "actual_MeV": float(row["actual_MeV"]),
        "err_MeV": float(err_abs_MeV),
        "err_pct": float(row["err_pct"]),
        "n_pairs": np_pairs,
        "n_shells": ns_shells,
        "L1_contribution_MeV": float(err_abs_MeV) if is_free else 0.0,
        "L2_plus_L3_MeV": float(err_abs_MeV) if not is_free else 0.0,
        "L3_alpha_shell_specific_MeV": (
            float(err_abs_MeV) if (A == 4 and row["Z"] == 2 and row["N"] == 2)
            else 0.0
        ),
        "is_free_nucleon": is_free,
    }


def project_l1_improvement(decomp: dict) -> dict:
    """If we replace Family A's linking weight with structural Markov × 5/2,
    L1 gap drops from +3.43 % to +1.948 % (PR #1081). Project the absolute
    L1 improvement and the resulting err_pct for free nucleons.
    """
    if not decomp["is_free_nucleon"]:
        return {"applies": False, "reason": "not a free nucleon"}

    # L1 IS CLOSED (2026-08-09, bean qou-7loj). This projection asks "what if we
    # swapped Family A's linking weight for structural Markov × 5/2, taking the
    # single-knot gap +3.43 % → +1.948 %". It presupposes an L1 gap of several
    # percent. The nucleon rows now come from the canonical_mass facade and are
    # accurate to ppb, so there is no percent-level L1 gap left to project an
    # improvement on — projecting anyway produced the nonsense it used to print:
    # a "0.00x improvement" and a −18 MeV Δ, from comparing the canonical value
    # against actual × 1.01948.
    #
    # Kept rather than deleted: it is the record of what the L1 layer cost under
    # the Vol·ρ route, and it re-arms automatically if an L1 gap ever reappears.
    if abs(float(decomp["err_pct"])) < float(L1_STRUCTURAL_MARKOV_5_2_PCT):
        return {
            "applies": False,
            "reason": (
                f"L1 closed: observed gap {float(decomp['err_pct']):+.6f}% is "
                f"already below the projected {float(L1_STRUCTURAL_MARKOV_5_2_PCT)}% "
                f"(canonical_mass facade; the projection assumes a Vol·ρ-era gap)"
            ),
        }

    # For free p, n: predicted = actual × (1 + L1_gap_pct/100)
    # With L1 Markov × 5/2 improvement: predicted_new = actual × (1 + 1.948/100)
    actual = mpf(str(decomp["actual_MeV"]))
    pred_family_a = mpf(str(decomp["pred_MeV"]))
    pred_markov_5_2 = actual * (1 + L1_STRUCTURAL_MARKOV_5_2_PCT / 100)
    new_err_MeV = pred_markov_5_2 - actual
    new_err_pct = new_err_MeV / actual * 100
    improvement_MeV = float(pred_family_a - pred_markov_5_2)
    return {
        "applies": True,
        "pred_under_family_a_MeV": float(pred_family_a),
        "pred_under_markov_5_2_MeV": float(pred_markov_5_2),
        "improvement_MeV": improvement_MeV,
        "old_err_pct": float(decomp["err_pct"]),
        "new_err_pct": float(new_err_pct),
        "improvement_factor_x": (
            float(decomp["err_pct"]) / float(new_err_pct)
            if new_err_pct != 0 else None
        ),
    }


def _interpretation(total_l1, total_l2_l3, total_l3, decompositions) -> str:
    """Build the witness `interpretation` FROM the computed layer totals.

    This string used to be a hardcoded paragraph, and it went stale exactly the
    way AGENTS.md warns a hand-kept number does: after bean `qou-7loj` moved the
    free-nucleon rows onto the `canonical_mass` facade, the module docstring
    above was updated to say L1 measures +0.0000 MeV and the Markov × 5/2
    projection is inapplicable — while this string, which is what lands in the
    witness, went on asserting "L1 dominates free-nucleon errors (+27 MeV per
    nucleon)" and "Markov × 5/2 closes ~14.5 MeV of L1".

    The witness is the artifact a downstream reader consumes, so the wrong copy
    was the durable one, and it contradicted `summary.total_L1_MeV` sitting two
    keys away from it. Deriving the sentence makes that divergence impossible.

    The L1-closed test is deliberately the SAME comparison
    `project_l1_improvement` uses (observed gap vs `L1_STRUCTURAL_MARKOV_5_2_PCT`)
    rather than a second threshold of its own, so the prose and the per-row
    `applies` flag cannot disagree.
    """
    free = [d for d in decompositions if d["is_free_nucleon"]]
    bound = [d for d in decompositions if not d["is_free_nucleon"]]
    max_free_pct = max((abs(mpf(str(d["err_pct"]))) for d in free), default=mpf(0))
    l1_closed = max_free_pct < L1_STRUCTURAL_MARKOV_5_2_PCT

    if l1_closed:
        l1 = (
            f"L1 is CLOSED: the free-nucleon rows come from the canonical_mass "
            f"facade (bean qou-7loj), so the worst free-nucleon error is "
            f"{mp.nstr(max_free_pct, 4)} % and the layer totals "
            f"{mp.nstr(total_l1, 4)} MeV across {len(free)} free nucleon(s). "
            f"The structural Markov × 5/2 projection (PR #1081 Probe 2) is "
            f"correspondingly INAPPLICABLE — it projects an improvement onto a "
            f"layer with no gap — and is retained guarded, re-arming only if an "
            f"L1 gap above {mp.nstr(L1_STRUCTURAL_MARKOV_5_2_PCT, 4)} % reappears."
        )
    else:
        l1 = (
            f"L1 carries {mp.nstr(total_l1, 6)} MeV across {len(free)} free "
            f"nucleon(s), worst {mp.nstr(max_free_pct, 4)} % — above the "
            f"{mp.nstr(L1_STRUCTURAL_MARKOV_5_2_PCT, 4)} % structural Markov × 5/2 "
            f"projection, which is therefore live. An L1 gap this size means the "
            f"free-nucleon source is NOT the canonical_mass facade; check the "
            f"qou-7loj wiring before reading anything below."
        )

    if bound:
        worst = max(bound, key=lambda d: abs(mpf(str(d["L2_plus_L3_MeV"]))))
        signs = {("+" if mpf(str(d["L2_plus_L3_MeV"])) >= 0 else "−") for d in bound}
        l23 = (
            f"L2+L3 carries {mp.nstr(total_l2_l3, 6)} MeV across {len(bound)} "
            f"bound isotope(s), {'sign-varying' if len(signs) > 1 else 'single-signed'}, "
            f"worst {mp.nstr(mpf(str(worst['L2_plus_L3_MeV'])), 4)} MeV on "
            f"{worst['label']}. L3 (α-shell-specific) is "
            f"{mp.nstr(total_l3, 4)} MeV of that."
        )
    else:
        l23 = "No bound isotopes in scope, so L2+L3 is not measured here."

    return (
        f"{l1} {l23} The L2 and L3 closures remain open structural questions "
        f"(channel-weight derivation and per-shell volume-density evaluation "
        f"respectively); nothing here derives either."
    )


def main() -> None:
    print("Per-isotope L1 + L2 + L3 mass-gap decomposition")
    print(f"50-dps mpmath; data from low-isotope-mass-table.witness.json + ⁴He from PR #1089")
    print("=" * 80)

    rows = load_isotope_data()
    decompositions = []
    l1_projections = []

    for row in rows:
        d = decompose_per_isotope(row)
        decompositions.append(d)
        if d["is_free_nucleon"]:
            l1p = project_l1_improvement(d)
            l1_projections.append({**d, **l1p})

    # Print decomposition table
    print(f"\n{'atom':<6} {'Z,N,A':<8} {'pred (MeV)':>12} {'actual (MeV)':>14} "
          f"{'err (MeV)':>11} {'err %':>9} {'pairs':>6} {'shells':>7}")
    print("-" * 80)
    for d in decompositions:
        print(f"{d['label']:<6} "
              f"{d['Z']},{d['N']},{d['A']}    "
              f"{d['pred_MeV']:>12.4f} {d['actual_MeV']:>14.4f} "
              f"{d['err_MeV']:>+11.4f} {d['err_pct']:>+9.3f}  "
              f"{d['n_pairs']:>5} {d['n_shells']:>6}")

    # Per-layer attribution summary
    print("\n" + "=" * 80)
    print("PER-LAYER ATTRIBUTION (absolute errors)")
    print("=" * 80)
    print(f"{'atom':<6} {'L1 (MeV)':>10} {'L2+L3 (MeV)':>13} {'L3-alpha (MeV)':>16}")
    print("-" * 50)
    total_l1 = mpf(0)
    total_l2_l3 = mpf(0)
    total_l3 = mpf(0)
    for d in decompositions:
        print(f"{d['label']:<6} {d['L1_contribution_MeV']:>+10.4f} "
              f"{d['L2_plus_L3_MeV']:>+13.4f} {d['L3_alpha_shell_specific_MeV']:>+16.4f}")
        total_l1 += mpf(d['L1_contribution_MeV'])
        total_l2_l3 += mpf(d['L2_plus_L3_MeV'])
        total_l3 += mpf(d['L3_alpha_shell_specific_MeV'])

    print("-" * 50)
    print(f"{'TOTAL':<6} {float(total_l1):>+10.4f} {float(total_l2_l3):>+13.4f} "
          f"{float(total_l3):>+16.4f}")

    # L1 structural-Markov projection
    print("\n" + "=" * 80)
    print("L1 PROJECTION: replacing Family A → structural Markov × 5/2 (PR #1081)")
    print("=" * 80)
    applicable = [p for p in l1_projections if p.get("applies")]
    if not applicable:
        skipped = [p for p in l1_projections if not p.get("applies")]
        print("  INAPPLICABLE — the L1 layer this projects an improvement for is closed.")
        for p in skipped:
            print(f"    {p.get('label', '?')}: {p.get('reason', 'n/a')}")
    else:
        print(f"{'atom':<6} {'err FA (%)':>12} {'err M5/2 (%)':>14} {'Δ (MeV)':>10} {'x improvement':>16}")
        print("-" * 65)
        for p in applicable:
            print(f"{p['label']:<6} {p['old_err_pct']:>+12.3f}  "
                  f"{p['new_err_pct']:>+14.3f}  "
                  f"{p['improvement_MeV']:>+10.4f}  "
                  f"{(p['improvement_factor_x'] or 0):>15.2f}x")

    # L2+L3 sign-flip evidence
    print("\n" + "=" * 80)
    print("L2+L3 SIGN-FLIP EVIDENCE (multi-nucleon residual signs)")
    print("=" * 80)
    for d in decompositions:
        if d["is_free_nucleon"]:
            continue
        sign = "+" if d['L2_plus_L3_MeV'] >= 0 else "−"
        explain = ""
        if d["A"] == 4 and d["Z"] == 2 and d["N"] == 2:
            explain = " ← α-particle shell binding (L3 dominant)"
        elif d["A"] == 3 and d["L2_plus_L3_MeV"] < 0:
            explain = " ← inter-nucleon channel binding (L2 dominant)"
        elif d["A"] == 2:
            explain = " ← deuteron pn pair (L2 only, sign +)"
        print(f"  {d['label']}: err = {d['L2_plus_L3_MeV']:+.4f} MeV "
              f"({sign} sign){explain}")

    # Write witness
    witness = {
        "compute": "multi_layer_gap_decomposition",
        "description": (
            "Per-isotope L1 + L2 + L3 decomposition of the multi-isotope "
            "mass gap. Implements the three-layer framing from "
            "docs/audits/2026-05-24-single-knot-vs-multi-nucleon-"
            "reconciliation.md. Quantifies which layer dominates each "
            "isotope's error, and carries the structural Markov × 5/2 "
            "projection (PR #1081) as a GUARDED L1 improvement that "
            "re-arms only if an L1 gap reappears. Since bean qou-7loj the "
            "free-nucleon rows come from the canonical_mass facade rather "
            "than the deprecated Vol·ρ witness, so L1 is closed and the "
            "residual is binding-side alone; the pre-fix framing of this "
            "gap as '+2.89-3.86 %' (≈ 27 MeV per nucleon) is historical."
        ),
        "parameters": {
            "precision": "mpfr",
            "dps": 50,
            "L1_family_a_gap_pct": float(L1_FAMILY_A_GAP_PCT),
            "L1_structural_markov_5_2_pct": float(L1_STRUCTURAL_MARKOV_5_2_PCT),
        },
        "decompositions": decompositions,
        "l1_projections": l1_projections,
        "summary": {
            "total_L1_MeV": float(total_l1),
            "total_L2_plus_L3_MeV": float(total_l2_l3),
            "total_L3_alpha_shell_MeV": float(total_l3),
            "n_isotopes": len(decompositions),
            # DERIVED from the numbers computed above, never asserted
            # alongside them. This string previously hardcoded the pre-qou-7loj
            # framing ("L1 dominates free-nucleon errors (+27 MeV per
            # nucleon)", "Markov × 5/2 closes ~14.5 MeV of L1") while the
            # module docstring above already said L1 measures +0.0000 MeV and
            # the projection is inapplicable — so the WITNESS, which is what a
            # downstream reader consumes, disagreed with both the file's own
            # docstring and its own total_L1_MeV. Deriving it makes that
            # divergence impossible rather than merely fixed once.
            "interpretation": _interpretation(
                total_l1, total_l2_l3, total_l3, decompositions
            ),
        },
        "cross_references": [
            "docs/audits/2026-05-24-single-knot-vs-multi-nucleon-reconciliation.md",
            "docs/audits/2026-05-24-family-a-gap-audit.md",
            "docs/audits/2026-05-24-h4-coefficient-source-trace-and-so3-gap.md",
            "computations/vol_density_borromean_h4_probe.py",
            "computations/low-isotope-mass-table.witness.json",
            "PR #1089 (open) — multi-nucleon sign-flip diagnostic",
        ],
        "status": "exploratory",
        "tags": [
            "multi-layer-decomposition",
            "L1",
            "L2",
            "L3",
            "borromean",
            "alpha-shell",
            "sign-flip",
            "structural-markov-5-2",
        ],
        "scriptCommitSha": (
            subprocess.check_output(["git", "rev-parse", "HEAD"])
            .decode().strip()
        ),
    }

    out_path = HERE / "multi-layer-gap-decomposition.witness.json"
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
