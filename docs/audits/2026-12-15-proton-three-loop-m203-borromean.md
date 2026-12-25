# Proton law: 3-loop invariants of m203 and the Borromean rings give no 12 (owner card 2026-12-15)

Preregistration: `computations/probes/proton_three_loop_m203_borromean/PREREGISTRATION.md` (d7af382b7, before any S₃
run). Probe: `probe.py` (exact arithmetic in ℚ(√−d), Wick moments by recursion); results: `result_*.json`. 4 trials.

## Literature first
Dimofte–Garoufalidis, *The quantum content of the gluing equations*, Geom. Topol. 17 (2013): S₃ is well defined,
independent of the triangulation; 4₁: S₃ = −1/54. S₃ is computed here as the ħ² coefficient of the connected formal
Gaussian integral that their diagrams expand, with the quantum-dilogarithm vertices (B₁, B₂; B₃ = 0).

## Gates (all pass)
- G1: the ħ¹ coefficient reproduces the 2-loop diagram sum of PR 14842 for every labeling of 4₁, m203 and L6a4
  (equal in the √−d part, rational parts equal mod 1/24).
- G2: S₃(4₁) = −1/54 exactly, in two labelings.
- G3: S₃(m203) and S₃(L6a4) are the same in two labelings each.

## Result (negative)
| manifold | S₂ | S₃ | 6·S₃ |
|---|---|---|---|
| 4₁ = m004 (gate) | 11i/(72√3) | −1/54 | −1/9 |
| m203 = 6²₂ | 19i/(72√3) | −13/864 | −13/144 |
| L6a4 = Borromean | 25i/96 | −9/256 | −27/128 |

S₃ is rational for all three, as for 4₁, but small with 2- and 3-power denominators; none is ±12. The multi-cusp
construction (N − r edges plus r meridians) is checked by triangulation independence, not by a published value.

## Where this leaves the −12
Loop route closed through three loops: 1-loop torsion (PR 14723), S₂ (void for an integer, defined mod 1/24), S₃
(this note). Together with the chart, cone and 4₁ Habiro negatives (PR 14842), no weight-0 constant of the proton's
own manifolds tested so far gives 12. The honest remaining options are Option B (record 12 as a fitted weight-0 input,
with the proved two-pin relation) or a genuinely new source of a weight-0 class.
