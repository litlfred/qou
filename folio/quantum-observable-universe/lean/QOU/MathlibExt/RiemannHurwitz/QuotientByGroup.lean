import QOU.MathlibExt.RiemannHurwitz.CyclicStabilizer

/-!
# The quotient of a curve by a finite group

`exists_quotient`: for a finite group `H` of automorphisms of the function field `E` of a curve of
genus `g` over an algebraically closed field of characteristic zero, a number `g'`, the genus of
the fixed field, with

* `2 g - 2 = |H| (2 g' - 2) + Σ (|Stab ν| - 1)`, the sum over the points `ν`;
* the same formula by branch points, in which `a` occurs as an index as often as `|H| / a` divides
  the number of points with a stabiliser of order `a`;
* `g' = ⌊g / |H|⌋` if `H` fixes a point that is not a Weierstrass point;
* if `|H| = 2` and `g' = 0`, then `H` fixes every Weierstrass point.

The statement mentions no coordinate. The proof gives `E` and the fixed field a common one.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

/-- What the quotient by `H` satisfies; `g'` is its genus and `g` that of the curve. -/
structure IsQuotientGenus (k : Type*) {E : Type*} [Field k] [Field E] [Algebra k E]
    (H : Subgroup (E ≃ₐ[k] E)) (g g' : ℕ) : Prop where
  hurwitz : ∃ T : Finset (curvePoints k E), (∀ ν ∉ T, stabilizer H ν = ⊥) ∧
    (2 * g - 2 : ℤ) = Nat.card H * (2 * g' - 2) + ∑ ν ∈ T, (Nat.card (stabilizer H ν) - 1 : ℕ)
  eq_div : ∀ ν : curvePoints k E, ν.1 ∉ weierstrassSet k E g → stabilizer H ν = ⊤ →
    g' = g / Nat.card H
  signature : ∃ l : List ℕ, (∀ a ∈ l, 1 ≤ a) ∧
    (∀ n, 2 ≤ n → {ν : curvePoints k E | Nat.card (stabilizer H ν) = n}.ncard * n =
      l.count n * Nat.card H) ∧
    (2 * g - 2 : ℚ) = Nat.card H * (2 * g' - 2 + (l.map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum)
  double : Nat.card H = 2 → g' = 0 → ∀ ν : curvePoints k E, ν.1 ∈ weierstrassSet k E g →
    stabilizer H ν = ⊤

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
variable [IsAlgClosed k] [CharZero k]

theorem isWeierstrass_iff_mem (P : Place (chart₁ k E) (chart₂ k E)) :
    IsWeierstrass k E P ↔ (toPoint P).1 ∈ weierstrassSet k E (genus k E) := by
  rw [isWeierstrass_iff mem_range_of_isAlgClosed
    (fun P Q h => place_unique fun x _ => congrFun h x)]
  exact ⟨fun h => ⟨pord_mem_curvePoints P, h⟩, fun h => h.2⟩

/-- The number of points with a stabiliser of order `n`, by branch points. -/
theorem exists_signature {H : Subgroup (E ≃ₐ[k] E)}
    (hH : ∀ σ : E ≃ₐ[k] E, σ ∈ H ↔ ∀ x : F, σ (algebraMap F E x) = algebraMap F E x) :
    ∃ l : List ℕ, (∀ a ∈ l, 1 ≤ a) ∧
      (∀ n, 2 ≤ n → {ν : curvePoints k E | Nat.card (stabilizer H ν) = n}.ncard * n =
        l.count n * Nat.card H) ∧
      (2 * genus k E - 2 : ℚ) = Nat.card H * (2 * genus k F - 2 +
        (l.map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum) := by
  classical
  obtain ⟨S, hS, hRH⟩ := exists_riemannHurwitz_finset k F E
  have hinj := (toPoint_bijective (k := k) (E := E)).1
  refine ⟨S.toList.map (placeIdx k F E), fun a ha => ?_, fun n hn => ?_, ?_⟩
  · obtain ⟨w, _, rfl⟩ := List.mem_map.1 ha
    exact one_le_placeIdx k F E w
  · have hf : ∀ v, {P : Place (chart₁ k E) (chart₂ k E) | under k F P = v}.Finite := fun v => by
      refine Set.finite_of_ncard_ne_zero ?_
      rw [ncard_fibre]
      intro h
      have := placeIdx_mul_fibreCard k F E v
      have : 0 < Module.finrank F E := Module.finrank_pos
      rw [h, mul_zero] at *
      omega
    have h1 : {ν : curvePoints k E | Nat.card (stabilizer H ν) = n} =
        ((S.filter fun v => placeIdx k F E v = n).biUnion fun v =>
          (hf v).toFinset.image toPoint : Finset (curvePoints k E)) := by
      ext ν
      obtain ⟨P, rfl⟩ := (toPoint_bijective (k := k) (E := E)).2 ν
      rw [Set.mem_setOf_eq, card_stabilizer hH, Finset.mem_coe, Finset.mem_biUnion]
      constructor
      · intro h
        refine ⟨under k F P, Finset.mem_filter.2 ⟨?_, h⟩, Finset.mem_image_of_mem _
          ((hf _).mem_toFinset.2 rfl)⟩
        by_contra h2
        rw [hS _ h2] at h
        omega
      · rintro ⟨v, hv, h⟩
        obtain ⟨Q, hQ, h⟩ := Finset.mem_image.1 h
        rw [← hinj h, (hf v).mem_toFinset.1 hQ]
        exact (Finset.mem_filter.1 hv).2
    have h2 : (S.toList.map (placeIdx k F E)).count n =
        (S.filter fun v => placeIdx k F E v = n).card := by
      rw [← Multiset.coe_count, ← Multiset.map_coe, Finset.coe_toList, Multiset.count_map]
      simp only [eq_comm]
      rfl
    rw [h1, Set.ncard_coe_finset, Finset.card_biUnion, h2, Finset.sum_mul, natCard_eq_finrank hH,
      Finset.card_eq_sum_ones, Finset.sum_mul]
    · refine Finset.sum_congr rfl fun v hv => ?_
      rw [Finset.card_image_of_injective _ hinj, ← Set.ncard_eq_toFinset_card _ (hf v),
        ncard_fibre, one_mul, ← placeIdx_mul_fibreCard k F E v, (Finset.mem_filter.1 hv).2,
        mul_comm]
    · intro v _ w _ hvw
      rw [Function.onFun, Finset.disjoint_left]
      intro ν h1 h2
      obtain ⟨P, hP, rfl⟩ := Finset.mem_image.1 h1
      obtain ⟨Q, hQ, h⟩ := Finset.mem_image.1 h2
      have := hinj h
      subst this
      exact hvw (((hf v).mem_toFinset.1 hP).symm.trans ((hf w).mem_toFinset.1 hQ))
  · rw [hRH, natCard_eq_finrank hH, List.map_map]
    congr 2
    exact (Finset.sum_map_toList S _).symm

theorem isQuotientGenus_galois {H : Subgroup (E ≃ₐ[k] E)}
    (hH : ∀ σ : E ≃ₐ[k] E, σ ∈ H ↔ ∀ x : F, σ (algebraMap F E x) = algebraMap F E x) :
    IsQuotientGenus k H (genus k E) (genus k F) := by
  have horb : ∀ P : Place (chart₁ k E) (chart₂ k E), stabilizer H (toPoint P) = ⊤ ↔
      ∀ Q, under k F Q = under k F P → Q = P := fun P => by
    constructor
    · intro h Q hQ
      obtain ⟨σ, hσ⟩ := (mem_orbit_iff_under hH P Q).2 hQ
      have h1 : σ • toPoint P = toPoint P := by
        rw [← mem_stabilizer_iff, h]; exact Subgroup.mem_top σ
      exact (toPoint_bijective (k := k) (E := E)).1 (hσ.symm.trans h1)
    · intro h
      rw [eq_top_iff]
      intro σ _
      obtain ⟨Q, hQ⟩ := (toPoint_bijective (k := k) (E := E)).2 (σ • toPoint P)
      have h1 := h Q ((mem_orbit_iff_under hH P Q).1 (hQ ▸ mem_orbit _ σ))
      rw [mem_stabilizer_iff, ← hQ, h1]
  refine ⟨riemannHurwitz_stabilizer hH, fun ν hν hs => ?_, exists_signature hH, fun h2 h0 ν hν => ?_⟩
  · obtain ⟨P, rfl⟩ := (toPoint_bijective (k := k) (E := E)).2 ν
    rw [natCard_eq_finrank hH]
    exact genus_eq_div ((horb P).1 hs) fun h => hν ((isWeierstrass_iff_mem P).1 h)
  · obtain ⟨P, rfl⟩ := (toPoint_bijective (k := k) (E := E)).2 ν
    rw [horb]
    intro Q hQ
    by_contra hne
    exact not_isWeierstrass_of_double ((natCard_eq_finrank hH).symm.trans h2) h0 hne hQ
      ((isWeierstrass_iff_mem P).2 hν)

end galois

section group

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-- **The quotient by a finite group.** -/
theorem exists_quotient [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
    [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
    [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
    [Algebra.IsSeparable (RatFunc k) E] (H : Subgroup (E ≃ₐ[k] E)) [Finite H] :
    ∃ g', IsQuotientGenus k H (genus k E) g' := by
  haveI : CharZero (RatFunc k) := charZero_of_injective_algebraMap (algebraMap k _).injective
  let F : IntermediateField k E := FixedPoints.intermediateField H
  haveI : Module.Finite F E := inferInstanceAs (Module.Finite (FixedPoints.subfield H E) E)
  haveI : IsGalois F E := inferInstanceAs (IsGalois (FixedPoints.subfield H E) E)
  have hH : ∀ σ : E ≃ₐ[k] E, σ ∈ H ↔ ∀ x : F, σ (algebraMap F E x) = algebraMap F E x := by
    intro σ
    constructor
    · intro hσ x
      exact x.2 ⟨σ, hσ⟩
    · intro h
      obtain ⟨τ, hτ⟩ := (FixedPoints.toAlgAut_bijective H E).2
        (AlgEquiv.ofRingEquiv (f := σ.toRingEquiv) h)
      have : σ = τ.1 := AlgEquiv.ext fun x => (DFunLike.congr_fun hτ x).symm
      rw [this]
      exact τ.2
  -- a coordinate in the fixed field
  obtain ⟨x, hx⟩ : ∃ x : F, Transcendental k x := by
    by_contra h
    push_neg at h
    haveI : Algebra.IsAlgebraic k F := ⟨fun x => not_not.1 (h x)⟩
    haveI : Algebra.IsAlgebraic k E := Algebra.IsAlgebraic.trans k F E
    have hinj : Function.Injective (algebraMap k[X] E) := by
      rw [injective_iff_map_eq_zero]
      intro p hp
      by_contra h0
      exact algebraMap_poly_ne_zero h0 hp
    exact (transcendental_algebraMap_iff hinj).2 (transcendental_X k)
      (Algebra.IsAlgebraic.isAlgebraic _)
  haveI : Fact (Transcendental k x) := ⟨hx⟩
  haveI hxE : Fact (Transcendental k (x : E)) :=
    ⟨(transcendental_algebraMap_iff (algebraMap F E).injective).2 hx⟩
  let F' := Rebase k F x
  let E' := Rebase k E (x : E)
  haveI : FiniteDimensional (RatFunc k) E' := finiteDimensional_rebase (k := k) (x : E)
  haveI : FiniteDimensional (RatFunc k) F' := FiniteDimensional.left (RatFunc k) F' E'
  haveI : FiniteDimensional F' E' := inferInstanceAs (Module.Finite F E)
  haveI : IsGalois F' E' := inferInstanceAs (IsGalois F E)
  have hgen : genus k E = genus k E' := genus_congr (Rebase.equiv (k := k) (x : E))
  refine ⟨genus k F', ?_⟩
  rw [hgen]
  exact isQuotientGenus_galois (k := k) (F := F') (E := E') (H := H) hH

end group

end RiemannRoch
