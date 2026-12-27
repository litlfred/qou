/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Normed.Module.Completion
import Mathlib.NumberTheory.Padics.Complex

/-!
# The `p`-adic complex numbers as a normed field

Archimedean step: T3 `norm_p_complex`

The norm of `ℂ_p` extends the norm of `ℚ_p`. The module also records the instances used later: `ℂ_p`
is a normed `ℚ_p`-algebra, its norm is nontrivial and ultrametric. The two routes in Mathlib to a
norm on `ℂ_p` are not definitionally equal, so the one from the completion is switched off.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

attribute [-instance] UniformSpace.Completion.instNorm UniformSpace.Completion.instDist
  UniformSpace.Completion.instMetricSpace
  UniformSpace.Completion.instNormedAddCommGroup UniformSpace.Completion.instNormedRing
  UniformSpace.Completion.instNormedCommRing
  UniformSpace.Completion.instNormedFieldOfCompletableTopField

variable {p : ℕ} [hp : Fact p.Prime]

/-- The algebraic closure of `ℚ_p` is a normed `ℚ_p`-algebra. -/
noncomputable scoped instance padicAlgClNormedAlgebra : NormedAlgebra ℚ_[p] (PadicAlgCl p) where
  norm_smul_le r x := by
    rw [Algebra.smul_def, norm_mul]
    exact (congrArg (· * ‖x‖) (PadicAlgCl.norm_extends p r)).le

/-- The field `ℂ_p` is a normed `ℚ_p`-algebra. -/
noncomputable scoped instance padicComplexNormedAlgebra : NormedAlgebra ℚ_[p] ℂ_[p] where
  norm_smul_le r x := by
    rw [Algebra.smul_def, norm_mul, IsScalarTower.algebraMap_apply ℚ_[p] (PadicAlgCl p) ℂ_[p],
      ← PadicComplex.coe_eq, PadicComplex.norm_extends]
    exact (congrArg (· * ‖x‖) (PadicAlgCl.norm_extends p r)).le

/-- In `ℂ_p` one has `‖p‖ = 1/p`. -/
theorem norm_p_complex : ‖(p : ℂ_[p])‖ = (p : ℝ)⁻¹ := by
  have e : (p : ℂ_[p]) = algebraMap ℚ_[p] ℂ_[p] p := by simp
  rw [e, norm_algebraMap', Padic.norm_p]

/-- The norm of `ℂ_p` is not trivial. -/
noncomputable scoped instance padicComplexNontriviallyNormedField : NontriviallyNormedField ℂ_[p]
    where
  non_trivial := ⟨(p : ℂ_[p])⁻¹, by
    rw [norm_inv, norm_p_complex, inv_inv]; exact_mod_cast hp.out.one_lt⟩

/-- The norm of `ℂ_p` is ultrametric. -/
scoped instance padicComplexIsUltrametricDist : IsUltrametricDist ℂ_[p] :=
  IsUltrametricDist.isUltrametricDist_of_isNonarchimedean_norm (PadicComplex.isNonarchimedean p)

end MathlibExt.ColemanPolylog
