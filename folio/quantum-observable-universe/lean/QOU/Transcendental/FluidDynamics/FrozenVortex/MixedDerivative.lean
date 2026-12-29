/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.Deriv.Comp

/-!
# The time derivative of a space derivative

For a function of `(t, x)` that is twice continuously differentiable, the derivative in `t` of the
derivative in the direction `a` of space is the derivative in the direction `a` of the derivative in
`t`.

Archimedean step: T3 hasDerivAt_space
-/

namespace QOU.FluidDynamics.FrozenVortex

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

/-- Time and space derivatives commute. -/
theorem hasDerivAt_space {g : ℝ × E → F} {t : ℝ} {x : E} (hg : ContDiffAt ℝ 2 g (t, x)) (a : E) :
    HasDerivAt (fun s => fderiv ℝ g (s, x) (0, a))
      (fderiv ℝ (fun z => fderiv ℝ g z (1, 0)) (t, x) (0, a)) t := by
  have h1 : DifferentiableAt ℝ (fderiv ℝ g) (t, x) :=
    (hg.fderiv_right (m := 1) one_add_one_eq_two.le).differentiableAt (by simp)
  have hc : HasDerivAt (fun s : ℝ => (s, x)) ((1, 0) : ℝ × E) t :=
    (hasDerivAt_id t).prodMk (hasDerivAt_const t x)
  have h2 : HasDerivAt (fun s => fderiv ℝ g (s, x)) (fderiv ℝ (fderiv ℝ g) (t, x) (1, 0)) t :=
    h1.hasFDerivAt.comp_hasDerivAt t hc
  have h4 : HasDerivAt (fun s => fderiv ℝ g (s, x) (0, a))
      (fderiv ℝ (fderiv ℝ g) (t, x) (1, 0) (0, a)) t := by
    simpa using h2.clm_apply (hasDerivAt_const t ((0, a) : ℝ × E))
  have h3 : fderiv ℝ (fun z => fderiv ℝ g z (1, 0)) (t, x) (0, a)
      = fderiv ℝ (fderiv ℝ g) (t, x) (0, a) (1, 0) := by
    have : HasFDerivAt (fun z => fderiv ℝ g z (1, 0)) _ (t, x) :=
      h1.hasFDerivAt.clm_apply (hasFDerivAt_const ((1, 0) : ℝ × E) (t, x))
    rw [this.fderiv]; simp
  rw [h3, hg.isSymmSndFDerivAt minSmoothness_of_isRCLikeNormedField.le (0, a) (1, 0)]
  exact h4

end QOU.FluidDynamics.FrozenVortex
