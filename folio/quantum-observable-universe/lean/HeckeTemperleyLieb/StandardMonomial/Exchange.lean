import HeckeTemperleyLieb.StandardMonomial.Minor
import Mathlib.LinearAlgebra.Multilinear.TensorProduct
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.GroupTheory.Perm.Finite

/-!
# The exchange relation for two flag minors

Take two flag minors of sizes `k ≥ l` with rows `r` and `s`, and choose more than `k` of their `k + l`
rows. The alternating sum over the permutations of the chosen rows of the product of the two minors is
zero, because an alternating form in more than `k` vectors of length `k` is zero (`exchange`). The
permutations that keep the chosen rows of each minor give the product itself (`exchange_term`).

-- Ref: [fulton1997] §8.1 (the quadratic relations)
-/

set_option autoImplicit false

namespace StandardMonomial

open Equiv Function

variable {K : Type*} [CommRing K] {ι : Type*} {k l : ℕ} (r : Fin k → ι) (s : Fin l → ι)
  (P : Fin k → Prop) (Q : Fin l → Prop) [DecidablePred P] [DecidablePred Q]

/-- The chosen rows. -/
def lab : {a // P a} ⊕ {b // Q b} → ι := Sum.elim (fun a => r a) fun b => s b

/-- The rows of the first minor after a permutation of the chosen rows. -/
def rowL (σ : Perm ({a // P a} ⊕ {b // Q b})) (a : Fin k) : ι :=
  if h : P a then lab r s P Q (σ (.inl ⟨a, h⟩)) else r a

/-- The rows of the second minor after a permutation of the chosen rows. -/
def rowR (σ : Perm ({a // P a} ⊕ {b // Q b})) (b : Fin l) : ι :=
  if h : Q b then lab r s P Q (σ (.inr ⟨b, h⟩)) else s b

/-- **The exchange relation.** -/
theorem exchange [IsDomain K] (hlk : l ≤ k) (hc : k < Fintype.card ({a // P a} ⊕ {b // Q b}))
    (g : ℕ → ι → K) :
    ∑ σ : Perm ({a // P a} ⊕ {b // Q b}), (Perm.sign σ : ℤ) •
      (flagMinor (rowL r s P Q σ) g * flagMinor (rowR r s P Q σ) g) = 0 := by
  let A := (dt (K := K) k).toMultilinearMap.domDomRestrict P fun a j => g j (r a)
  let tr : (Fin k → K) →ₗ[K] (Fin l → K) := LinearMap.funLeft K K (Fin.castLE hlk)
  let B := ((dt (K := K) l).toMultilinearMap.domDomRestrict Q fun b j => g j (s b)).compLinearMap
    fun _ => tr
  let M := (LinearMap.mul' K K).compMultilinearMap (A.domCoprod B)
  let v : {a // P a} ⊕ {b // Q b} → Fin k → K := fun t j => g j (lab r s P Q t)
  have h0 : MultilinearMap.alternatization M v = 0 := by
    refine AlternatingMap.map_linearDependent _ v fun hv => ?_
    have := hv.fintype_card_le_finrank
    rw [Module.finrank_fin_fun] at this
    omega
  rw [MultilinearMap.alternatization_apply] at h0
  rw [← h0]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [Units.smul_def]
  congr 1
  rw [MultilinearMap.domDomCongr_apply]
  show _ = A (fun a => v (σ (.inl a))) * B (fun b => v (σ (.inr b)))
  congr 1
  · show dt k _ = dt k _
    congr 1
    funext a j
    unfold rowL
    split_ifs <;> rfl
  · show dt l _ = dt l _
    congr 1
    funext b j
    unfold rowR
    split_ifs <;> rfl

theorem exchange_term {σ : Perm ({a // P a} ⊕ {b // Q b})}
    (hσ : σ ∈ (Perm.sumCongrHom {a // P a} {b // Q b}).range) (g : ℕ → ι → K) :
    (Perm.sign σ : ℤ) • (flagMinor (rowL r s P Q σ) g * flagMinor (rowR r s P Q σ) g) =
      flagMinor r g * flagMinor s g := by
  obtain ⟨⟨σ1, σ2⟩, rfl⟩ := hσ
  have e1 : rowL r s P Q (Perm.sumCongrHom _ _ (σ1, σ2)) = r ∘ Perm.ofSubtype σ1 := by
    funext a
    unfold rowL
    split_ifs with h
    · simp [lab, Perm.ofSubtype_apply_of_mem _ h]
    · simp [Perm.ofSubtype_apply_of_not_mem _ h]
  have e2 : rowR r s P Q (Perm.sumCongrHom _ _ (σ1, σ2)) = s ∘ Perm.ofSubtype σ2 := by
    funext a
    unfold rowR
    split_ifs with h
    · simp [lab, Perm.ofSubtype_apply_of_mem _ h]
    · simp [Perm.ofSubtype_apply_of_not_mem _ h]
  have e3 : Perm.sign (Perm.sumCongrHom {a // P a} {b // Q b} (σ1, σ2)) =
      Perm.sign σ1 * Perm.sign σ2 := Perm.sign_sumCongr _ _
  rw [e1, e2, e3, flagMinor_comp_perm, flagMinor_comp_perm, Perm.sign_ofSubtype, Perm.sign_ofSubtype,
    smul_mul_smul_comm, smul_smul, Units.val_mul]
  rcases Int.units_eq_one_or (Perm.sign σ1) with h | h <;>
    rcases Int.units_eq_one_or (Perm.sign σ2) with h' | h' <;> simp [h, h']

/-- A permutation that does not keep the two parts sends some row of the second part to a given place
of the first one. -/
theorem exists_inr {α β : Type*} [Finite α] [Finite β] {σ : Perm (α ⊕ β)}
    (hσ : σ ∉ (Perm.sumCongrHom α β).range) : ∃ a b, σ (.inr b) = .inl a := by
  by_contra h
  push_neg at h
  refine hσ ((Subgroup.inv_mem_iff _).1 (Perm.mem_sumCongrHom_range_of_perm_mapsTo_inl ?_))
  rintro _ ⟨a, rfl⟩
  rcases h' : σ⁻¹ (.inl a) with a' | b
  · exact ⟨a', rfl⟩
  · exact absurd (by rw [← h']; simp) (h a b)

end StandardMonomial
