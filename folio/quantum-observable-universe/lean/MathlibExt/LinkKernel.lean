import MathlibExt.SpectralAsymmetry
import Mathlib.Analysis.InnerProductSpace.Adjoint

set_option autoImplicit false

/-!
# Hermitian operators that depend on link variables, and their integer charge

`E` is a finite set of links, `V` the space on which the link variables `u l` act, `H` the space of
fields. A `LinkKernel` is the family of self-adjoint operators

  `K + ∑ l, ∑ a, (X l a ∘ u l ∘ (Y l a)* + Y l a ∘ (u l)* ∘ (X l a)*)`,   `a` in a set of size `ν`.

The hopping term of a lattice Dirac operator has this form: `(Y l a)*` reads off one spin component
at the end of the link `l`, `u l` transports it, and `X l a` puts it at the start.

`charge ψ u` is the spectral asymmetry of this operator, and `charge Real.sign u` is the integer
charge. The main point is `abs_charge_sub_le`: **changing one link changes the charge by at most
`ν * dim V`, whatever the number of links.**
-/

open Module Finset LinearMap SpectralAsymmetry

/-- A self-adjoint operator built from link variables. -/
structure LinkKernel (E V H : Type*) [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [FiniteDimensional ℂ V] [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
    (ν : ℕ) where
  /-- the part without links -/
  K : H →ₗ[ℂ] H
  isSelfAdjoint_K : adjoint K = K
  /-- where a transported vector is put -/
  X : E → Fin ν → V →ₗ[ℂ] H
  /-- where a vector is read off -/
  Y : E → Fin ν → V →ₗ[ℂ] H

namespace LinkKernel

variable {E V H : Type*} [Fintype E] [NormedAddCommGroup V] [InnerProductSpace ℂ V]
  [FiniteDimensional ℂ V] [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
  {ν : ℕ}
  (k : LinkKernel E V H ν)

/-- One hopping term. -/
noncomputable def hop (l : E) (a : Fin ν) (A : V →ₗ[ℂ] V) : H →ₗ[ℂ] H :=
  (k.X l a).comp (A.comp (adjoint (k.Y l a))) + (k.Y l a).comp ((adjoint A).comp (adjoint (k.X l a)))

/-- The operator for the link variables `u`. -/
noncomputable def op (u : E → V →ₗ[ℂ] V) : H →ₗ[ℂ] H := k.K + ∑ l, ∑ a, k.hop l a (u l)

theorem adjoint_op (u : E → V →ₗ[ℂ] V) : adjoint (k.op u) = k.op u := by
  simp only [op, hop, map_add, map_sum, k.isSelfAdjoint_K, adjoint_comp, adjoint_adjoint, comp_assoc]
  congr 1
  exact sum_congr rfl fun l _ => sum_congr rfl fun a _ => add_comm _ _

theorem isSymmetric (u : E → V →ₗ[ℂ] V) : (k.op u).IsSymmetric := fun x y => by
  rw [← adjoint_inner_right, k.adjoint_op]

/-- The quadratic form does not see the link `l` on vectors that vanish at its end. -/
theorem inner_op_eq {u u' : E → V →ₗ[ℂ] V} {l : E} (h : ∀ j, j ≠ l → u j = u' j) {x : H}
    (hx : ∀ a, adjoint (k.Y l a) x = 0) : inner ℂ (k.op u' x) x = inner ℂ (k.op u x) x := by
  simp only [op, LinearMap.add_apply, LinearMap.sum_apply, inner_add_left, sum_inner]
  congr 1
  refine sum_congr rfl fun j _ => sum_congr rfl fun a _ => ?_
  by_cases hj : j = l
  · subst hj
    have z : ∀ A : V →ₗ[ℂ] V, inner ℂ (k.hop j a A x) x = 0 := fun A => by
      simp only [hop, LinearMap.add_apply, comp_apply, hx, map_zero, zero_add]
      rw [← adjoint_inner_right, hx, inner_zero_right]
    rw [z, z]
  · rw [h j hj]

/-- The charge of the link variables `u`, for a function `ψ` of the eigenvalues. -/
noncomputable def charge (ψ : ℝ → ℝ) (u : E → V →ₗ[ℂ] V) : ℝ := asym ψ (k.isSymmetric u)

/-- **One link changes the charge by at most `ν * dim V`.** -/
theorem abs_charge_sub_le {ψ : ℝ → ℝ} (hψ : Monotone ψ) (h0 : ∀ x, -1 ≤ ψ x) (h1 : ∀ x, ψ x ≤ 1)
    {u u' : E → V →ₗ[ℂ] V} {l : E} (h : ∀ j, j ≠ l → u j = u' j) :
    |k.charge ψ u - k.charge ψ u'| ≤ (ν * finrank ℂ V : ℕ) := by
  let B : H →ₗ[ℂ] (Fin ν → V) := LinearMap.pi fun a => adjoint (k.Y l a)
  refine abs_asym_sub_le (k.isSymmetric u') (k.isSymmetric u) B
    (by rw [finrank_pi_fintype]; simp) (fun x hx => ?_) hψ h0 h1
  exact congrArg RCLike.re (k.inner_op_eq h fun a => congrFun hx a).symm

theorem abs_charge_le {ψ : ℝ → ℝ} (h : ∀ x, |ψ x| ≤ 1) (u : E → V →ₗ[ℂ] V) :
    |k.charge ψ u| ≤ finrank ℂ H := abs_asym_le _ h

end LinkKernel
