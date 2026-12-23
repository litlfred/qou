import Mathlib.LinearAlgebra.Dimension.RankNullity
import Mathlib.LinearAlgebra.Dimension.DivisionRing
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.Quotient.Basic

/-!
# Riemann–Roch: the Euler characteristic of a pair of subspaces

For subspaces `U ≤ U'` and `W` of a vector space `V`, enlarging `U` to `U'` changes
`dim (U ∩ W) - dim (V / (U + W))` by `dim (U' / U)`. This is the linear algebra behind
`χ(D + P) = χ(D) + deg P`.
-/

set_option autoImplicit false

open Cardinal

namespace RiemannRoch

variable {k V : Type*} [Field k] [AddCommGroup V] [Module k V]

section maps

variable {U U' W : Submodule k V}

/-- `U' ∩ W → U' / U`. -/
noncomputable def pairF : (U' ⊓ W : Submodule k V) →ₗ[k] U' ⧸ U.comap U'.subtype :=
  (U.comap U'.subtype).mkQ ∘ₗ Submodule.inclusion inf_le_left

/-- `U' / U → V / (U + W)`. -/
noncomputable def pairG : (U' ⧸ U.comap U'.subtype) →ₗ[k] V ⧸ (U ⊔ W) :=
  (U.comap U'.subtype).liftQ ((U ⊔ W).mkQ ∘ₗ U'.subtype) (by
    intro x hx
    simp only [Submodule.mem_comap, Submodule.subtype_apply] at hx
    simp only [LinearMap.mem_ker, LinearMap.coe_comp, Function.comp_apply,
      Submodule.subtype_apply, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
    exact Submodule.mem_sup_left hx)

theorem ker_pairF : LinearMap.ker (pairF (U := U) (U' := U') (W := W)) =
    (U ⊓ W).comap (U' ⊓ W).subtype := by
  ext ⟨x, hx⟩
  simp only [pairF, LinearMap.mem_ker, LinearMap.coe_comp, Function.comp_apply,
    Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero, Submodule.mem_comap,
    Submodule.subtype_apply, Submodule.coe_inclusion, Submodule.mem_inf]
  exact ⟨fun h => ⟨h, (Submodule.mem_inf.1 hx).2⟩, fun h => h.1⟩

theorem ker_pairG (hU : U ≤ U') : LinearMap.ker (pairG (U := U) (U' := U') (W := W)) =
    LinearMap.range (pairF (U := U) (U' := U') (W := W)) := by
  ext q
  obtain ⟨⟨x, hx⟩, rfl⟩ := Submodule.mkQ_surjective _ q
  rw [LinearMap.mem_ker, LinearMap.mem_range]
  change (U ⊔ W).mkQ x = 0 ↔ _
  rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
  simp only [pairF, LinearMap.coe_comp, Function.comp_apply]
  constructor
  · intro h
    obtain ⟨u, hu, w, hw, rfl⟩ := Submodule.mem_sup.1 h
    have hw' : w ∈ U' := by
      have := U'.sub_mem hx (hU hu); simpa using this
    refine ⟨⟨w, hw', hw⟩, ?_⟩
    simp only [Submodule.mkQ_apply]
    rw [Submodule.Quotient.eq]
    simp [hu]
  · rintro ⟨⟨w, hw', hw⟩, h⟩
    simp only [Submodule.mkQ_apply] at h
    rw [Submodule.Quotient.eq] at h
    simp only [Submodule.mem_comap, Submodule.subtype_apply, Submodule.coe_sub,
      Submodule.coe_inclusion] at h
    have : x = (x - w) + w := by abel
    rw [this]
    exact Submodule.add_mem _ (Submodule.mem_sup_left (by simpa using U.neg_mem h))
      (Submodule.mem_sup_right hw)

theorem ker_factor_eq_range_pairG (hU : U ≤ U') :
    LinearMap.ker (Submodule.factor (sup_le_sup_right hU W)) =
      LinearMap.range (pairG (U := U) (U' := U') (W := W)) := by
  ext q
  obtain ⟨x, rfl⟩ := Submodule.mkQ_surjective _ q
  rw [LinearMap.mem_ker, Submodule.factor_mk, Submodule.mkQ_apply,
    Submodule.Quotient.mk_eq_zero, LinearMap.mem_range]
  constructor
  · intro h
    obtain ⟨u, hu, w, hw, rfl⟩ := Submodule.mem_sup.1 h
    refine ⟨Submodule.Quotient.mk ⟨u, hu⟩, ?_⟩
    change (U ⊔ W).mkQ u = _
    rw [Submodule.mkQ_apply, Submodule.mkQ_apply, Submodule.Quotient.eq]
    simpa using (U ⊔ W).neg_mem (Submodule.mem_sup_right hw)
  · rintro ⟨q', hq'⟩
    obtain ⟨⟨u, hu⟩, rfl⟩ := Submodule.mkQ_surjective _ q'
    change (U ⊔ W).mkQ u = _ at hq'
    rw [Submodule.mkQ_apply, Submodule.mkQ_apply, Submodule.Quotient.eq] at hq'
    have h1 : u - x ∈ U' ⊔ W := sup_le_sup_right hU W hq'
    have : x = u - (u - x) := by abel
    rw [this]
    exact Submodule.sub_mem _ (Submodule.mem_sup_left hu) h1

/-- The Euler-characteristic identity, as cardinals. -/
theorem rank_pair_eq (hU : U ≤ U') :
    Module.rank k (U' ⊓ W : Submodule k V) + Module.rank k (V ⧸ (U ⊔ W)) =
      Module.rank k (U ⊓ W : Submodule k V) + Module.rank k (U' ⧸ U.comap U'.subtype) +
        Module.rank k (V ⧸ (U' ⊔ W)) := by
  have e1 := (pairF (U := U) (U' := U') (W := W)).rank_range_add_rank_ker
  have e2 := (pairG (U := U) (U' := U') (W := W)).rank_range_add_rank_ker
  have e3 := (Submodule.factor (sup_le_sup_right hU W)).rank_range_add_rank_ker
  rw [ker_pairF, (Submodule.comapSubtypeEquivOfLe (inf_le_inf_right W hU)).rank_eq] at e1
  rw [ker_pairG hU] at e2
  rw [ker_factor_eq_range_pairG hU,
    LinearMap.range_eq_top.2 (Submodule.factor_surjective _), rank_top] at e3
  rw [← e1, ← e3, ← e2]
  ac_rfl

theorem finite_pair_iff (hU : U ≤ U') [FiniteDimensional k (U' ⧸ U.comap U'.subtype)] :
    (FiniteDimensional k (U ⊓ W : Submodule k V) ∧ FiniteDimensional k (V ⧸ (U ⊔ W))) ↔
      (FiniteDimensional k (U' ⊓ W : Submodule k V) ∧ FiniteDimensional k (V ⧸ (U' ⊔ W))) := by
  have e := rank_pair_eq (W := W) hU
  have hq : Module.rank k (U' ⧸ U.comap U'.subtype) < ℵ₀ := Module.rank_lt_aleph0 k _
  have hfac : Module.rank k (V ⧸ (U' ⊔ W)) ≤ Module.rank k (V ⧸ (U ⊔ W)) :=
    LinearMap.rank_le_of_surjective _ (Submodule.factor_surjective (sup_le_sup_right hU W))
  have hinf : Module.rank k (U ⊓ W : Submodule k V) ≤ Module.rank k (U' ⊓ W : Submodule k V) :=
    Submodule.rank_mono (inf_le_inf_right W hU)
  simp only [FiniteDimensional, ← Module.rank_lt_aleph0_iff]
  constructor
  · rintro ⟨h1, h2⟩
    have h3 := lt_of_le_of_lt hfac h2
    have : Module.rank k (U ⊓ W : Submodule k V) + Module.rank k (U' ⧸ U.comap U'.subtype) +
        Module.rank k (V ⧸ (U' ⊔ W)) < ℵ₀ := add_lt_aleph0 (add_lt_aleph0 h1 hq) h3
    rw [← e] at this
    exact ⟨lt_of_le_of_lt le_self_add this, h3⟩
  · rintro ⟨h1, h3⟩
    have : Module.rank k (U ⊓ W : Submodule k V) + Module.rank k (U' ⧸ U.comap U'.subtype) +
        Module.rank k (V ⧸ (U' ⊔ W)) < ℵ₀ :=
      add_lt_aleph0 (add_lt_aleph0 (lt_of_le_of_lt hinf h1) hq) h3
    rw [← e] at this
    exact ⟨lt_of_le_of_lt hinf h1, lt_of_le_of_lt le_add_self this⟩

/-- The Euler-characteristic identity in dimensions. -/
theorem finrank_pair_eq (hU : U ≤ U') [FiniteDimensional k (U' ⧸ U.comap U'.subtype)]
    [FiniteDimensional k (U ⊓ W : Submodule k V)] [FiniteDimensional k (V ⧸ (U ⊔ W))]
    [FiniteDimensional k (U' ⊓ W : Submodule k V)] [FiniteDimensional k (V ⧸ (U' ⊔ W))] :
    Module.finrank k (U' ⊓ W : Submodule k V) + Module.finrank k (V ⧸ (U ⊔ W)) =
      Module.finrank k (U ⊓ W : Submodule k V) + Module.finrank k (U' ⧸ U.comap U'.subtype) +
        Module.finrank k (V ⧸ (U' ⊔ W)) := by
  have e := rank_pair_eq (W := W) hU
  simp only [← Module.finrank_eq_rank] at e
  exact_mod_cast e

end maps

end RiemannRoch
