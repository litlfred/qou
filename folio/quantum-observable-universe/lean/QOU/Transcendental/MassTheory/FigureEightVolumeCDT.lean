import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.IrrationalLOfCDT

/-!
# The figure-eight volume and `L(2, χ₋₃)`: what Calegari–Dimitrov–Tang give

Status of `Vol(S³ ∖ 4₁)`:

* `Vol(4₁) = 2 Cl₂(π/3)` (Milnor/Thurston, cited in
  `VolumeIrrationalityStatements`).
* **Proved here (no hypothesis):** the series identity
  `Cl₂(π/3) = (3√3/4) · L(2, χ₋₃)`, where
  `L(2, χ₋₃) = ∑_{n ≥ 0} (1/(3n+1)² − 1/(3n+2)²)`.  Hence
  `volFigureEightSeries = (3√3/2) · L(2, χ₋₃)`.
* **Cited literature theorem, taken as a named hypothesis:**
  Calegari–Dimitrov–Tang, *The linear independence of 1, ζ(2), and
  L(2, χ₋₃)* (arXiv:2408.15403), Theorem A: `1, π², L(2, χ₋₃)` are
  linearly independent over `ℚ`.  It is a proved mathematical theorem, not an
  empirical input; it is a hypothesis here only because its proof is far
  beyond what is formalised.  Stated as `CDTTheoremA`.
* **Consequence (conditional on `CDTTheoremA` only):** `√3 · Vol(4₁)` and
  `Vol(4₁)/√3` are irrational, and `1, π², √3 · Vol(4₁)` are `ℚ`-linearly
  independent.  This is a direct corollary of CDT; it is not new mathematics.
* **Still open:** `Vol(4₁) ∉ ℚ` itself.  CDT state that their result has no
  direct implication for it.  `figureEightVolumeIrrational_iff_L_not_rat_sqrt3`
  reduces it exactly to `L(2, χ₋₃) ∉ ℚ·√3`, and `CDTOverQSqrt3` (the
  `ℚ(√3)`-analogue of Theorem A, open) implies it.

Nothing here uses surreal numbers: a real number is transcendental (or
irrational) in `No` exactly when it is in `ℝ`, so the surreal carrier adds
no Diophantine information.
-/

namespace QOU.Transcendental.Volumes

/-! The statements are one per module under `FigureEightVolumeCDT/`: definitions in `Basic`, the
chain `SummableSixTail` … `IrrationalLOfCDT` before this file, and the chain
`IrrationalSqrt3MulVolOfCDT` … `FigureEightVolumeIrrationalOfLOneIndepOverQSqrt3` after it.
Names and namespaces are unchanged. -/

open Real

/-- **Corollary of CDT (not new mathematics):** `1, π², √3 · Vol(4₁)` are
    `ℚ`-linearly independent. -/
theorem linearIndependent_sqrt3_vol_of_CDT (h : CDTTheoremA) :
    LinearIndependent ℚ ![(1 : ℝ), π ^ 2, √3 * volFigureEightSeries] := by
  rw [CDTTheoremA, Fintype.linearIndependent_iff] at h
  rw [Fintype.linearIndependent_iff]
  intro g hg
  have hz := h ![g 0, g 1, (9 / 2 : ℚ) * g 2] (by
    rw [Fin.sum_univ_three] at hg ⊢
    rw [sqrt3_mul_volFigureEight] at hg
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons, Rat.smul_def] at hg ⊢
    push_cast
    linear_combination hg)
  intro i
  fin_cases i
  · simpa using hz 0
  · simpa using hz 1
  · have := hz 2
    simp at this
    simpa using this

end QOU.Transcendental.Volumes
