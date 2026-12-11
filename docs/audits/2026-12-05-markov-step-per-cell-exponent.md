# Does a Markov step per fused cell derive the exponent n_t/n_e? (scope a: reading supported, not derived)

**Date:** 2026-12-05 · **Preregistration:** [`PREREGISTRATION_MARKOV_CELLS.md`](../../computations/probes/edge_share_triangle_count/PREREGISTRATION_MARKOV_CELLS.md), committed before the run · **Probe:** `markov_cells_probe.py` · witness `markov-cells.witness.json` · follows [`2026-12-05-edge-share-by-triangle-count.md`](2026-12-05-edge-share-by-triangle-count.md) · 0 parameters, nothing wired.

## Literature
No held source gives a per-cell Markov weight for a complex; the Markov property itself (τ(xσₙ) = z τ(x), one step per added **strand**) is the corpus statement (`2026-12-05-potts-star-triangle-tait-weights`, PR 12113 Stokes walk). Searched the audits only (platform corpus search unavailable in this container).

## The argument being tested
If the weight of a complex is one Markov step z_D per cell, W = z_D^(n_cells), and the edge energy is additive, then the per-edge share is the geometric mean s = W^(1/n_e) = z_D^(n_cells/n_e). With n_cells = n_t this is N1 (the rule PR 12238 finds at 3.92 % mean over 2542 nuclei vs 6.11 % production). The assumption that carries it is **one step per triangle**; τ's own property gives one step per strand, so the argument does not derive the count from τ. It only reduces the exponent to a choice of cell count.

## Cell counts tested (A = 2..40, corpus Coulomb, uncapped edges + cells, shell 0; 275 nuclei with A ≥ 5)
M1 n_t (= N1) · M2 n_t + n_tet · M3 n_tet · M4 n_t − 3 n_tet (the four faces of a tetrahedron fused into one cell) · M5 n_t − n_tet.

| count | ²H / ³H / ³He / ⁴He | median signed (A≥5) | wins vs ½ | worst per-A median |
|---|---|---|---|---|
| ½ (R0) | −48.8 / −29.8 / −32.8 / −28.7 | −9.9 % | n/a | 17.9 % |
| z_D (R1) | −37.3 / −21.3 / −23.5 / −23.7 | −0.0 % | 73.5 % | 9.1 % |
| **M1 n_t** | **+2.4 / −3.6 / −4.0** / −18.8 | **+0.4 %** | 72.4 % | 8.4 % |
| **M2 n_t+n_tet** | +2.4 / −3.6 / −4.0 / −21.3 | +0.1 % | 73.1 % | **6.9 %** |
| M3 n_tet | +2.4 / +7.7 / +8.4 / **−9.8** | +26.0 % | 16.4 % | 31.6 % |
| M4 n_t−3n_tet | +2.4 / −3.6 / −4.0 / **−9.8** | +19.4 % | 30.6 % | 23.0 % |
| M5 n_t−n_tet | +2.4 / −3.6 / −4.0 / −16.0 | +6.0 % | 63.6 % | 11.8 % |

- **Declared predictions held:** M4 lifts ⁴He into 10 % (−9.8 %) and over-binds the bulk (+19 %); M3 fails the bulk; M1 and M2 as before.
- **Only M1 and M2 pass the bulk checks** (|median signed| ≤ 5 %, wins ≥ 60 %, band ≤ 10 %). Any count that discounts fused tetrahedra (M3, M4, M5) over-binds the bulk by +6 to +26 %, because it shrinks the exponent where n_t/n_e is already ≈ 1. **No variant fixes ⁴He and keeps the bulk**: the two requirements pull opposite ways.
- **The bulk limit does not distinguish counts:** for A ≥ ~28 n_t/n_e ≥ 1, so the share is z_D for M1 and M2 alike; the count only matters through the transition A = 3..24, where M1 and M2 differ by under 3 points.

## Verdict (scope a)
"One Markov step per triangle, geometric mean over the edges" reproduces N1 and is the best of five preregistered counts, but it is a reading: (i) τ's Markov property is per strand, not per triangle, so the count is assumed; (ii) counting tetrahedra as an extra cell (M2) is equally good, so the data do not fix the count; (iii) every count that would repair ⁴He over-binds the bulk. The exponent is not derived. What would derive it: a statement that completing a triangle adds exactly one crossing to the Markov word (then τ gives z_D per triangle) — checkable on the Tait-word of the complex, not done here. Option: do that word-level check next (cheap for A ≤ 8); default: N1 stays a supported shape (`EdgeShareIsMarkovPowerOfCells`, class only, no instance).
