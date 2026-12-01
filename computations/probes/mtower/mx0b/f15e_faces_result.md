# F15e result: faces, not edges (⁴He)

- Pre-registration: `f15e_faces_preregistration.md` (commit 695eb9eb1, before any proof).
- Lean: `QOU/MassTheory/MTower/FaceTerms.lean`. No `sorry`; standard axioms only.
- No numerics. Nothing adopted (#10604). The pasted "4 × 3.74 MeV" per-face constant is fitted
  and REJECTED.

## Verdicts

| Hypothesis | Verdict | Lean |
|---|---|---|
| F1: face counting vs. the pairwise caps | **Faces DO lift the caps.** PSD face terms keep convexity and submodularity, so the bound is edges plus faces: `B(K_A) ≤ C(A,2) b_e + C(A,3) b_f`. That gives `B(3)/B(2) ≤ 3 + b_f/b_e` and `B(4)/B(2) ≤ 6 + 4 b_f/b_e`. The pairwise caps 3 and 6 are replaced by caps set by the face/edge gain ratio `b_f/b_e`. A single face's gain `ln(1 + w f·X⁻¹f)` grows without bound in its weight `w` (argued, not in Lean), so nothing caps the ratio until `w` is fixed. | `sub_edges_faces` (corollary of `sub_pairwise`, #10620), `ratio_K3_faces`, `ratio_K4_faces` |
| F2: the closed `H₂` cycle | **It reduces; it cannot enhance.** The four oriented face boundaries of the tetrahedron satisfy `∂f₁₂₃ − ∂f₀₂₃ + ∂f₀₁₃ − ∂f₀₁₂ = 0`. In the edge reading the four face terms therefore span at most 3 directions, and submodularity keeps the face gain at or below `4 b_f`. | `tetra_two_cycle`, `tetra_face_dependent` |
| F3: what AME would need (comparison only) | **A necessary condition, not a fit.** A ratio `B(4)/B(2) ≥ r₄` forces `b_f/b_e ≥ (r₄ − 6)/4`, and `B(3)/B(2) ≥ r₃` forces `b_f/b_e ≥ r₃ − 3`. With AME `r₃ = 3.813` and `r₄ = 12.72`, a face must gain at least 0.81× and 1.68× a pair respectively. These are only lower bounds from upper caps. Reaching AME is not shown. | `needs_face_ratio` |
| F4: a derived Bring 2-cell weight in the corpus | **None.** The corpus Bring cochain complex uses unit inner products (`bring54_cochain_complex_probe.py`, `bring_discrete_harmonics_probe.py`, `photon_jet_spectral/bring_map_hodge_probe.py`). A unit weight is a convention, not a derivation. | — |

## Verdict

**OPEN-with-route.** The pairwise no-gos of F15/F15c/F15d do not survive 3-body face terms. Face
counting lifts the caps, and the size of the lift is set entirely by the face weight relative to
the edge weight. No derived face weight exists, so no ratio is predicted.

Route: derive `W₂`, the 2-cell weight, from the corpus. Candidates (to be investigated, none
adopted):
- the `q`-6j / tetrahedral weight of a face (the same data as the colour ladder's hyperbolic
  angles);
- the Bring `(2,4,5)` 2-cell weight from its Hodge structure with a derived (non-unit) metric.

Any derived `W₂` must then pass `needs_face_ratio` against AME (`b_f/b_e ≥ 1.68`) to have a chance
at ⁴He.

## Stop-condition test (the lead's 14:07Z rule: corpus constants and topological counts only)

- Pre-registration: `f15e_stop_preregistration.md` (5f66ce77a, before any computation).
- Probe: `f15e_stop_probe.py`, with output in `f15e_stop_probe.out.txt` (mpmath, 50 digits).
- Lean: `FaceTerms.lean`. No `sorry`; standard axioms only.

**The parameter-free model.** The slot modes are the edge modes of the unit-weight Hodge
1-Laplacian on the 2-skeleton of the nucleon simplex. Unit weights are the corpus convention for
its Bring cochain complexes, so no per-face constant enters.
- **Spectrum (S1, Lean `hodge_K3`, `hodge_K4`).** With all faces, `L₁ = A·I`. So
  `B(2) = g(2c)`, `B(3) = 3g(3c)` and `B(4) = 6g(4c)`.
- **Caps (S2, Lean `hodge_faces_caps`).** `B(3)/B(2) < 4.5` and `B(4)/B(2) < 12` at EVERY
  scale. The ⁴He ratio in this reading is therefore capped at 12, below AME's 12.72.

**The ratios exactly as they come out, at `q₀`, at the three corpus scales (no tuning):**

| scale `(s, c)` | faces: ³H/²H | faces: ⁴He/²H | edges only: ³H/²H | edges only: ⁴He/²H |
|---|---|---|---|---|
| `(m², 1)`, T's normalisation | 4.0517 | 9.9060 | 2.7011 | 4.9530 |
| `(2t, 1/t)`, Kenyon strip | 3.6184 | 8.1990 | 2.4122 | 4.0995 |
| `(0, 1)`, ungrounded | 4.0501 | 9.8994 | 2.7001 | 4.9497 |
| AME (comparison only) | 3.8128 | 12.7196 | 3.8128 | 12.7196 |

**Verdict under the stop condition.**
- The faces roughly double the ⁴He ratio (from about 5 to about 10) and push ³H past 3 (to
  3.6–4.1). No parameter-free reading reaches the measured values.
- ⁴He is capped at 12 for every scale.
- ³H brackets 3.813 across the scales but does not hit it at any of them.

So the ⁴He binding stays **OPEN**. For positive semidefinite 2-cells, the bound is now recorded
as a proved negative:
- `resolvent_convex` and `sub_edges_faces` give the edges-plus-faces cap.
- With the corpus's unit cell weights, `hodge_faces_caps` gives `< 12`.
- A larger ⁴He ratio would need a derived face weight with `b_f/b_e ≥ 1.68` (`needs_face_ratio`).
