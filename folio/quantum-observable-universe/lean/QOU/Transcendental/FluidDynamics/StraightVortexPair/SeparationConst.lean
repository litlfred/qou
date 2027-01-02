/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.FluidDynamics.StraightVortexPair
import Mathlib.Analysis.Calculus.MeanValue

/-!
# The separation of a straight anti-parallel vortex pair is constant

Archimedean step: T3 `separation_const` (a function with zero derivative is constant)
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.StraightVortexPair

open Set

/-- **The separation of a straight anti-parallel pair is constant.** -/
theorem separation_const {Γ : ℝ} {f : ℝ → ℝ} {x y : ℝ → ℝ × ℝ} {T : ℝ}
    (hx : ∀ t ∈ Ico 0 T, HasDerivAt x (induced (-Γ) f (x t) (y t)) t)
    (hy : ∀ t ∈ Ico 0 T, HasDerivAt y (induced Γ f (y t) (x t)) t)
    {t : ℝ} (ht : t ∈ Ico 0 T) : x t - y t = x 0 - y 0 := by
  have hd : ∀ s ∈ Ico 0 T, HasDerivAt (fun s => x s - y s) 0 s := fun s hs => by
    have := (hx s hs).sub (hy s hs)
    rwa [induced_antiparallel, sub_self] at this
  refine constant_of_has_deriv_right_zero (a := 0) (b := t) (f := fun s => x s - y s)
    (fun s hs => (hd s ⟨hs.1, hs.2.trans_lt ht.2⟩).continuousAt.continuousWithinAt)
    (fun s hs => (hd s ⟨hs.1, hs.2.trans ht.2⟩).hasDerivWithinAt) t ⟨ht.1, le_rfl⟩

end QOU.FluidDynamics.StraightVortexPair
