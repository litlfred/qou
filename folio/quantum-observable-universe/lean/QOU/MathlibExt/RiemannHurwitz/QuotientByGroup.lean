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

`exists_quotient_field`: the points of the quotient are the orbits, and the order at `ν` is `|Stab ν|` times the order below.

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
  line : g' = 0 → ∀ ν : curvePoints k E, ∃ x : E, Transcendental k x ∧ (∀ σ ∈ H, σ x = x) ∧
    ν.1 x = -Nat.card (stabilizer H ν) ∧ (∀ μ ∉ orbit H ν, 0 ≤ μ.1 x) ∧
    ∀ f : E, (∀ σ ∈ H, σ f = f) → f ∈ IntermediateField.adjoin k {x}
  rational : ∀ w : E, Transcendental k w → (∀ σ ∈ H, σ w = w) →
    (∀ f : E, (∀ σ ∈ H, σ f = f) → f ∈ IntermediateField.adjoin k {w}) → g' = 0

section line

variable {k : Type*} [Field k] [IsAlgClosed k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- A function whose only pole is simple generates the function field. -/
theorem isRational_of_pole {p : Place (chart₁ k F) (chart₂ k F)} {x : F} (hx : x ≠ 0)
    (h1 : pord p x = -1) (h2 : ∀ q, q ≠ p → 0 ≤ pord q x) : IsRational k x := by
  have ht : Transcendental k x := fun ha => by
    have := pord_const p hx ha
    omega
  haveI : Fact (Transcendental k x) := ⟨ht⟩
  refine ⟨ht, ?_⟩
  have hW : (0 : Divisor (chart₁ k F) (chart₂ k F)) ≤ pointDiv k F p 1 := by
    rw [← pointDiv_zero (k := k) p]; exact pointDiv_mono p (by norm_num)
  have hrank := Hyperelliptic.rank_coord_le (k := k) hW (d := 1)
    (by rw [deg_pointDiv, placeDeg_eq_one]; norm_num) ((mem_L_pointDiv hx).2 ⟨h1.ge, h2⟩)
  haveI : FiniteDimensional (RatFunc k) (Rebase k F x) :=
    Module.rank_lt_aleph0_iff.1 (hrank.trans_lt (Cardinal.natCast_lt_aleph0))
  have hfin : Module.finrank (RatFunc k) (Rebase k F x) = 1 := by
    refine le_antisymm ?_ Module.finrank_pos
    rw [← Module.finrank_eq_rank] at hrank
    exact_mod_cast hrank
  rw [eq_top_iff]
  intro f _
  obtain ⟨r, hr⟩ := (finrank_eq_one_iff_of_nonzero' (1 : Rebase k F x) one_ne_zero).1 hfin f
  rw [Algebra.smul_def, mul_one] at hr
  rw [← hr, Rebase.algebraMap_ratFunc]
  refine (IntermediateField.mem_adjoin_simple_iff k _).2 ⟨r.num, r.denom, ?_⟩
  conv_lhs => rw [← RatFunc.num_div_denom r]
  rw [map_div₀, Rebase.lift_algebraMap, Rebase.lift_algebraMap]
  rfl

end line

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
    have hdis : ((S.filter fun v => placeIdx k F E v = n : Finset _) :
        Set (Place (chart₁ k F) (chart₂ k F))).PairwiseDisjoint
          fun v => (hf v).toFinset := fun v _ w _ hvw => by
      rw [Function.onFun, Finset.disjoint_left]
      intro P h1 h2
      exact hvw (((hf v).mem_toFinset.1 h1).symm.trans ((hf w).mem_toFinset.1 h2))
    have h1 : {ν : curvePoints k E | Nat.card (stabilizer H ν) = n} =
        (((S.filter fun v => placeIdx k F E v = n).disjiUnion (fun v => (hf v).toFinset) hdis).map
          ⟨toPoint, hinj⟩ : Finset (curvePoints k E)) := by
      ext ν
      obtain ⟨P, rfl⟩ := (toPoint_bijective (k := k) (E := E)).2 ν
      rw [Set.mem_setOf_eq, card_stabilizer hH, Finset.mem_coe, Finset.mem_map]
      simp only [Finset.mem_disjiUnion, Function.Embedding.coeFn_mk]
      constructor
      · intro h
        refine ⟨P, ⟨under k F P, Finset.mem_filter.2 ⟨?_, h⟩, (hf _).mem_toFinset.2 rfl⟩, rfl⟩
        by_contra h2
        rw [hS _ h2] at h
        omega
      · rintro ⟨Q, ⟨v, hv, hQ⟩, h⟩
        rw [← hinj h, (hf v).mem_toFinset.1 hQ]
        exact (Finset.mem_filter.1 hv).2
    have h2 : (S.toList.map (placeIdx k F E)).count n =
        (S.filter fun v => placeIdx k F E v = n).card := by
      rw [← Multiset.coe_count, ← Multiset.map_coe, Finset.coe_toList, Multiset.count_map]
      simp only [eq_comm]
      rfl
    rw [h1, Set.ncard_coe_finset, Finset.card_map, Finset.card_disjiUnion, h2, Finset.sum_mul,
      natCard_eq_finrank hH, Finset.card_eq_sum_ones, Finset.sum_mul]
    refine Finset.sum_congr rfl fun v hv => ?_
    rw [← Set.ncard_eq_toFinset_card _ (hf v), ncard_fibre, one_mul,
      ← placeIdx_mul_fibreCard k F E v, (Finset.mem_filter.1 hv).2, mul_comm]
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
  have hfix : ∀ f : E, (∀ σ ∈ H, σ f = f) → ∃ z : F, algebraMap F E z = f := fun f hf =>
    (IsGalois.mem_range_algebraMap_iff_fixed (F := F) f).2 fun σ =>
      hf (σ.restrictScalars k) ((hH _).2 fun x => σ.commutes x)
  refine ⟨riemannHurwitz_stabilizer hH, fun ν hν hs => ?_, exists_signature hH, fun h2 h0 ν hν => ?_,
    fun h0 ν => ?_, fun w hw hwH hgen => ?_⟩
  · obtain ⟨P, rfl⟩ := (toPoint_bijective (k := k) (E := E)).2 ν
    rw [natCard_eq_finrank hH]
    exact genus_eq_div ((horb P).1 hs) fun h => hν ((isWeierstrass_iff_mem P).1 h)
  · obtain ⟨P, rfl⟩ := (toPoint_bijective (k := k) (E := E)).2 ν
    rw [horb]
    intro Q hQ
    by_contra hne
    exact not_isWeierstrass_of_double ((natCard_eq_finrank hH).symm.trans h2) h0 hne hQ
      ((isWeierstrass_iff_mem P).2 hν)
  · obtain ⟨P, rfl⟩ := (toPoint_bijective (k := k) (E := E)).2 ν
    obtain ⟨x, hx, h1, h2⟩ := isPoleOrder_one h0 (under k F P)
    have hr := isRational_of_pole hx (by simpa using h1) h2
    refine ⟨algebraMap F E x, (transcendental_algebraMap_iff (algebraMap F E).injective).2 hr.trans,
      fun σ hσ => (hH σ).1 hσ x, ?_, fun μ hμ => ?_, fun f hf => ?_⟩
    · change pord P (algebraMap F E x) = _
      rw [pord_algebraMap P hx, h1, card_stabilizer hH]
      push_cast; ring
    · obtain ⟨Q, rfl⟩ := (toPoint_bijective (k := k) (E := E)).2 μ
      change 0 ≤ pord Q (algebraMap F E x)
      rw [pord_algebraMap Q hx]
      exact mul_nonneg (Int.natCast_nonneg _) (h2 _ fun h => hμ ((mem_orbit_iff_under hH P Q).2 h))
    · obtain ⟨z, rfl⟩ := hfix f hf
      obtain ⟨r, s, hz⟩ := (IntermediateField.mem_adjoin_simple_iff k z).1
        (hr.gen ▸ IntermediateField.mem_top : z ∈ IntermediateField.adjoin k {x})
      refine (IntermediateField.mem_adjoin_simple_iff k _).2 ⟨r, s, ?_⟩
      rw [aeval_algebraMap_apply, aeval_algebraMap_apply, ← map_div₀, ← hz]
  · obtain ⟨z, rfl⟩ := hfix w hwH
    refine (genus_rational (K := k) (s := z) ⟨(transcendental_algebraMap_iff
      (algebraMap F E).injective).1 hw, ?_⟩).1
    rw [eq_top_iff]
    intro f _
    obtain ⟨r, s, hf⟩ := (IntermediateField.mem_adjoin_simple_iff k _).1
      (hgen (algebraMap F E f) fun σ hσ => (hH σ).1 hσ f)
    refine (IntermediateField.mem_adjoin_simple_iff k _).2 ⟨r, s, (algebraMap F E).injective ?_⟩
    rw [hf, map_div₀, aeval_algebraMap_apply, aeval_algebraMap_apply]

/-- A point `ν` of the curve lies over one point `β ν` of the quotient, and `ν = |Stab ν| (β ν)` on `F`. The points over one point are one
orbit. -/
theorem quotient_points_galois {H : Subgroup (E ≃ₐ[k] E)}
    (hH : ∀ σ : E ≃ₐ[k] E, σ ∈ H ↔ ∀ x : F, σ (algebraMap F E x) = algebraMap F E x) :
    ∃ β : curvePoints k E → curvePoints k F, Function.Surjective β ∧ (∀ ν ν', β ν = β ν' ↔ ν ∈ orbit H ν') ∧
      ∀ ν, ∀ x : F, x ≠ 0 → ν.1 (algebraMap F E x) = Nat.card (stabilizer H ν) * (β ν).1 x := by
  let P : curvePoints k E → Place (chart₁ k E) (chart₂ k E) := (Equiv.ofBijective _ toPoint_bijective).symm
  have hP : ∀ ν, toPoint (P ν) = ν := (Equiv.ofBijective _ toPoint_bijective).apply_symm_apply
  let β : curvePoints k E → curvePoints k F := fun ν => toPoint (under k F (P ν))
  have b1 : Function.Surjective β := fun μ => by
    obtain ⟨p, rfl⟩ := toPoint_bijective.2 μ
    have h2 : {Q : Place (chart₁ k E) (chart₂ k E) | under k F Q = p}.ncard ≠ 0 := by
      rw [ncard_fibre]
      intro h
      have := placeIdx_mul_fibreCard k F E p
      have : 0 < Module.finrank F E := Module.finrank_pos
      rw [h, mul_zero] at *
      omega
    obtain ⟨Q, hQ⟩ := Set.nonempty_of_ncard_ne_zero h2
    refine ⟨toPoint Q, ?_⟩
    have : P (toPoint Q) = Q := (Equiv.ofBijective _ toPoint_bijective).symm_apply_apply Q
    exact congrArg toPoint ((congrArg _ this).trans hQ)
  have b2 : ∀ ν ν' : curvePoints k E, β ν = β ν' ↔ ν ∈ orbit H ν' := fun ν ν' => by
    refine toPoint_bijective.1.eq_iff.trans ?_
    have := mem_orbit_iff_under (k := k) (F := F) (E := E) (H := H) hH (P ν') (P ν)
    rw [hP, hP] at this
    exact this.symm
  have b3 : ∀ ν : curvePoints k E, ∀ x : F, x ≠ 0 → ν.1 (algebraMap F E x) = Nat.card (stabilizer H ν) * (β ν).1 x := fun ν x hx => by
    have h3 := pord_algebraMap (k := k) (F := F) (E := E) (P ν) hx
    rw [← card_stabilizer (k := k) (F := F) (E := E) (H := H) hH, hP] at h3
    have h4 : pord (P ν) (algebraMap F E x) = ν.1 (algebraMap F E x) := congrFun (congrArg Subtype.val (hP ν)) _
    exact h4.symm.trans h3
  exact ⟨β, b1, b2, b3⟩

omit [Algebra k[X] F] [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F] [IsScalarTower k[X] F E]
  [IsScalarTower (RatFunc k) F E] [FiniteDimensional F E] [Algebra.IsSeparable F E] [IsGalois F E] in
/-- **The quotient of a curve by a finite group `H`, for a field `F` that is isomorphic to the field of invariant functions.** There is a
coordinate of `F` for which the genus of `F` is the genus of the quotient, and the points of `F` are the orbits: a point `ν` of the curve
lies over one point `β ν`, and `ν = |Stab ν| (β ν)` on `F`. -/
theorem exists_quotient_field (H : Subgroup (E ≃ₐ[k] E)) [Finite H]
    (hF : ∀ f : E, f ∈ Set.range (algebraMap F E) ↔ ∀ σ ∈ H, σ f = f) :
    ∃ (_ : Algebra k[X] F) (_ : Algebra (RatFunc k) F) (_ : IsScalarTower k[X] (RatFunc k) F) (_ : IsScalarTower k k[X] F)
      (_ : IsScalarTower k (RatFunc k) F) (_ : FiniteDimensional (RatFunc k) F) (_ : Algebra.IsSeparable (RatFunc k) F),
      IsQuotientGenus k H (genus k E) (genus k F) ∧
      ∃ β : curvePoints k E → curvePoints k F, Function.Surjective β ∧ (∀ ν ν', β ν = β ν' ↔ ν ∈ orbit H ν') ∧
        ∀ ν, ∀ x : F, x ≠ 0 → ν.1 (algebraMap F E x) = Nat.card (stabilizer H ν) * (β ν).1 x := by
  haveI : CharZero (RatFunc k) := charZero_of_injective_algebraMap (algebraMap k _).injective
  let K : IntermediateField k E := FixedPoints.intermediateField H
  haveI : Module.Finite K E := inferInstanceAs (Module.Finite (FixedPoints.subfield H E) E)
  haveI : IsGalois K E := inferInstanceAs (IsGalois (FixedPoints.subfield H E) E)
  have hK : ∀ x : F, algebraMap F E x ∈ K := fun x σ => (hF _).1 ⟨x, rfl⟩ σ.1 σ.2
  let e : F ≃+* K := RingEquiv.ofBijective ((algebraMap F E).codRestrict K.toSubfield hK) ⟨fun a b h => (algebraMap F E).injective (congrArg Subtype.val h),
    fun y => by
      obtain ⟨x, hx⟩ := (hF y.1).2 fun σ hσ => y.2 ⟨σ, hσ⟩
      exact ⟨x, Subtype.ext hx⟩⟩
  have he : (algebraMap F E).comp (e.symm : K →+* F) = RingHom.comp (RingEquiv.refl E : E →+* E) (algebraMap K E) := RingHom.ext fun y =>
    congrArg Subtype.val (e.apply_symm_apply y)
  haveI : Module.Finite F E := Module.Finite.of_equiv_equiv e.symm (RingEquiv.refl E) he
  haveI : IsGalois F E := IsGalois.of_equiv_equiv (f := e.symm) (g := RingEquiv.refl E) he
  have hH : ∀ σ : E ≃ₐ[k] E, σ ∈ H ↔ ∀ x : F, σ (algebraMap F E x) = algebraMap F E x := by
    intro σ
    refine ⟨fun hσ x => (hF _).1 ⟨x, rfl⟩ σ hσ, fun h => ?_⟩
    obtain ⟨τ, hτ⟩ := (FixedPoints.toAlgAut_bijective H E).2
      (AlgEquiv.ofRingEquiv (f := σ.toRingEquiv) fun y => by
        obtain ⟨x, hx⟩ := e.surjective y
        rw [← hx]; exact h x)
    have : σ = τ.1 := AlgEquiv.ext fun x => (DFunLike.congr_fun hτ x).symm
    rw [this]
    exact τ.2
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
  haveI hxE : Fact (Transcendental k (algebraMap F E x)) :=
    ⟨(transcendental_algebraMap_iff (algebraMap F E).injective).2 hx⟩
  letI : Algebra (Rebase k F x) (Rebase k E (algebraMap F E x)) := inferInstanceAs (Algebra F E)
  haveI : FiniteDimensional (RatFunc k) (Rebase k E (algebraMap F E x)) := finiteDimensional_rebase (k := k) (algebraMap F E x)
  haveI : IsScalarTower k (Rebase k F x) (Rebase k E (algebraMap F E x)) := inferInstanceAs (IsScalarTower k F E)
  haveI : IsScalarTower k[X] (Rebase k F x) (Rebase k E (algebraMap F E x)) := IsScalarTower.of_algebraMap_eq fun p => (aeval_algebraMap_apply E x p)
  haveI : IsScalarTower (RatFunc k) (Rebase k F x) (Rebase k E (algebraMap F E x)) := IsScalarTower.of_algebraMap_eq fun u => by
    refine DFunLike.congr_fun (algHom_ext_X (Rebase.lift (k := k) (algebraMap F E x))
      ((IsScalarTower.toAlgHom k (Rebase k F x) (Rebase k E (algebraMap F E x))).comp (Rebase.lift (k := k) x)) ?_) u
    rw [Rebase.lift_X, AlgHom.comp_apply, Rebase.lift_X]
    rfl
  haveI : FiniteDimensional (RatFunc k) (Rebase k F x) := FiniteDimensional.left (RatFunc k) (Rebase k F x) (Rebase k E (algebraMap F E x))
  haveI : FiniteDimensional (Rebase k F x) (Rebase k E (algebraMap F E x)) := inferInstanceAs (Module.Finite F E)
  haveI : IsGalois (Rebase k F x) (Rebase k E (algebraMap F E x)) := inferInstanceAs (IsGalois F E)
  have hgen : genus k E = genus k (Rebase k E (algebraMap F E x)) := genus_congr (Rebase.equiv (k := k) (algebraMap F E x))
  have hpts := fun (H' : Subgroup ((Rebase k E (algebraMap F E x)) ≃ₐ[k] (Rebase k E (algebraMap F E x)))) h =>
    quotient_points_galois (k := k) (F := Rebase k F x) (H := H') h
  have hgal := fun (H' : Subgroup ((Rebase k E (algebraMap F E x)) ≃ₐ[k] (Rebase k E (algebraMap F E x)))) h =>
    isQuotientGenus_galois (k := k) (F := Rebase k F x) (H := H') h
  refine ⟨(inferInstance : Algebra k[X] (Rebase k F x)), (inferInstance : Algebra (RatFunc k) (Rebase k F x)),
    inferInstanceAs (IsScalarTower k[X] (RatFunc k) (Rebase k F x)),
    inferInstanceAs (IsScalarTower k k[X] (Rebase k F x)), inferInstanceAs (IsScalarTower k (RatFunc k) (Rebase k F x)),
    inferInstanceAs (FiniteDimensional (RatFunc k) (Rebase k F x)), inferInstanceAs (Algebra.IsSeparable (RatFunc k) (Rebase k F x)), ?_,
    hpts H hH⟩
  rw [hgen]
  exact hgal H hH

end galois

section group

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-- **The quotient by a finite group.** -/
theorem exists_quotient [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
    [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
    [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
    [Algebra.IsSeparable (RatFunc k) E] (H : Subgroup (E ≃ₐ[k] E)) [Finite H] :
    ∃ g', IsQuotientGenus k H (genus k E) g' := by
  obtain ⟨_, _, _, _, _, _, _, h, -⟩ := exists_quotient_field (k := k) (F := (FixedPoints.intermediateField H : IntermediateField k E)) H
    fun f => ⟨fun ⟨x, hx⟩ σ hσ => hx ▸ x.2 ⟨σ, hσ⟩, fun h => ⟨⟨f, fun σ => h σ.1 σ.2⟩, rfl⟩⟩
  exact ⟨_, h⟩

end group

end RiemannRoch
