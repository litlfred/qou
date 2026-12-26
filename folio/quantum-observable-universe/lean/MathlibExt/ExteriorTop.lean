import MathlibExt.ExteriorWedgeBasis
import MathlibExt.Electrical.AlternatingContraction
import Mathlib.LinearAlgebra.Determinant

/-!
# The top exterior power and the contraction with it

For a basis `b` of `V` with `n` elements let `Ω = b_0 ∧ ⋯ ∧ b_{n-1}`.

* `map_top`: a linear map `g` of `V` acts on `Ω` by `det g`;
* `map_ctr_top`: `Λ(g)(ξ ⌟ Ω) = det g · (ξ ∘ g⁻¹) ⌟ Ω`. So `ξ ↦ ξ ⌟ Ω` is a map of representations from
  `V*` to `Λ^{n-1} V` for the special linear group.

Every commutative ring.
-/

set_option autoImplicit false

open ExteriorAlgebra MathlibExt.Electrical.Contraction

namespace MathlibExt.ExteriorWedge

variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V] {n : ℕ}

theorem ιMulti_eq (b : Module.Basis (Fin n) R V) (x : Fin n → V) :
    ιMulti R n x = b.det x • ιMulti R n b := by
  have h : ιMulti R n = (LinearMap.toSpanSingleton R _ (ιMulti R n b)).compAlternatingMap b.det := by
    refine Module.Basis.ext_alternating b fun v hv => ?_
    let σ := Equiv.ofBijective v (Finite.injective_iff_bijective.1 hv)
    have e : (fun i => b (v i)) = b ∘ σ := rfl
    rw [e, AlternatingMap.map_perm, LinearMap.compAlternatingMap_apply, AlternatingMap.map_perm,
      Module.Basis.det_self, map_zsmul_unit, LinearMap.toSpanSingleton_apply, one_smul]
  exact congrArg (fun f => f x) h

/-- `Λ(g)` multiplies the top product by `det g`. -/
theorem map_top (b : Module.Basis (Fin n) R V) (g : V →ₗ[R] V) :
    map g (ιMulti R n b) = LinearMap.det g • ιMulti R n b := by
  rw [map_apply_ιMulti, ιMulti_eq b, Module.Basis.det_comp, b.det_self, mul_one]

/-- Contraction of the top product intertwines the dual action, up to the determinant. -/
theorem map_ctr_top (b : Module.Basis (Fin n) R V) (g : V ≃ₗ[R] V) (ξ : Module.Dual R V) :
    map (g : V →ₗ[R] V) (ctr ξ (ιMulti R n b)) =
      LinearMap.det (g : V →ₗ[R] V) • ctr (ξ ∘ₗ (g.symm : V →ₗ[R] V)) (ιMulti R n b) := by
  have h := ctr_map (ξ ∘ₗ (g.symm : V →ₗ[R] V)) (g : V →ₗ[R] V) (ιMulti R n b)
  rw [map_top, map_smul] at h
  rw [h, LinearMap.comp_assoc]
  congr 3
  ext v; simp

end MathlibExt.ExteriorWedge
