import QOU.MathlibExt.RiemannHurwitz.GenusFourOrder60PowerSums
import QOU.MathlibExt.BringGenus.Genus

/-!
# Genus 4 with a group of order 60 and stabilisers of orders 2 and 5: Bring's curve

`E` is the function field of a curve of genus 4 over an algebraically closed field `k` of
characteristic zero, and `G` a group of 60 automorphisms in which every stabiliser has order 1, 2
or 5, with 30 points of stabiliser of order 2.

* `hurwitz_top`: the quotient by `G` is a line, and 24 points have a stabiliser of order 5.
* `mem_iff_fixes`, `isGalois_rebase`: with a coordinate `x` of the quotient, `E / k(x)` is Galois
  with group `G`.
* `exists_isBring`: **`E` is the function field of Bring's curve.** Let `H ≤ G` be a subgroup of
  order 12 whose quotient has genus 1, and `f ≠ 0` an `H`-invariant function with `f dx` regular
  (`exists_regular`). The five conjugates `z_i = r_i f` over the cosets `r_i H` have power sums
  `Σ z_i^j ∈ k(x)` in `L(j δ)`, so they vanish for `j = 1, 2, 3` (`eq_zero_of_mem_L`): the `z_i`
  satisfy Bring's equations. Not all ratios `z_i / z_j` are constant, since `G` has no quotient
  of order 5 in which an involution outside `H` dies; and the ratios generate `E`, since the curve
  they define has genus 4 and Riemann–Hurwitz forbids a cover of degree `d ≥ 2` between curves of
  genus 4.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Theorem 3.4.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction Subgroup

namespace RiemannRoch.Order60

section coordinate

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]
  (G : Subgroup (E ≃ₐ[k] E)) (x : E) [Fact (Transcendental k x)]

/-- An automorphism fixing `x` fixes `k(x)`. -/
theorem lift_fixed {σ : E ≃ₐ[k] E} (hσ : σ x = x) (u : RatFunc k) :
    σ (Rebase.lift (k := k) x u) = Rebase.lift (k := k) x u := by
  have h : ((σ.toAlgHom : E →ₐ[k] E).comp (Rebase.lift (k := k) x : RatFunc k →ₐ[k] E)) =
      (Rebase.lift (k := k) x : RatFunc k →ₐ[k] E) := by
    apply algHom_ext_X
    change σ (Rebase.lift (k := k) x RatFunc.X) = Rebase.lift (k := k) x RatFunc.X
    rw [Rebase.lift_X]
    exact hσ
  exact DFunLike.congr_fun h u

/-- `k(x)` is the image of `RatFunc k`. -/
theorem mem_range_lift {f : E} (hf : f ∈ IntermediateField.adjoin k {x}) :
    ∃ u : RatFunc k, Rebase.lift (k := k) x u = f := by
  obtain ⟨r, s, hrs⟩ := (IntermediateField.mem_adjoin_simple_iff k f).1 hf
  refine ⟨algebraMap k[X] (RatFunc k) r / algebraMap k[X] (RatFunc k) s, ?_⟩
  rw [map_div₀, Rebase.lift_algebraMap, Rebase.lift_algebraMap, hrs]
  rfl

variable [Finite G] (hx : ∀ σ ∈ G, σ x = x)
  (hgen : ∀ f : E, (∀ σ ∈ G, σ f = f) → f ∈ IntermediateField.adjoin k {x})
include hx hgen

