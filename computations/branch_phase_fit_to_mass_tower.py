#!/usr/bin/env python3
# archimedean_by_design: hypothesis-test script searching whether
#   sums of 2|sin(2π·k/5)| at the five branch phases of X_5 match
#   the missing prefactor in the mass-tower compute. The math.sin
#   calls are scalar but the entire script is exploratory branch-
#   phase fitting (matches the probe/audit/experiment exemption
#   spirit per AGENTS.md §7c). Tagging avoids per-site swap cascade
#   for what is effectively a numerical-experiment script.
"""
BRANCH-PHASE FIT TO MASS-TOWER MISSING PREFACTOR

Tests whether sums of 2|sin(2*pi*k/5)| at the five branch phases of
X_5 (y^2 = x^5 - 1) match the missing prefactor in
approach_1_multi_brane (ratio = rho_derived / rho_observed) from
tr-m-plus-tower-and-log.witness.json.

Hypothesis: at q -> 1 the Hecke energy q - q^{-1} degenerates;
replacing it with the commutative-limit form 2i sin(theta) at the
branch phases gives non-trivial commutative crossing weights.

See content block: rem:commutative-crossing-energy.

Usage:
    python3 computations/branch_phase_fit_to_mass_tower.py
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import mpmath as mp
import sys
from itertools import product
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))

from _precision import fmt
from witness_base import WitnessBuilder


def main() -> None:
    with mp.workdps(max(70, mp.mp.dps)):
        # ── Branch phases on the U(1) tube: theta_k = 2*pi*k/5 ────────
        phases = {f"k={k}": 2 * mp.pi * k / 5 for k in range(5)}
        mags = {f"k={k}": 2 * mp.fabs(mp.sin(t)) for k, t in
                zip(range(5), phases.values())}

        sin72 = 2 * mp.fabs(mp.sin(2 * mp.pi / 5))   # k=1, k=4
        sin144 = 2 * mp.fabs(mp.sin(4 * mp.pi / 5))  # k=2, k=3
        phi = (1 + mp.sqrt(5)) / 2

        # ── Observed ratios (from tr-m-plus-tower-and-log.witness.json) ──
        observed_mp = {
            "D":   {"A": 2, "Z": 1, "N": 1, "ratio": mp.mpf("3.052012052160693")},
            "T":   {"A": 3, "Z": 1, "N": 2, "ratio": mp.mpf("3.4763537648638594")},
            "3He": {"A": 3, "Z": 2, "N": 1, "ratio": mp.mpf("3.819245328124024")},
        }

        # ── Candidate predictions ──────────────────────────────────────
        candidates = {
            "sum_all_distinct (sin72+sin144)": sin72 + sin144,
            "2*sin72":                          2 * sin72,
            "2*sin144":                         2 * sin144,
            "sin72 + 2*sin144":                 sin72 + 2 * sin144,
            "2*sin72 + sin144":                 2 * sin72 + sin144,
            "(sin72+sin144) * phi/2":           (sin72 + sin144) * phi / 2,
            "avg of 3.078 and 3.804":           (sin72 + sin144 + 2 * sin72) / 2,
        }

        # ── Best integer (n1,n2) combinations n1*sin72 + n2*sin144 ────
        integer_best: dict[str, dict[str, int | str]] = {}
        for atom, info in observed_mp.items():
            target = info["ratio"]
            best: tuple[int | None, int | None, mp.mpf, mp.mpf] = (
                None, None, mp.inf, mp.mpf(0)
            )
            for n1, n2 in product(range(0, 5), range(0, 5)):
                if n1 == 0 and n2 == 0:
                    continue
                pred = n1 * sin72 + n2 * sin144
                err = mp.fabs(pred - target) / target
                if err < best[2]:
                    best = (n1, n2, err, pred)
            integer_best[atom] = {
                "n1": best[0], "n2": best[1],
                "predicted": fmt(best[3]),
                "err_pct": fmt(best[2] * 100),
                "formula": f"{best[0]}*sin72 + {best[1]}*sin144",
            }

        # ── Best-of-named-candidate fits ──────────────────────────────
        fits_mp = {}
        fits = {}
        for atom, info in observed_mp.items():
            target = info["ratio"]
            best_name, best_pred = min(
                candidates.items(), key=lambda kv: mp.fabs(kv[1] - target) / target
            )
            err_pct = (best_pred - target) / target * 100
            fits_mp[atom] = (target, best_name, best_pred, err_pct)
            fits[atom] = {
                "observed":       fmt(target),
                "best_candidate": best_name,
                "predicted":      fmt(best_pred),
                "err_pct":        fmt(err_pct),
            }

        observed_out = {
            atom: {
                "A": info["A"], "Z": info["Z"], "N": info["N"],
                "ratio": fmt(info["ratio"]),
            }
            for atom, info in observed_mp.items()
        }

        # ── Witness ────────────────────────────────────────────────────
        w = WitnessBuilder("branch-phase-fit-to-mass-tower", engine="python")
        w.set_description(
            "Tests whether sums of 2|sin(2*pi*k/5)| at the five branch phases "
            "of X_5 (y^2=x^5-1) match the missing prefactor in "
            "approach_1_multi_brane (ratio = rho_derived/rho_observed). "
            "Hypothesis: at q -> 1 the Hecke energy q - q^{-1} replaced by "
            "commutative-limit form 2i sin(theta) at branch phases."
        )
        w.set_content_block("rem:commutative-crossing-energy")
        w.add_parameter("phi", fmt(phi))
        w.add_parameter("sin72_2x", fmt(sin72))
        w.add_parameter("sin144_2x", fmt(sin144))
        w.add_parameter("sin72_over_sin144", fmt(sin72 / sin144))  # = phi exactly
        w.add_data("branch_phase_magnitudes", {k: fmt(v) for k, v in mags.items()})
        w.add_data("distinct_values",
                   {"2|sin(72)|": fmt(sin72), "2|sin(144)|": fmt(sin144)})
        w.add_data("observed_ratios", observed_out)
        w.add_data("candidates", {k: fmt(v) for k, v in candidates.items()})
        w.add_data("named_candidate_fits", fits)
        w.add_data("integer_combination_fits", integer_best)
        w.add_caveat(
            "Suggestive partial fit, not a derivation. D and 3He fit at "
            "<1%; T fits via interpolation only. Per-nucleon scaling "
            "A=2 -> A=3 not derived from first principles."
        )

        # Add per-atom assertions for fit-quality tracking (mpmath high-precision)
        for atom, (target, best_name, best_pred, _err_pct) in fits_mp.items():
            w.add_assertion(
                name=f"{atom}_branch_phase_fit",
                computed=mp.nstr(best_pred, 50),
                expected=str(target),
                tolerance="0.05",  # 5% — fit is suggestive, not exact
                source="approach_1_multi_brane (tr-m-plus-tower-and-log)",
            )

        out = w.save({
            "q0Anchor": "proton",
            "q0AnchorReason": "compares pentagon branch-phase combinations against proton-anchored mass-tower ratios from tr-m-plus-tower-and-log",
        })
        print(f"Witness: {out}")
        print(f"\nFits:")
        for atom, (target, best_name, best_pred, err_pct) in fits_mp.items():
            print(f"  {atom:>4}: observed={mp.nstr(target, 5)}  "
                  f"pred={mp.nstr(best_pred, 5)} ({best_name})  "
                  f"err={mp.nstr(err_pct, 4)}%")


if __name__ == "__main__":
    main()
