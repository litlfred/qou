import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.PSeries
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.Polynomial.Roots
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky

/-!
# `VolumeIrrationalityStatements`, step 1 of 6: `summable_inv_succ_sq`

Split from `QOU.Transcendental.MassTheory.VolumeIrrationalityStatements` so that each module carries one archimedean step
(issue #12834). The file's overview is in `VolumeIrrationalityStatements.lean`.

Archimedean step: T2 summable_inv_succ_sq
-/

namespace QOU.Transcendental.Volumes

open Real

/-- Catalan's constant `G = ∑_{n ≥ 0} (-1)^n / (2n+1)^2`. -/
noncomputable def catalanConstant : ℝ :=
  ∑' n : ℕ, (-1 : ℝ) ^ n / ((2 * (n : ℝ) + 1) ^ 2)

/-- The Clausen value `Cl₂(π/3) = ∑_{k ≥ 1} sin(kπ/3) / k^2`. -/
noncomputable def clausenPiThird : ℝ :=
  ∑' k : ℕ, Real.sin (((k : ℝ) + 1) * π / 3) / (((k : ℝ) + 1) ^ 2)

/-- `8G`, the Borromean-rings complement volume by Thurston. -/
noncomputable def volBorromeanSeries : ℝ := 8 * catalanConstant

/-- `2 Cl₂(π/3)`, the figure-eight complement volume by Milnor/Thurston. -/
noncomputable def volFigureEightSeries : ℝ := 2 * clausenPiThird

lemma summable_inv_succ_sq : Summable (fun n : ℕ => 1 / (((n : ℝ) + 1) ^ 2)) := by
  have h := (summable_nat_add_iff 1).mpr
    (Real.summable_one_div_nat_pow.mpr (by norm_num : 1 < 2))
  simpa [Nat.cast_add, Nat.cast_one] using h

end QOU.Transcendental.Volumes