/-- **`G` is the group of `E / k(x)`.** -/
theorem mem_iff_fixes (σ : Rebase k E x ≃ₐ[k] Rebase k E x) :
    σ ∈ G ↔ ∀ u : RatFunc k, σ (algebraMap (RatFunc k) (Rebase k E x) u) =
      algebraMap (RatFunc k) (Rebase k E x) u := by
  constructor
  · intro hσ u
    have h1 : ∀ σ' : E ≃ₐ[k] E, σ' x = x →
        σ' (Rebase.lift (k := k) x u) = Rebase.lift (k := k) x u := fun _ h => lift_fixed x h u
    exact h1 σ (hx σ hσ)
  · intro h
    have h' : ∀ y : FixedPoints.subfield G E,
        σ (algebraMap (FixedPoints.subfield G E) E y) = algebraMap (FixedPoints.subfield G E) E y :=
      fun y => by
        obtain ⟨u, hu⟩ := mem_range_lift x (hgen y fun τ hτ => y.2 ⟨τ, hτ⟩)
        change σ (y : E) = (y : E)
        rw [← hu]
        exact h u
    obtain ⟨τ, hτ⟩ := (FixedPoints.toAlgAut_bijective G E).2
      (AlgEquiv.ofRingEquiv (f := (σ.toRingEquiv : E ≃+* E)) h')
    have : σ = τ.1 := AlgEquiv.ext fun y => (DFunLike.congr_fun hτ y).symm
    rw [this]
    exact τ.2

/-- **`E / k(x)` is Galois.** -/
theorem isGalois_rebase [FiniteDimensional (RatFunc k) (Rebase k E x)] :
    IsGalois (RatFunc k) (Rebase k E x) := by
  refine IsGalois.of_fixedField_eq_bot _ _ (eq_bot_iff.2 fun z hz => ?_)
  rw [IntermediateField.mem_fixedField_iff] at hz
  have hz' : ∀ σ ∈ G, σ z = z := fun σ hσ =>
    hz (AlgEquiv.ofRingEquiv (f := (σ.toRingEquiv : Rebase k E x ≃+* Rebase k E x))
      (lift_fixed x (hx σ hσ))) (Subgroup.mem_top _)
  obtain ⟨u, hu⟩ := mem_range_lift x (hgen z hz')
  exact IntermediateField.mem_bot.2 ⟨u, hu⟩

end coordinate

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E]
  [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
  [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]
variable {G : Subgroup (E ≃ₐ[k] E)} [Finite G]

/-- **The quotient is a line.** The quotient by `G` has genus 0, and 24 points have a stabiliser of
order 5: `6 = 60 (2 g' - 2) + 30 + 4 n₅`. -/
theorem hurwitz_top (hg : genus k E = 4) (hG : Nat.card G = 60)
    (hmem : ∀ ν : curvePoints k E, Nat.card (stabilizer G ν) = 1 ∨
      Nat.card (stabilizer G ν) = 2 ∨ Nat.card (stabilizer G ν) = 5)
    (h2 : (twoPts G (curvePoints k E)).ncard = 30) {g' : ℕ}
    (hq : IsQuotientGenus k G (genus k E) g') :
    g' = 0 ∧ {ν : curvePoints k E | Nat.card (stabilizer G ν) = 5}.ncard = 24 := by
  obtain ⟨T, hT, hRH⟩ := hq.hurwitz
  rw [hg, hG] at hRH
  have hin : ∀ ν, Nat.card (stabilizer G ν) ≠ 1 → ν ∈ T := fun ν h => by
    by_contra hν
    exact h (by rw [hT ν hν, Subgroup.card_bot])
  have e2 : (T.filter fun ν => Nat.card (stabilizer G ν) = 2).card = 30 := by
    rw [← h2, ← Set.ncard_coe_finset]
    congr 1
    ext ν
    simp only [Finset.coe_filter, Set.mem_setOf_eq, twoPts]
    exact ⟨fun h => h.2, fun h => ⟨hin ν (by omega), h⟩⟩
  have e5 : (T.filter fun ν => Nat.card (stabilizer G ν) = 5).card =
      {ν : curvePoints k E | Nat.card (stabilizer G ν) = 5}.ncard := by
    rw [← Set.ncard_coe_finset]
    congr 1
    ext ν
    simp only [Finset.coe_filter, Set.mem_setOf_eq]
    exact ⟨fun h => h.2, fun h => ⟨hin ν (by omega), h⟩⟩
  have hsum : ∑ ν ∈ T, (Nat.card (stabilizer G ν) - 1 : ℕ) =
      30 + 4 * {ν : curvePoints k E | Nat.card (stabilizer G ν) = 5}.ncard := by
    rw [← Finset.sum_filter_add_sum_filter_not T fun ν => Nat.card (stabilizer G ν) = 2,
      ← Finset.sum_filter_add_sum_filter_not (T.filter fun ν => ¬Nat.card (stabilizer G ν) = 2)
        fun ν => Nat.card (stabilizer G ν) = 5]
    have hA : ∑ ν ∈ T.filter (fun ν => Nat.card (stabilizer G ν) = 2),
        (Nat.card (stabilizer G ν) - 1 : ℕ) = 30 := by
      rw [Finset.sum_const_nat fun ν hν => by rw [(Finset.mem_filter.1 hν).2], e2]
    have hB5 : (T.filter fun ν => ¬Nat.card (stabilizer G ν) = 2).filter
        (fun ν => Nat.card (stabilizer G ν) = 5) =
        T.filter fun ν => Nat.card (stabilizer G ν) = 5 := by
      rw [Finset.filter_filter]
      refine Finset.filter_congr fun ν _ => ?_
      omega
    have hB : ∑ ν ∈ (T.filter fun ν => ¬Nat.card (stabilizer G ν) = 2).filter
        (fun ν => Nat.card (stabilizer G ν) = 5), (Nat.card (stabilizer G ν) - 1 : ℕ) =
        4 * {ν : curvePoints k E | Nat.card (stabilizer G ν) = 5}.ncard := by
      rw [Finset.sum_const_nat fun ν hν => by rw [(Finset.mem_filter.1 hν).2], hB5, e5, mul_comm]
    have hC : ∑ ν ∈ (T.filter fun ν => ¬Nat.card (stabilizer G ν) = 2).filter
        (fun ν => ¬Nat.card (stabilizer G ν) = 5), (Nat.card (stabilizer G ν) - 1 : ℕ) = 0 := by
      refine Finset.sum_eq_zero fun ν hν => ?_
      rw [Finset.mem_filter, Finset.mem_filter] at hν
      rcases hmem ν with h | h | h
      · omega
      · exact absurd h hν.1.2
      · exact absurd h hν.2
    rw [hA, hB, hC]
    ring
  rw [hsum] at hRH
  push_cast at hRH
  omega

section conjugates

variable {E' : Type*} [CommRing E'] [IsDomain E'] [Algebra k E']
  {G' : Subgroup (E' ≃ₐ[k] E')} (H : Subgroup G')

/-- An `H`-invariant element has one conjugate for each coset of `H`. -/
theorem smul_eq_of_mk_eq {f : E'} (hf : ∀ h ∈ H, ((h : G') : E' ≃ₐ[k] E') f = f) {a b : G'}
    (hab : (a : G' ⧸ H) = b) : (a : E' ≃ₐ[k] E') f = (b : E' ≃ₐ[k] E') f := by
  have h1 : a⁻¹ * b ∈ H := QuotientGroup.eq.1 hab
  have h2 : (b : E' ≃ₐ[k] E') = (a : E' ≃ₐ[k] E') * ((a⁻¹ * b : G') : E' ≃ₐ[k] E') := by
    rw [Subgroup.coe_mul, Subgroup.coe_inv, mul_inv_cancel_left]
  rw [h2, AlgEquiv.mul_apply, hf _ h1]

/-- **The conjugates are permuted.** With `z_i = r_i f`, `r_i` representatives of the cosets,
`τ z_i = z_{π i}` for a permutation `π`. -/
theorem exists_perm {f : E'} (hf : ∀ h ∈ H, ((h : G') : E' ≃ₐ[k] E') f = f) {n : ℕ}
    (e : Fin n ≃ G' ⧸ H) (τ : G') : ∃ π : Equiv.Perm (Fin n), ∀ i,
      (τ : E' ≃ₐ[k] E') ((((e i).out : G') : E' ≃ₐ[k] E') f) = (((e (π i)).out : G') : E' ≃ₐ[k] E') f := by
  refine ⟨(e.trans (MulAction.toPerm τ)).trans e.symm, fun i => ?_⟩
  rw [← AlgEquiv.mul_apply, ← Subgroup.coe_mul]
  refine smul_eq_of_mk_eq H hf ?_
  rw [QuotientGroup.out_eq', ← smul_eq_mul, ← MulAction.Quotient.smul_mk, QuotientGroup.out_eq']
  simp only [Equiv.trans_apply, MulAction.toPerm_apply, Equiv.apply_symm_apply]

end conjugates

section main

/-- The conjugates of an `H`-invariant function that scales under all of `G` are all equal to it,
or `H` is not normal: the only normal subgroups containing `H` are `H` and `G`. -/
theorem exists_trans_aux {E' : Type*} [CommRing E'] [IsDomain E'] [Algebra k E']
    {G' : Subgroup (E' ≃ₐ[k] E')}
    [Finite G'] (hG : Nat.card G' = 60) (H : Subgroup G') (hH12 : Nat.card H = 12)
    {τ : G'} (hτ2 : τ ^ 2 = 1) (hτH : τ ∉ H) {f : E'}
    (hfix : ∀ h ∈ H, ((h : G') : E' ≃ₐ[k] E') f = f)
    (hc : ∀ σ : G', ∃ c : k, (σ : E' ≃ₐ[k] E') f = algebraMap k E' c * f) :
    ∀ σ : G', (σ : E' ≃ₐ[k] E') f = f := by
  let N : Subgroup G' :=
    { carrier := {σ | (σ : E' ≃ₐ[k] E') f = f}
      mul_mem' := fun {a b} ha hb => by
        change ((a * b : G') : E' ≃ₐ[k] E') f = f
        rw [Subgroup.coe_mul, AlgEquiv.mul_apply]
        rw [show ((b : G') : E' ≃ₐ[k] E') f = f from hb]
        exact ha
      one_mem' := rfl
      inv_mem' := fun {a} ha => by
        change ((a⁻¹ : G') : E' ≃ₐ[k] E') f = f
        rw [Subgroup.coe_inv, AlgEquiv.aut_inv, AlgEquiv.symm_apply_eq]
        exact (show ((a : G') : E' ≃ₐ[k] E') f = f from ha).symm }
  have hmemN : ∀ σ : G', σ ∈ N ↔ (σ : E' ≃ₐ[k] E') f = f := fun σ => Iff.rfl
  haveI hN : N.Normal := by
    refine ⟨fun n hn g => ?_⟩
    obtain ⟨c, hcg⟩ := hc g⁻¹
    rw [hmemN] at hn ⊢
    have h1 : ((g * n * g⁻¹ : G') : E' ≃ₐ[k] E') f =
        (g : E' ≃ₐ[k] E') ((n : E' ≃ₐ[k] E') (((g⁻¹ : G') : E' ≃ₐ[k] E') f)) := by
      rw [Subgroup.coe_mul, Subgroup.coe_mul, AlgEquiv.mul_apply, AlgEquiv.mul_apply]
    rw [h1, hcg, map_mul, AlgEquiv.commutes, hn, ← hcg, ← AlgEquiv.mul_apply, ← Subgroup.coe_mul,
      mul_inv_cancel, Subgroup.coe_one, AlgEquiv.one_apply]
  have hHN : H ≤ N := fun h hh => hfix h hh
  have hdvd1 : Nat.card H ∣ Nat.card N := card_dvd_of_le hHN
  have hdvd2 : Nat.card N ∣ Nat.card G' := card_subgroup_dvd_card N
  rw [hH12] at hdvd1
  rw [hG] at hdvd2
  obtain ⟨m, hm⟩ := hdvd1
  rw [hm, show (60 : ℕ) = 12 * 5 by rfl, Nat.mul_dvd_mul_iff_left (by norm_num)] at hdvd2
  rcases (Nat.dvd_prime (by norm_num : Nat.Prime 5)).1 hdvd2 with h1 | h1
  · -- `N = H` has index `5`, so the involution `τ` lies in `H`
    exfalso
    have hNH : H = N := eq_of_le_of_card_ge hHN (by rw [hm, h1, hH12])
    have hidx : Nat.card (G' ⧸ N) = 5 := by
      have := N.card_mul_index
      rw [hm, h1, hG] at this
      change N.index = 5
      omega
    have hq5 : (τ : G' ⧸ N) ^ 5 = 1 := by rw [← hidx]; exact pow_card_eq_one'
    have hq2 : (τ : G' ⧸ N) ^ 2 = 1 := by rw [← QuotientGroup.mk_pow, hτ2, QuotientGroup.mk_one]
    have hq : (τ : G' ⧸ N) = 1 := by
      rw [show (5 : ℕ) = 2 * 2 + 1 by rfl, pow_succ, pow_mul, hq2, one_pow, one_mul] at hq5
      exact hq5
    exact hτH (hNH ▸ (QuotientGroup.eq_one_iff τ).1 hq)
  · -- `N = G`
    have hNtop : N = ⊤ := eq_top_of_card_eq N (by rw [hm, h1, hG])
    intro σ
    have : σ ∈ N := by rw [hNtop]; exact mem_top σ
    exact this

set_option maxHeartbeats 4000000 in
/-- **Bring's curve from its group.** A curve of genus 4 over an algebraically closed field of
characteristic zero with a group `G` of 60 automorphisms whose stabilisers have orders 1, 2 or 5,
30 points having a stabiliser of order 2, is Bring's curve: there are `z₀, …, z₄` in its function
field satisfying Bring's equations whose ratios generate it and are not all constant.

Cited result: s40879-023-00706-0#theorem:3.4 (the case of a group of order 60) -/
theorem exists_isBring (hg : genus k E = 4) (hG : Nat.card G = 60)
    (hmem : ∀ ν : curvePoints k E, Nat.card (stabilizer G ν) = 1 ∨
      Nat.card (stabilizer G ν) = 2 ∨ Nat.card (stabilizer G ν) = 5)
    (h2 : (twoPts G (curvePoints k E)).ncard = 30) :
    ∃ z : Fin 5 → E, IsBring k z := by
  haveI : CharZero (RatFunc k) := charZero_of_injective_algebraMap (algebraMap k _).injective
  -- the quotient by `G` is a line `k(x)`, and `E / k(x)` is Galois with group `G`
  obtain ⟨g', hq⟩ := exists_quotient (k := k) (E := E) G
  obtain ⟨hg0, h5⟩ := hurwitz_top hg hG hmem h2 hq
  obtain ⟨P₀⟩ := nonempty_place₁ k E
  obtain ⟨x, hxt, hx, -, -, hgen⟩ := hq.line hg0 (toPoint (Sum.inl P₀))
  -- a subgroup `H` of order 12 whose quotient has genus 1
  obtain ⟨H, hH12, ⟨ν, hν, hνH⟩, hg1⟩ := exists_quotient_genus_one hg hG hmem h2
  set K := H.map G.subtype with hK
  haveI : Finite K := Finite.of_equiv H (H.equivMapOfInjective _ G.subtype_injective).toEquiv
  let M : IntermediateField k E := FixedPoints.intermediateField K
  haveI : Module.Finite M E := inferInstanceAs (Module.Finite (FixedPoints.subfield K E) E)
  haveI : IsGalois M E := inferInstanceAs (IsGalois (FixedPoints.subfield K E) E)
  have hKfix : ∀ σ : E ≃ₐ[k] E, σ ∈ K ↔ ∀ y : M, σ (algebraMap M E y) = algebraMap M E y := by
    intro σ
    constructor
    · intro hσ y
      exact y.2 ⟨σ, hσ⟩
    · intro h
      obtain ⟨τ, hτ⟩ := (FixedPoints.toAlgAut_bijective K E).2
        (AlgEquiv.ofRingEquiv (f := σ.toRingEquiv) h)
      have : σ = τ.1 := AlgEquiv.ext fun y => (DFunLike.congr_fun hτ y).symm
      rw [this]
      exact τ.2
  have hxM : x ∈ M := fun g => hx g.1 (map_subtype_le H g.2)
  obtain ⟨xM, rfl⟩ : ∃ xM : M, (xM : E) = x := ⟨⟨x, hxM⟩, rfl⟩
  haveI : Fact (Transcendental k xM) :=
    ⟨(transcendental_algebraMap_iff (algebraMap M E).injective).1 hxt⟩
  haveI : Fact (Transcendental k (xM : E)) := ⟨hxt⟩
  haveI : FiniteDimensional (RatFunc k) (Rebase k E (xM : E)) := finiteDimensional_rebase (k := k) (xM : E)
  haveI : IsGalois (RatFunc k) (Rebase k E (xM : E)) := isGalois_rebase G (xM : E) hx hgen
  have hH := mem_iff_fixes G (xM : E) hx hgen
  have hgx : genus k (Rebase k E (xM : E)) = 4 := (genus_congr (Rebase.equiv (k := k) (xM : E))).symm.trans hg
  haveI : CharZero (Rebase k E (xM : E)) :=
    charZero_of_injective_algebraMap (algebraMap k (Rebase k E (xM : E))).injective
  haveI : FiniteDimensional (RatFunc k) (Rebase k M xM) :=
    FiniteDimensional.left (RatFunc k) (Rebase k M xM) (Rebase k E (xM : E))
  haveI : FiniteDimensional (Rebase k M xM) (Rebase k E (xM : E)) :=
    inferInstanceAs (Module.Finite M E)
  haveI : IsGalois (Rebase k M xM) (Rebase k E (xM : E)) := inferInstanceAs (IsGalois M E)
  have hgM : genus k (Rebase k M xM) = 1 := by
    have hgal := fun (H' : Subgroup (Rebase k E (xM : E) ≃ₐ[k] Rebase k E (xM : E))) h =>
      isQuotientGenus_galois (k := k) (F := Rebase k M xM) (H := H') h
    have hq1 := hgal K hKfix
    rw [show genus k (Rebase k E (xM : E)) = genus k E from
      (genus_congr (Rebase.equiv (k := k) (xM : E))).symm] at hq1
    exact hg1 _ hq1
  -- an `H`-invariant `f ≠ 0` with `f dx` regular
  obtain ⟨ω₀, W₀, hω₀, hW₀, -⟩ := exists_canonical_ratFunc k
  obtain ⟨f, hf0, hfL⟩ := exists_regular (F := Rebase k M xM) (E := Rebase k E (xM : E))
    (by rw [hgM]) hω₀ hW₀
  let fM : M := f
  set fE : Rebase k E (xM : E) := algebraMap (Rebase k M xM) (Rebase k E (xM : E)) f with hfE
  have hfEL : fE ∈ L k (Rebase k E (xM : E)) (cotraceDiv k (Rebase k E (xM : E)) W₀) := hfL
  have hfE0 : fE ≠ 0 := fun h =>
    hf0 ((map_eq_zero_iff _ (algebraMap (Rebase k M xM) (Rebase k E (xM : E))).injective).1 h)
  have hfix : ∀ h ∈ H, ((h : G) : E ≃ₐ[k] E) fE = fE := fun h hh => by
    have h1 := fM.2 ⟨((h : G) : E ≃ₐ[k] E), mem_map_of_mem G.subtype hh⟩
    exact h1
  -- its five conjugates
  have hidx : Nat.card (G ⧸ H) = 5 := by
    have := H.card_mul_index
    rw [hH12, hG] at this
    change H.index = 5
    omega
  haveI : Finite (G ⧸ H) := Finite.of_surjective _ (QuotientGroup.mk_surjective (s := H))
  obtain ⟨e⟩ : Nonempty (Fin 5 ≃ G ⧸ H) := Finite.card_eq.1 (by rw [Nat.card_fin, hidx])
  set z : Fin 5 → Rebase k E (xM : E) := fun i => (((e i).out : G) : E ≃ₐ[k] E) fE with hz
  have hzL : ∀ i, z i ∈ L k (Rebase k E (xM : E)) (cotraceDiv k (Rebase k E (xM : E)) W₀) := fun i =>
    smul_mem_L_cotraceDiv hH W₀ hfEL ((e i).out).2
  have hz0 : ∀ i, z i ≠ 0 := fun i h =>
    let σ : E ≃ₐ[k] E := ((e i).out : G)
    hfE0 (σ.injective (Eq.trans h (map_zero σ).symm))
  -- the power sums lie in `k(x)` and vanish
  have hsum : ∀ j : ℕ, 1 ≤ j → j ≤ 3 → ∑ i, z i ^ j = 0 := by
    intro j hj1 hj3
    have hinv : ∀ φ : Rebase k E (xM : E) ≃ₐ[RatFunc k] Rebase k E (xM : E), φ (∑ i, z i ^ j) = ∑ i, z i ^ j := by
      intro φ
      have hφ : φ.restrictScalars k ∈ G := (hH _).2 fun u => φ.commutes u
      obtain ⟨π, hπ⟩ := exists_perm H hfix e ⟨_, hφ⟩
      calc φ (∑ i, z i ^ j) = ∑ i, z (π i) ^ j := by
            rw [map_sum]
            refine Finset.sum_congr rfl fun i _ => ?_
            rw [map_pow]
            exact congrArg (· ^ j) (hπ i)
        _ = ∑ i, z i ^ j := Equiv.sum_comp π fun i => z i ^ j
    obtain ⟨s, hs⟩ := (IsGalois.mem_range_algebraMap_iff_fixed (F := RatFunc k)
      (∑ i, z i ^ j)).2 hinv
    have hL : algebraMap (RatFunc k) (Rebase k E (xM : E)) s ∈
        L k (Rebase k E (xM : E)) (j • cotraceDiv k (Rebase k E (xM : E)) W₀) := by
      rw [hs]
      exact Submodule.sum_mem _ fun i _ => pow_mem_L (hzL i) j
    rw [← hs, eq_zero_of_mem_L hH hω₀ hW₀ hgx h5.ge hj1 hj3 hL, map_zero]
  have heqs : BringEq z := (bringEq_iff_powerSum two_ne_zero three_ne_zero z).2
    ⟨by simpa using hsum 1 le_rfl (by norm_num), hsum 2 (by norm_num) (by norm_num),
      hsum 3 (by norm_num) le_rfl⟩
  -- not all ratios are constant
  have htrans : ∃ i j, Transcendental k (z i / z j) := by
    by_contra hcon
    have hk := closed_of_isAlgClosed' (k := k) (F := Rebase k E (xM : E))
    have hcoset : ∀ σ : G, (σ : E ≃ₐ[k] E) fE = z (e.symm σ) := fun σ =>
      smul_eq_of_mk_eq H hfix (by rw [QuotientGroup.out_eq', Equiv.apply_symm_apply])
    have hc : ∀ σ : G, ∃ c : k, (σ : E ≃ₐ[k] E) fE = algebraMap k (Rebase k E (xM : E)) c * fE := by
      intro σ
      have h1 : fE = z (e.symm (1 : G)) := by
        rw [← hcoset 1]
        rfl
      obtain ⟨c, hc⟩ := hk _ (not_not.1 fun h => hcon ⟨_, _, h⟩ :
        IsAlgebraic k (z (e.symm σ) / z (e.symm (1 : G))))
      refine ⟨c, ?_⟩
      rw [hcoset σ, hc, ← h1, div_mul_cancel₀ _ hfE0]
    obtain ⟨τ, hτs, hτH⟩ := SetLike.not_le_iff_exists.1 hνH
    have hτ2 : τ ^ 2 = 1 := by
      have h := pow_card_eq_one' (x := (⟨τ, hτs⟩ : stabilizer G ν))
      rw [show Nat.card (stabilizer G ν) = 2 from hν] at h
      exact congrArg Subtype.val h
    have hall := exists_trans_aux hG H hH12 hτ2 hτH hfix hc
    have h1 := hsum 1 le_rfl (by norm_num)
    have hzf : ∀ i, z i = fE := fun i => hall _
    simp only [pow_one, hzf, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul] at h1
    exact hfE0 ((mul_eq_zero.1 h1).resolve_left (by norm_num))
  -- the ratios generate `E`
  set K₀ := IntermediateField.adjoin k (Set.range fun p : Fin 5 × Fin 5 => z p.1 / z p.2)
    with hK₀
  haveI : CharZero K₀ := charZero_of_injective_algebraMap (algebraMap k K₀).injective
  let z' : Fin 5 → K₀ := fun i =>
    ⟨z i / z 0, IntermediateField.subset_adjoin _ _ ⟨(i, 0), rfl⟩⟩
  have hz'coe : ∀ i j, ((z' i / z' j : K₀) : Rebase k E (xM : E)) = z i / z j := fun i j => by
    change z i / z 0 / (z j / z 0) = z i / z j
    exact div_div_div_cancel_right₀ (hz0 0) _ _
  have hsum' : ∀ j : ℕ, 1 ≤ j → j ≤ 3 → ∑ i, z' i ^ j = 0 := fun j hj1 hj3 => by
    refine Subtype.ext ?_
    change ((∑ i, z' i ^ j : K₀) : Rebase k E (xM : E)) = 0
    rw [IntermediateField.coe_sum]
    simp only [IntermediateField.coe_pow, z', div_pow, ← Finset.sum_div, hsum j hj1 hj3,
      zero_div]
  have hB : IsBring k z' := by
    refine ⟨(bringEq_iff_powerSum two_ne_zero three_ne_zero z').2
      ⟨by simpa using hsum' 1 le_rfl (by norm_num), hsum' 2 (by norm_num) (by norm_num),
        hsum' 3 (by norm_num) le_rfl⟩, ?_, ?_⟩
    · refine IntermediateField.lift_injective K₀ ?_
      rw [IntermediateField.lift_adjoin, IntermediateField.lift_top, ← Set.range_comp]
      congr 2
      funext p
      exact hz'coe p.1 p.2
    · obtain ⟨i, j, h⟩ := htrans
      refine ⟨i, j, (transcendental_algebraMap_iff (algebraMap K₀ (Rebase k E (xM : E))).injective).1 ?_⟩
      change Transcendental k ((z' i / z' j : K₀) : Rebase k E (xM : E))
      rw [hz'coe]
      exact h
  obtain ⟨i₁, j₁, ht⟩ := hB.trans
  set t : K₀ := z' i₁ / z' j₁ with htdef
  haveI : Fact (Transcendental k t) := ⟨ht⟩
  haveI : Fact (Transcendental k (t : Rebase k E (xM : E))) :=
    ⟨(transcendental_algebraMap_iff (algebraMap K₀ (Rebase k E (xM : E))).injective).2 ht⟩
  haveI : CharZero (Rebase k K₀ t) := inferInstanceAs (CharZero K₀)
  haveI : FiniteDimensional (RatFunc k) (Rebase k (Rebase k E (xM : E)) (t : Rebase k E (xM : E))) :=
    finiteDimensional_rebase (k := k) (E := Rebase k E (xM : E)) (t : Rebase k E (xM : E))
  haveI : FiniteDimensional (RatFunc k) (Rebase k K₀ t) :=
    FiniteDimensional.left (RatFunc k) (Rebase k K₀ t) (Rebase k (Rebase k E (xM : E)) (t : Rebase k E (xM : E)))
  haveI : FiniteDimensional (Rebase k K₀ t) (Rebase k (Rebase k E (xM : E)) (t : Rebase k E (xM : E))) :=
    FiniteDimensional.right (RatFunc k) (Rebase k K₀ t) (Rebase k (Rebase k E (xM : E)) (t : Rebase k E (xM : E)))
  let zt : Fin 5 → Rebase k K₀ t := z'
  have hBt : IsBring k zt := hB
  have hgK : genus k (Rebase k K₀ t) = 4 :=
    (IsBring.genus_eq hBt two_ne_zero (by norm_num)).1
  have hRH := riemannHurwitz_functionField k (Rebase k K₀ t)
    (Rebase k (Rebase k E (xM : E)) (t : Rebase k E (xM : E)))
    (closed_of_isAlgClosed' (k := k) (F := Rebase k K₀ t))
    (closed_of_isAlgClosed' (k := k) (F := Rebase k (Rebase k E (xM : E)) (t : Rebase k E (xM : E))))
  rw [hgK, ← genus_congr (Rebase.equiv (k := k) (t : Rebase k E (xM : E))), hgx] at hRH
  have hΔ := deg_nonneg (k := k) (diffDiv_nonneg (R₁ := chart₁ k (Rebase k K₀ t))
    (R₂ := chart₂ k (Rebase k K₀ t)) (S₁ := chart₁ k (Rebase k (Rebase k E (xM : E)) (t : Rebase k E (xM : E))))
    (S₂ := chart₂ k (Rebase k (Rebase k E (xM : E)) (t : Rebase k E (xM : E)))))
  have hd : 0 < Module.finrank (Rebase k K₀ t) (Rebase k (Rebase k E (xM : E)) (t : Rebase k E (xM : E))) :=
    Module.finrank_pos
  have hd1 : Module.finrank K₀ (Rebase k E (xM : E)) = 1 := by
    change Module.finrank (Rebase k K₀ t) (Rebase k (Rebase k E (xM : E)) (t : Rebase k E (xM : E))) = 1
    push_cast at hRH
    have h3 : (Module.finrank (Rebase k K₀ t) (Rebase k (Rebase k E (xM : E))
        (t : Rebase k E (xM : E))) : ℤ) ≤ 1 := by linarith only [hRH, hΔ]
    omega
  have htop : K₀ = ⊤ := IntermediateField.finrank_eq_one_iff_eq_top.1 hd1
  exact ⟨z, heqs, htop, htrans⟩

end main

end RiemannRoch.Order60
