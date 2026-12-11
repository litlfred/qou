import QOU.MassTheory.MTower.SymmetricRunTail
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Topology.Algebra.InfiniteSum.Real
import QOU.Core.SymmetricRunTailRealAlgebra

/-!
# `SymmetricRunTailReal`, step 1 of 3: `summable_tau_mul`

Split from `QOU.Transcendental.MassTheory.MTower.SymmetricRunTailReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SymmetricRunTailReal.lean`.

Archimedean step: T2 summable_tau_mul
-/

set_option autoImplicit false
namespace QOU.MTower.SymmetricRunTail

open Finset QOU.MTower.ColourTailBound QOU.Core.QStepIdentities Filter Topology

variable {q : ℝ}

/-- `Σ τ_k g_k` converges absolutely for bounded `g`. -/
theorem summable_tau_mul (hq : 1 < q) (g : ℕ → ℝ) (C : ℝ) (hg : ∀ k, |g k| ≤ C) :
    Summable fun k => tau q k * g k := by
  obtain ⟨hu, hm, hp, -⟩ := real_units hq
  obtain ⟨hr0, hr1⟩ := ratio_lt_one hq hu hm hp
  have hgeom : Summable fun k => C * (q * Ring.inverse (q - Ring.inverse q) *
      (q * Ring.inverse (q + Ring.inverse q)) ^ k) :=
    ((summable_geometric_of_lt_one hr0 hr1).mul_left _).mul_left _
  refine Summable.of_norm_bounded hgeom fun k => ?_
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (tau_nonneg' hq hu hm hp k)]
  have hC : 0 ≤ C := le_trans (abs_nonneg _) (hg 0)
  calc tau q k * |g k| ≤ tau q k * C := mul_le_mul_of_nonneg_left (hg k) (tau_nonneg' hq hu hm hp k)
    _ ≤ (q * Ring.inverse (q - Ring.inverse q) * (q * Ring.inverse (q + Ring.inverse q)) ^ k) * C :=
        mul_le_mul_of_nonneg_right (tau_le_geom hq hu hm hp k) hC
    _ = C * (q * Ring.inverse (q - Ring.inverse q) * (q * Ring.inverse (q + Ring.inverse q)) ^ k) := by
        ring

end QOU.MTower.SymmetricRunTail
