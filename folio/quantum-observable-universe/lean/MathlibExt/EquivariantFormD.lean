import MathlibExt.LieCohomology.Casimir

/-!
# The differential of equivariant forms on the complement of a symmetric pair has square zero

Let `L = K ⊕ P` be a symmetric pair of Lie algebras and `M` a representation of `L`.  The
differential `formD` on alternating forms on `P` with values in `M` is the alternating sum of the
actions of the arguments.  On forms that are equivariant under `K` its square is zero, because it is
the restriction to `P` of the differential of Lie algebra cohomology, applied to the extension of
the form by zero on `K`.

* `EquivariantFormD.d_compLinearMap_proj`: the comparison with Lie algebra cohomology.
* `EquivariantFormD.formD_formD`: the square is zero.
-/

namespace MathlibExt.EquivariantFormD

open LieCohomology Function

universe u v w

variable {R : Type u} {L : Type v} {M : Type w} [CommRing R] [LieRing L] [LieAlgebra R L]
  [AddCommGroup M] [Module R M] [LieRingModule L M] [LieModule R L M] {n : ℕ}
  {K : LieSubalgebra R L} {P : Submodule R L}

/-- On arguments in `P` the differential of the extension by zero is `formD`. -/
theorem d_compLinearMap_proj (h : IsSymmetricPair K P (Symmetries.none R L M))
    (θ : P [⋀^Fin n]→ₗ[R] M) (v : Fin (n + 1) → P) :
    d R L M n (θ.compLinearMap h.proj) (fun i => (v i : L)) = formD θ v := by
  rw [d_apply, formD_apply]
  refine Finset.sum_congr rfl fun i _ => congrArg _ ?_
  rw [Finset.sum_eq_zero, sub_zero]
  · refine congrArg (fun m : M => ⁅(v i : L), m⁆) (congrArg θ (funext fun j => ?_))
    exact h.proj_coe (i.removeNth v j)
  · intro j _
    split_ifs
    · refine θ.map_coord_zero j ?_
      rw [update_self]
      exact h.proj_of_mem (h.lie_PP _ (v i).2 _ (v j.succ).2)
    · rfl

theorem compLinearMap_proj_mem (h : IsSymmetricPair K P (Symmetries.none R L M))
    {θ : P [⋀^Fin n]→ₗ[R] M} (hθ : IsEquivariant K θ) :
    θ.compLinearMap h.proj ∈ relCochains K (Symmetries.none R L M) n := by
  refine ⟨fun x hx v i hi => θ.map_coord_zero i (by rw [hi]; exact h.proj_of_mem hx),
    fun x hx => AlternatingMap.ext fun v => ?_, fun g => g.elim⟩
  have hp (y : L) : (h.proj ⁅x, y⁆ : L) = ⁅x, (h.proj y : L)⁆ := by
    have h₁ : h.proj ⁅x, y - h.proj y⁆ = 0 :=
      h.proj_of_mem (K.lie_mem hx (h.sub_proj_mem y))
    have h₂ : ⁅x, y⁆ = ⁅x, y - h.proj y⁆ + ((⟨⁅x, (h.proj y : L)⁆,
        h.lie_KP x hx _ (h.proj y).2⟩ : P) : L) := by
      rw [lie_sub, sub_add_cancel]
    rw [h₂, map_add, h₁, zero_add, h.proj_coe]
  rw [lieDer_apply]
  refine sub_eq_zero.2 ((hθ x hx (fun i => h.proj (v i)) (fun i => h.proj ⁅x, v i⁆)
    fun i => hp (v i)).trans (Finset.sum_congr rfl fun i _ => congrArg θ (funext fun j => ?_)))
  by_cases hj : j = i
  · subst hj
    rw [update_self, update_self]
  · rw [update_of_ne hj, update_of_ne hj]

/-- **The square of the differential of equivariant forms is zero.** -/
theorem formD_formD (h : IsSymmetricPair K P (Symmetries.none R L M)) {θ : P [⋀^Fin n]→ₗ[R] M}
    (hθ : IsEquivariant K θ) : formD (formD θ) = 0 := by
  have h₁ := d_mem_relCochains (compLinearMap_proj_mem h hθ)
  have h₂ : (formD θ).compLinearMap h.proj = d R L M n (θ.compLinearMap h.proj) :=
    AlternatingMap.ext fun v => (d_compLinearMap_proj h θ fun i => h.proj (v i)).symm.trans
      (h.apply_proj h₁.1 v)
  refine AlternatingMap.ext fun v => ?_
  rw [← d_compLinearMap_proj h, h₂, d_d]
  rfl

/-- The differential of an equivariant form is equivariant. -/
theorem formD_isEquivariant (h : IsSymmetricPair K P (Symmetries.none R L M))
    {θ : P [⋀^Fin n]→ₗ[R] M} (hθ : IsEquivariant K θ) : IsEquivariant K (formD θ) := by
  intro x hx v u hu
  have h₁ := (d_mem_relCochains (compLinearMap_proj_mem h hθ)).2.1 x hx
  have h₂ := DFunLike.congr_fun h₁ fun i => (v i : L)
  rw [lieDer_apply, d_compLinearMap_proj h] at h₂
  refine (sub_eq_zero.1 h₂).trans (Finset.sum_congr rfl fun i _ => ?_)
  rw [← d_compLinearMap_proj h]
  refine congrArg _ (funext fun j => ?_)
  by_cases hj : j = i
  · subst hj
    rw [update_self, update_self, hu]
  · rw [update_of_ne hj, update_of_ne hj]

end MathlibExt.EquivariantFormD
