import QOU.MathlibExt.RiemannHurwitz.Lewittes

/-!
# The points of a curve fixed by automorphisms

`curvePoints k E` carries the action `(σ • ν) f = ν (σ⁻¹ f)` of `Aut_k E`.

* `sum_card_stabilizer_sub_one`: for a finite group acting on a set, the sum of `|Stab x| - 1` over
  the points is the sum over `σ ≠ 1` of the number of points that `σ` fixes.
* `card_stabilizer`: for `F = E^H` the stabiliser of a point has order the ramification index.
* `riemannHurwitz_stabilizer`: `2 g_E - 2 = |H| (2 g_F - 2) + Σ (|Stab ν| - 1)`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

section group

variable {H X : Type*} [Group H] [Finite H] [MulAction H X]

/-- Double counting without decidability. -/
theorem sum_card_comm {A B : Type*} [Fintype A] [Fintype B] (R : A → B → Prop) :
    ∑ a, Nat.card {b // R a b} = ∑ b, Nat.card {a // R a b} := by
  rw [← Nat.card_sigma, ← Nat.card_sigma]
  exact Nat.card_congr ⟨fun x => ⟨x.2.1, x.1, x.2.2⟩, fun x => ⟨x.2.1, x.1, x.2.2⟩,
    fun _ => rfl, fun _ => rfl⟩

/-- Double counting of the pairs `(σ, x)` with `σ ≠ 1` and `σ x = x`. -/
theorem sum_card_stabilizer_sub_one [Fintype {σ : H // σ ≠ 1}] (T : Finset X)
    (hT : ∀ x ∉ T, stabilizer H x = ⊥) :
    ∑ x ∈ T, (Nat.card (stabilizer H x) - 1) =
      ∑ σ : {σ : H // σ ≠ 1}, (fixedBy X σ.1).ncard := by
  have h1 : ∀ x : T, Nat.card (stabilizer H x.1) - 1 =
      Nat.card {σ : {σ : H // σ ≠ 1} // σ.1 • x.1 = x.1} := fun x => by
    have h2 := Set.ncard_diff_singleton_of_mem (s := (stabilizer H x.1 : Set H)) (one_mem _)
    rw [← Nat.card_coe_set_eq, ← Nat.card_coe_set_eq] at h2
    exact h2.symm.trans (Nat.card_congr ⟨fun σ => ⟨⟨σ.1, σ.2.2⟩, σ.2.1⟩,
      fun σ => ⟨σ.1.1, σ.2, σ.1.2⟩, fun _ => rfl, fun _ => rfl⟩)
  have h2 : ∀ σ : {σ : H // σ ≠ 1}, (fixedBy X σ.1).ncard =
      Nat.card {x : T // σ.1 • x.1 = x.1} := fun σ => by
    rw [← Nat.card_coe_set_eq]
    refine Nat.card_congr ⟨fun x => ⟨⟨x.1, ?_⟩, x.2⟩, fun x => ⟨x.1.1, x.2⟩,
      fun _ => rfl, fun _ => rfl⟩
    by_contra hx
    have : σ.1 ∈ stabilizer H x.1 := x.2
    rw [hT _ hx, Subgroup.mem_bot] at this
    exact σ.2 this
  rw [← Finset.sum_coe_sort, Finset.sum_congr rfl fun x _ => h1 x,
    Finset.sum_congr rfl fun σ _ => h2 σ]
  exact sum_card_comm fun (x : T) (σ : {σ : H // σ ≠ 1}) => σ.1 • x.1 = x.1

end group

section action

variable {k E : Type*} [Field k] [Field E] [Algebra k E]

/-- Automorphisms permute the points: `(σ • ν) f = ν (σ⁻¹ f)`. -/
instance : MulAction (E ≃ₐ[k] E) (curvePoints k E) where
  smul σ ν := ⟨fun f => ν.1 (σ.symm f), comp_mem_curvePoints ν.2 σ.symm⟩
  one_smul _ := rfl
  mul_smul _ _ _ := rfl

theorem smul_apply (σ : E ≃ₐ[k] E) (ν : curvePoints k E) (f : E) :
    (σ • ν).1 f = ν.1 (σ.symm f) := rfl

end action

section galois

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
variable {E : Type*} [Field E] [Algebra k E] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]
variable [Algebra F E] [IsScalarTower k F E] [IsScalarTower k[X] F E]
  [IsScalarTower (RatFunc k) F E] [FiniteDimensional F E] [Algebra.IsSeparable F E] [IsGalois F E]

/-- The place as a point. -/
noncomputable def toPoint (P : Place (chart₁ k E) (chart₂ k E)) : curvePoints k E :=
  ⟨pord P, pord_mem_curvePoints P⟩

theorem toPoint_bijective :
    Function.Bijective (toPoint : Place (chart₁ k E) (chart₂ k E) → curvePoints k E) :=
  ⟨fun _ _ h => place_unique fun x _ => congrFun (congrArg Subtype.val h) x, fun ν => by
    obtain ⟨P, hP⟩ := mem_curvePoints_iff.1 ν.2
    exact ⟨P, Subtype.ext hP.symm⟩⟩

variable {H : Subgroup (E ≃ₐ[k] E)}
  (hH : ∀ σ : E ≃ₐ[k] E, σ ∈ H ↔ ∀ x : F, σ (algebraMap F E x) = algebraMap F E x)
include hH

/-- The orbits of `H` are the fibres of the places of `E` over those of `F`. -/
theorem mem_orbit_iff_under (P Q : Place (chart₁ k E) (chart₂ k E)) :
    toPoint Q ∈ orbit H (toPoint P) ↔ under k F Q = under k F P := by
  constructor
  · rintro ⟨⟨σ, hσ⟩, h⟩
    have hσ' := (hH _).1 (H.inv_mem hσ)
    exact under_eq_of_comp (k := k) (AlgEquiv.ofRingEquiv (f := (σ⁻¹ : E ≃ₐ[k] E).toRingEquiv) hσ')
      fun x _ => (congrFun (congrArg Subtype.val h) x).symm
  · intro h
    obtain ⟨σ, hσ⟩ := exists_comp_of_under_eq (k := k) (F := F) h
    refine ⟨⟨(σ.restrictScalars k)⁻¹, H.inv_mem ((hH _).2 fun x => σ.commutes x)⟩,
      Subtype.ext (funext fun x => ?_)⟩
    change pord P (σ x) = pord Q x
    by_cases hx : x = 0
    · rw [hx, map_zero, pord_zero, pord_zero]
    · exact (hσ x hx).symm

theorem ncard_orbit (P : Place (chart₁ k E) (chart₂ k E)) :
    (orbit H (toPoint P)).ncard = fibreCard k F E (under k F P) := by
  rw [← ncard_fibre, ← Set.ncard_image_of_injective _ (toPoint_bijective (k := k) (E := E)).1]
  congr 1
  ext ν
  obtain ⟨Q, rfl⟩ := (toPoint_bijective (k := k) (E := E)).2 ν
  rw [mem_orbit_iff_under hH, (toPoint_bijective (k := k) (E := E)).1.mem_set_image]
  rfl

/-- The order of the group is the degree. -/
theorem natCard_eq_finrank : Nat.card H = Module.finrank F E := by
  rw [← IsGalois.card_aut_eq_finrank F E]
  refine Nat.card_congr ⟨fun σ => AlgEquiv.ofRingEquiv (f := σ.1.toRingEquiv) ((hH _).1 σ.2),
    fun σ => ⟨σ.restrictScalars k, (hH _).2 fun x => σ.commutes x⟩, fun _ => rfl, fun _ => rfl⟩

variable [IsAlgClosed k]

/-- **The order of a stabiliser is the ramification index.** -/
theorem card_stabilizer (P : Place (chart₁ k E) (chart₂ k E)) :
    Nat.card (stabilizer H (toPoint P)) = placeIdx k F E (under k F P) := by
  have h1 := (stabilizer H (toPoint P)).card_mul_index
  rw [index_stabilizer, ncard_orbit hH, natCard_eq_finrank hH, ← placeIdx_mul_fibreCard k F E] at h1
  have h2 := placeIdx_mul_fibreCard k F E (under k F P)
  have h3 : 0 < Module.finrank F E := Module.finrank_pos
  exact Nat.eq_of_mul_eq_mul_right
    (Nat.pos_of_ne_zero fun h => by rw [h, mul_zero] at h2; omega) h1

variable [CharZero k]

/-- **The Riemann–Hurwitz formula by stabilisers.** -/
theorem riemannHurwitz_stabilizer : ∃ T : Finset (curvePoints k E),
    (∀ ν ∉ T, stabilizer H ν = ⊥) ∧
    (2 * genus k E - 2 : ℤ) = Nat.card H * (2 * genus k F - 2) +
      ∑ ν ∈ T, (Nat.card (stabilizer H ν) - 1 : ℕ) := by
  obtain ⟨S, hS, hRH⟩ := exists_riemannHurwitz_finset k F E
  have hpos : 0 < Module.finrank F E := Module.finrank_pos
  have hf : ∀ v, {P : Place (chart₁ k E) (chart₂ k E) | under k F P = v}.Finite := fun v => by
    refine Set.finite_of_ncard_ne_zero ?_
    rw [ncard_fibre]
    intro h
    have := placeIdx_mul_fibreCard k F E v
    rw [h, mul_zero] at this
    omega
  have hdis : (S : Set (Place (chart₁ k F) (chart₂ k F))).PairwiseDisjoint
      fun v => (hf v).toFinset := fun v _ w _ hvw => by
    rw [Function.onFun, Finset.disjoint_left]
    intro P h1 h2
    exact hvw (((hf v).mem_toFinset.1 h1).symm.trans ((hf w).mem_toFinset.1 h2))
  let T : Finset (curvePoints k E) := (S.disjiUnion (fun v => (hf v).toFinset) hdis).map
    ⟨toPoint, (toPoint_bijective (k := k) (E := E)).1⟩
  have hT : ∀ P : Place (chart₁ k E) (chart₂ k E), toPoint P ∈ T ↔ under k F P ∈ S := fun P => by
    simp only [T, Finset.mem_map, Function.Embedding.coeFn_mk, Finset.mem_disjiUnion,
      Set.Finite.mem_toFinset, Set.mem_setOf_eq]
    constructor
    · rintro ⟨Q, ⟨v, hv, hQ⟩, h⟩
      rw [← (toPoint_bijective (k := k) (E := E)).1 h, hQ]; exact hv
    · intro h
      exact ⟨P, ⟨_, h, rfl⟩, rfl⟩
  refine ⟨T, fun ν hν => ?_, ?_⟩
  · obtain ⟨P, rfl⟩ := (toPoint_bijective (k := k) (E := E)).2 ν
    rw [hT] at hν
    have := card_stabilizer hH P
    rw [hS _ hν] at this
    exact Subgroup.card_eq_one.1 this
  · have h1 : ∑ ν ∈ T, (Nat.card (stabilizer H ν) - 1) =
        ∑ v ∈ S, fibreCard k F E v * (placeIdx k F E v - 1) := by
      rw [Finset.sum_map, Finset.sum_disjiUnion]
      refine Finset.sum_congr rfl fun v _ => ?_
      rw [Finset.sum_congr rfl (g := fun _ => placeIdx k F E v - 1) fun P hP => by
          rw [Function.Embedding.coeFn_mk, card_stabilizer hH, (hf v).mem_toFinset.1 hP],
        Finset.sum_const, ← Set.ncard_eq_toFinset_card _ (hf v), ncard_fibre, smul_eq_mul]
    have h2 : ∀ v ∈ S, (Module.finrank F E : ℚ) * (1 - (placeIdx k F E v : ℚ)⁻¹) =
        ((fibreCard k F E v * (placeIdx k F E v - 1) : ℕ) : ℚ) := fun v _ => by
      have h3 := one_le_placeIdx k F E v
      have h4 : (placeIdx k F E v : ℚ) ≠ 0 := Nat.cast_ne_zero.2 (by omega)
      rw [← placeIdx_mul_fibreCard k F E v, Nat.cast_mul, Nat.cast_mul, Nat.cast_sub h3,
        mul_sub, mul_one, mul_right_comm, mul_inv_cancel₀ h4]
      push_cast
      ring
    rw [mul_add, Finset.mul_sum, Finset.sum_congr rfl h2, ← Nat.cast_sum, ← h1] at hRH
    rw [natCard_eq_finrank hH]
    have h5 : ((2 * genus k E - 2 : ℤ) : ℚ) = ((Module.finrank F E * (2 * genus k F - 2) +
        ((∑ ν ∈ T, (Nat.card (stabilizer H ν) - 1) : ℕ) : ℤ) : ℤ) : ℚ) := by
      push_cast at hRH ⊢
      exact hRH
    exact_mod_cast h5

end galois

end RiemannRoch
