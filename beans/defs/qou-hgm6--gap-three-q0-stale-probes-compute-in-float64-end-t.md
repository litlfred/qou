---
# qou-hgm6
$schema: bean/1.0.0
title: 'GAP: three q0-stale probes compute in float64 end-to-end — the literal cannot be drained without fixing that first'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-09-04T02:45:28Z
updated_at: 2026-12-23T06:52:00Z
parent: qou-2002
---

Found while draining `qou-3f7a`'s q0-value drift (2026-09-04).

## The finding

Five of the ten NEW-stale q0 sites were **not stale witnesses at all** — they are
**hardcoded retired-pin literals in the producers**. The drift audit's own
instruction is *"fix by RE-RUNNING THE PRODUCER, never by hand-editing the
number"*, and for a hardcoded literal **that remedy cannot work**: re-running
reproduces the literal faithfully. Measured — I re-ran all of them and the audit
still flagged the same files.

| producer | line | literal | arithmetic |
|---|---|---|---|
| `probes/rho_f_categorical_probe.py` | 145 | `_mp.mpf("1.1099785955573347")` | mpmath — **fixed** |
| `mu_p_pin_sensitivity_map.py` | 57 | `mpf("1.1099785955573347")` | mpmath — **fixed** |
| `probes/rho_binding_constancy_probe.py` | 25 | `1.10997859555733471` | **float64** |
| `a3_magnitude_berezinian_crossterm_probe.py` | 41 | `1.1099785955573347` | **float64** |
| `probes/saddle_offset_zero_location_probe.py` | 80 | 60-digit literal | **float64** |

The two mpmath ones are fixed (live value from `q_muon_at()`). **The three float64
ones are deliberately NOT fixed**, and that is what this bean is for.

## Why swapping their literal would be laundering

These three import **no mpmath at all** — measured: `mpmath=0` in each;
`a3` uses 3 `math.*` ops, `saddle_offset` 4 plus `Fraction`,
`rho_binding_constancy` delegates. They compute in float64 end to end.

Replacing one float literal with another would **drain the audit while leaving
the defect**, which is exactly the "hand-edit a number to make a gate green"
AGENTS.md bans. The literal is a symptom; the arithmetic is the defect.

## The purest instance, measured

`saddle_offset_zero_location_probe.py:80` assigns a **60-digit** literal to a bare
Python name:

    Q0 = 1.10997859555733471989976322048322502665620840878015405145269

    as a Python float : 1.1099785955573347
    digits retained   : 16

The author wrote 60 digits of intent and got **16**. This is the float64-padding
trap `_precision.py`'s own docstring warns about, in source form rather than at
serialization: *"the number reads as measured while carrying ~15 significant
digits"*.

## What the fix requires

Convert all three to `mpmath` end to end (`set_compute_dps()`, `mpf` throughout,
`fmt` at serialization) and take q0 from `q_parameter`. That **will move their
numbers** — by the float64→50dps difference as well as the 0.0769 ppb re-pin — so
each needs its verdict re-checked, not just a green gate.

## Not decided here

Two of them stamp `q0Anchor: independent` (`a3-magnitude-berezinian-crossterm`,
`rho-f-categorical-probe`) while demonstrably carrying a q0 into their witness.
That label is the subject of bean `qou-324i` (in-progress, sibling claim) and is
deliberately left alone.

## Also blocked, for different reasons

- `hadron-knot-table` — the last `Q0_FLIP` on main. Its producer is out of reach:
  measured >7200 s reaching atom 4 of 19, deuterium alone ≥7170 s.
- `_deprecated/alpha-high-precision` — deprecated tree.

## 2026-11-16 — 50-dps Saddle-Offset Quadratic Root, Berezinian Lift, & rho_binding Constancy Formalized (PR #8169)

- **Lean 4 formalization** (`folio/quantum-observable-universe/lean/QOU/MassTheory/PlancherelNormalisationAndScaleBounds.lean`, `0` `sorry`):
  - `discriminant_193_rational_bracket` & `saddleQuadPoly_at_qQuadRoot_and_bounds`: proves `q_quad = (-9 + √193)/56 ∈ (0.087, 0.088)` is an exact root of `1 - 9q - 28q² = 0`.
  - `berezinianEvenLift_fit_and_residual`: proves zero-mixing lift `= 1`, exact surjectivity fit witness `B* = A(1 - r*)D C⁻¹`, and residual formula.
  - `rho_binding_mirror_mismatch_zero_of_universal`: proves mirror ratio cancellation under a single universal `α_M`.
- **50-dps verification probe**: `computations/probes/plancherel_normalisation_and_scale_bounds_probe.py` and `computations/probes/plancherel-normalisation-and-scale-bounds-probe.witness.json` (PR `litlfred/qou#8169`, head `32d6039de208cfa3dab898932c88023a55ef3267`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22 drain lane D3 (thread "Prove the 3D binding network conjectures"): re-measured, fix prepared

On main 34df18fb90d two of the three float64 producers are already fixed: `probes/rho_binding_constancy_probe.py` and `probes/saddle_offset_zero_location_probe.py` import mpmath and read `Q_MP` (their comments record the retired literal). The third, `a3_magnitude_berezinian_crossterm_probe.py`, still computes in float64 (`Q0 = float(Q_50_DIGIT_STR)`, `math.log2`). Converted to mpmath at dps 50 with string serialisation; re-run gives the same verdict (0/13 natural readings land r*, fit witness exact). Patch at `/mnt/project-files/drain-d3-2026-12-22/qou-hgm6-a3-mpmath.patch`; PR follows once PR 14961 frees the thread branch.

## 2026-12-22 one of three done (thread "Prove the 3D binding network conjectures")

`computations/a3_magnitude_berezinian_crossterm_probe.py` now uses exact rational arithmetic (PR #17247, issue #17246); same verdict. The other two probes are untouched; claim released.

- **2026-12-23 (antigravity swarm):** Claimed (`todo -> in-progress`) to upgrade the 3 end-to-end float64 q0-stale probes (`rho_binding_constancy_probe.py`, `a3_magnitude_berezinian_crossterm_probe.py`, `saddle_offset_zero_location_probe.py`) to full arbitrary-precision `mpmath`/exact arithmetic with canonical `q0` provenance.
- **2026-12-23 Full Resolution (`#17983`, head `d4f13b881f15`, Ready, Refs `#17972`):** Verified `a3_magnitude_berezinian_crossterm_probe.py` already exact on `main` (`#17247`), and upgraded both remaining end-to-end float64 probes (`rho_binding_constancy_probe.py` `5 -> 0` raw f64 + 10x faster 70-dps Wenzl bridge; `saddle_offset_zero_location_probe.py` `32 -> 0` raw f64 via `exact_algebraic.real_roots_mp` at 70 dps; total **-37 raw f64 fields**; 9/9 QA gates + `KG-UPDATE: PASS`, 0 overlaps across 235 open PRs).

- **2026-12-23T06:52:00Z (antigravity swarm):** Completed — PR `#17983` merged onto `origin/main` (commit `068154111`), and linked GitHub Issue `#17972` closed.
