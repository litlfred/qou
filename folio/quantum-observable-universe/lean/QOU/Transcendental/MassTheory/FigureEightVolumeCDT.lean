import Mathlib.Analysis.SumOverResidueClass
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements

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

/-! The later statements are one per module under `FigureEightVolumeCDT/`, in a chain whose end is
`QOU.Transcendental.MassTheory.FigureEightVolumeCDT.FigureEightVolumeIrrationalOfLOneIndepOverQSqrt3`. Names and namespaces are unchanged. -/

open Real

/-- `L(2, χ₋₃) = ∑_{n ≥ 0} (1/(3n+1)² − 1/(3n+2)²) = 0.78130…`. -/
noncomputable def dirichletLChiMinus3Two : ℝ :=
  ∑' n : ℕ, (1 / ((3 * (n : ℝ) + 1) ^ 2) - 1 / ((3 * (n : ℝ) + 2) ^ 2))

/-! ## Summability of `1/(a m + b)²` -/

/-- `1/(a m + b)²` is summable for naturals `a, b ≥ 1`. -/
lemma summable_inv_affine_sq (a b : ℕ) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    Summable (fun m : ℕ => 1 / (((a : ℝ) * m + b) ^ 2)) := by
  refine Summable.of_nonneg_of_le (fun m => by positivity) (fun m => ?_)
    summable_inv_succ_sq
  have ha' : (1 : ℝ) ≤ a := by exact_mod_cast ha
  have hb' : (1 : ℝ) ≤ b := by exact_mod_cast hb
  have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  have hle : (m : ℝ) + 1 ≤ a * m + b := by nlinarith
  have hpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  apply one_div_le_one_div_of_le (by positivity)
  exact pow_le_pow_left₀ hpos.le hle 2

/-- `T b = ∑_{m ≥ 0} 1/(6m + b)²`. -/
noncomputable def sixTail (b : ℕ) : ℝ := ∑' m : ℕ, 1 / ((6 * (m : ℝ) + b) ^ 2)

end QOU.Transcendental.Volumes
