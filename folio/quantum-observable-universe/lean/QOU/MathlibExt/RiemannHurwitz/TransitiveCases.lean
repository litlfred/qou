import QOU.MathlibExt.RiemannHurwitz.TransitiveOrders
import MathlibExt.CommutingInvolution

/-!
# A transitive group on the Weierstrass points: the remaining cases

`E` is the function field of a curve of genus `g ≥ 3` over an algebraically closed field of
characteristic zero, with exactly `g³ - g` Weierstrass points, and `G` is a finite group of
automorphisms that permutes them transitively.

* `not_genus_six`: `g ≠ 6`. A group of order 420 has commuting elements `t`, `u` of orders 2 and 7.
  They have no common fixed point, so 7 divides `|Fix t| = 14 - 4 g'`, where `g' ≥ 1` is the genus
  of the quotient by `t`; this is 10, 6 or 2.
* `mulEquiv_perm_four`: if `|G| = 24` then `G ≅ S₄`. A central element of order 2 would commute with
  an element of order 3, so it would have no fixed point, and then `G` has too many elements.
* `transitive_cases`: **`g = 3` and `G ≅ S₄`, or `g = 3` and `|G| = 168`, or `g = 4` and `|G|` is 60
  or 120.**
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]
variable [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]
variable {G : Subgroup (E ≃ₐ[k] E)} [Finite G] {e : ℕ} {m : List ℕ}

/-- The order of an element that fixes `ν` divides the order of the stabiliser. -/
theorem orderOf_dvd_stabilizer {ν : curvePoints k E} (σ : G) (h : σ.1 • ν = ν) :
    orderOf σ ∣ Nat.card (stabilizer G ν) :=
  Subgroup.orderOf_dvd_natCard _ (show σ ∈ stabilizer G ν from h)

/-- A stabiliser is cyclic, so it has `φ(d)` elements of each order `d` that divides its order. -/
theorem card_orderOf_stabilizer {ν : curvePoints k E} {d : ℕ}
    (hd : d ∣ Nat.card (stabilizer G ν)) :
    Nat.card {a : stabilizer G ν // orderOf a = d} = d.totient := by
  haveI := isCyclic_stabilizer G ν
  haveI := Fintype.ofFinite (stabilizer G ν)
  rw [Nat.card_eq_fintype_card, Fintype.card_subtype]
  exact IsCyclic.card_orderOf_eq_totient (by rwa [← Nat.card_eq_fintype_card])

variable (h : IsTransitiveType G (genus k E) e m)
include h

/-- Commuting elements of orders 2 and `p` without a common fixed point: `p ∣ |Fix t|`. -/
theorem IsTransitiveType.dvd_fixCount {t u : G} {p : ℕ} [hp : Fact p.Prime] (ht : orderOf t = 2) (hu : orderOf u = p) (htu : t * u = u * t)
    (hm : ∀ n ∈ m, ¬ (2 ∣ n ∧ p ∣ n)) (hfin : (fixedBy (curvePoints k E) t.1).Finite) :
    p ∣ fixCount t.1 := by
  refine RiemannRoch.dvd_fixCount (u := u.1) ?_ (congrArg Subtype.val htu) hfin fun ν h1 h2 => ?_
  · rw [← hu]; exact congrArg Subtype.val (pow_orderOf_eq_one u)
  · have h3 := orderOf_dvd_stabilizer t h1
    have h4 := orderOf_dvd_stabilizer u h2
    rw [ht] at h3
    rw [hu] at h4
    rcases h.mem ν with h5 | h5
    · rw [h5] at h3; omega
    · exact hm _ h5 ⟨h3, h4⟩

theorem IsTransitiveType.ncard_weierstrass (hg : 3 ≤ genus k E)
    (hcard : (weierstrassSet k E (genus k E)).ncard = genus k E ^ 3 - genus k E) :
    2 * genus k E + 2 < (weierstrassSet k E (genus k E)).ncard := by
  rw [hcard]
  have : genus k E * 9 ≤ genus k E ^ 3 := by
    nlinarith [Nat.pow_le_pow_left hg 2, pow_succ (genus k E) 2]
  omega

theorem IsTransitiveType.not_genus_six
    (hcard : (weierstrassSet k E (genus k E)).ncard = genus k E ^ 3 - genus k E)
    (hg : genus k E = 6) (he : e = 2) (hm : m = [2, 3, 7]) : False := by
  have hG : Nat.card G = 420 := by rw [h.card, hg, he]; norm_num
  obtain ⟨t, u, ht, hu, htu⟩ := CommutingInvolution.exists_commuting_involution hG
  haveI : Fact (Nat.Prime 7) := ⟨Nat.prime_seven⟩
  obtain ⟨hfin, g', h1, h2⟩ := hurwitz_involution (t := t.1) (by rw [Subgroup.orderOf_coe, ht])
    (h.ncard_weierstrass (by omega) hcard)
  have h3 := h.dvd_fixCount ht hu htu (by subst hm; decide) hfin
  rw [hg] at h2
  omega

/-- The number of elements of order `n` that fix an ordinary point, if each has at most `c` fixed
points. -/
theorem IsTransitiveType.count_elements {n c : ℕ} (h2 : 2 ≤ n) (hne : n ≠ e)
    (hc : ∀ σ ∈ G, ∀ ν : curvePoints k E, ν.1 ∉ weierstrassSet k E (genus k E) → σ • ν = ν →
      orderOf σ = n → fixCount σ ≤ c) :
    m.count n * Nat.card G * n.totient ≤ n * ({σ : G | orderOf σ = n ∧
      ∃ ν : curvePoints k E, ν.1 ∉ weierstrassSet k E (genus k E) ∧ σ • ν = ν}.ncard * c) := by
  haveI := Fintype.ofFinite G
  set X := {ν : curvePoints k E | Nat.card (stabilizer G ν) = n} with hX
  set A := {σ : G | orderOf σ = n ∧
    ∃ ν : curvePoints k E, ν.1 ∉ weierstrassSet k E (genus k E) ∧ σ • ν = ν} with hA
  rw [← h.count n h2, mul_comm _ n, mul_assoc]
  refine Nat.mul_le_mul_left n ?_
  by_cases hXf : X.Finite
  swap
  · rw [Set.Infinite.ncard hXf, zero_mul]; exact Nat.zero_le _
  have hAf : A.Finite := Set.toFinite A
  haveI := hXf.fintype
  haveI := hAf.fintype
  have hdouble := sum_card_comm fun (ν : X) (σ : A) => σ.1 • ν.1 = ν.1
  rw [← Nat.card_coe_set_eq X, ← Nat.card_coe_set_eq A, Nat.card_eq_fintype_card,
    Nat.card_eq_fintype_card, ← smul_eq_mul, ← smul_eq_mul]
  refine (Finset.card_nsmul_le_sum _ _ _ fun ν _ => ?_).trans
    (hdouble.le.trans (Finset.sum_le_card_nsmul _ _ _ fun σ _ => ?_))
  · have hν' : Nat.card (stabilizer G ν.1) = n := ν.2
    rw [← card_orderOf_stabilizer (G := G) (ν := ν.1) (d := n) (by rw [hν'])]
    refine Nat.card_le_card_of_injective (fun a => ⟨⟨a.1.1, ?_, ν.1, ?_, a.1.2⟩, a.1.2⟩)
      fun a b hab => Subtype.ext (Subtype.ext (congrArg (fun x => x.1.1) hab))
    · rw [Subgroup.orderOf_coe]; exact a.2
    · exact h.notMem (hν' ▸ hne)
  · obtain ⟨h3, ν, h4, h5⟩ := σ.2
    have h6 : orderOf σ.1.1 = n := by rw [Subgroup.orderOf_coe, h3]
    have h7 := (hurwitz_cyclic (by omega) h6 h4 h5).1 1 (Finset.mem_Ico.2 ⟨le_rfl, by omega⟩)
    rw [pow_one] at h7
    refine le_trans ?_ (hc σ.1.1 σ.1.2 ν h4 h5 h6)
    haveI := h7.to_subtype
    rw [fixCount, ← Nat.card_coe_set_eq]
    exact Nat.card_le_card_of_injective (fun μ => (⟨μ.1.1, μ.2⟩ : fixedBy (curvePoints k E) σ.1.1))
      fun a b hab => Subtype.ext (Subtype.ext (congrArg (fun x => x.1) hab))

omit h [Finite G] in
theorem fixCount_order_two (hg : genus k E = 3) {σ : E ≃ₐ[k] E} {ν : curvePoints k E}
    (h1 : ν.1 ∉ weierstrassSet k E (genus k E)) (h2 : σ • ν = ν) (h3 : orderOf σ = 2) :
    fixCount σ = 4 := by
  have h4 := hurwitz_pow h1 h2 h3 1 2 (by norm_num) (by norm_num) rfl
  rw [hg] at h4
  simp at h4
  omega

omit h [Finite G] in
theorem fixCount_order_three (hg : genus k E = 3) {σ : E ≃ₐ[k] E} {ν : curvePoints k E}
    (h1 : ν.1 ∉ weierstrassSet k E (genus k E)) (h2 : σ • ν = ν) (h3 : orderOf σ = 3) :
    fixCount σ ≤ 2 := by
  have h4 := hurwitz_pow h1 h2 h3 1 3 (by norm_num) (by norm_num) rfl
  have e2 := fixCount_pow_eq h3 (i := 2) (j := 1) 2 2 rfl rfl
  rw [hg] at h4
  simp [Finset.sum_Ico_succ_top] at h4
  simp only [pow_one] at *
  omega

omit h [Finite G] in
theorem fixCount_order_four (hg : genus k E = 3) {σ : E ≃ₐ[k] E} {ν : curvePoints k E}
    (h1 : ν.1 ∉ weierstrassSet k E (genus k E)) (h2 : σ • ν = ν) (h3 : orderOf σ = 4) :
    fixCount σ ≤ 4 := by
  have h4 := hurwitz_pow h1 h2 h3 1 4 (by norm_num) (by norm_num) rfl
  have h5 := hurwitz_pow h1 h2 h3 2 2 (by norm_num) (by norm_num) rfl
  have e2 := fixCount_pow_eq h3 (i := 3) (j := 1) 3 3 rfl rfl
  rw [hg] at h4 h5
  simp [Finset.sum_Ico_succ_top] at h4 h5
  simp only [pow_one] at *
  omega

/-- The elements of order `n` that fix an ordinary point. -/
def fixingElements (G : Subgroup (E ≃ₐ[k] E)) (n : ℕ) : Set G :=
  {σ : G | orderOf σ = n ∧
    ∃ ν : curvePoints k E, ν.1 ∉ weierstrassSet k E (genus k E) ∧ σ • ν = ν}

/-- With a central element `z` of order 2 without fixed points, `G` has at most 6 elements of order
dividing 4, other than 1, that have fixed points. -/
theorem IsTransitiveType.not_central₂ (hg : genus k E = 3) (he : e = 1) (hm : m = [2, 2, 2, 3])
    (hG : Nat.card G = 24) (h3 : 8 ≤ {x : G | orderOf x = 3}.ncard) {z : G} (hz : orderOf z = 2)
    (hc : ∀ x, z * x = x * z) (hz0 : fixCount z.1 = 0) : False := by
  have h5 := h.count_elements (n := 2) (by norm_num) (by omega) fun σ _ ν h2 h3 h4 =>
    (fixCount_order_two hg h2 h3 h4).le
  rw [show m.count 2 = 3 by subst hm; decide, hG, Nat.totient_prime Nat.prime_two] at h5
  change _ ≤ 2 * ((fixingElements G 2).ncard * 4) at h5
  have h9 : 7 ≤ (fixingElements G 2).ncard := by omega
  refine CommutingInvolution.not_central hG h3 hz hc _ h9 fun x hx => ?_
  obtain ⟨h6, ν, h7, h8⟩ := hx
  refine ⟨by rw [show 4 = 2 * 2 from rfl, pow_mul, ← h6, pow_orderOf_eq_one, one_pow], ?_, ?_⟩
  · rintro rfl; rw [orderOf_one] at h6; omega
  · rintro rfl
    have := fixCount_order_two (σ := x.1) hg h7 h8 (by rw [Subgroup.orderOf_coe, h6])
    omega

theorem IsTransitiveType.not_central₄ (hg : genus k E = 3) (he : e = 1) (hm : m = [3, 4, 4])
    (hG : Nat.card G = 24) (h3 : 8 ≤ {x : G | orderOf x = 3}.ncard) {z : G} (hz : orderOf z = 2)
    (hc : ∀ x, z * x = x * z) (hz0 : fixCount z.1 = 0) : False := by
  have h5 := h.count_elements (n := 4) (by norm_num) (by omega) fun σ _ ν h2 h3 h4 =>
    fixCount_order_four hg h2 h3 h4
  rw [show m.count 4 = 2 by subst hm; decide, hG, show Nat.totient 4 = 2 by decide] at h5
  change _ ≤ 4 * ((fixingElements G 4).ncard * 4) at h5
  obtain ⟨w, hw, ν, h7, h8⟩ : (fixingElements G 4).Nonempty :=
    Set.nonempty_of_ncard_ne_zero (by omega)
  have hw2 : orderOf (w ^ 2) = 2 := by
    rw [orderOf_pow_of_dvd (by norm_num) (by rw [hw]; norm_num), hw]
  have hnot : w ^ 2 ∉ fixingElements G 4 := fun h => by have := h.1; omega
  have h9 : 7 ≤ (insert (w ^ 2) (fixingElements G 4)).ncard := by
    rw [Set.ncard_insert_of_notMem hnot (Set.toFinite _)]; omega
  refine CommutingInvolution.not_central hG h3 hz hc _ h9 fun x hx => ?_
  rcases hx with rfl | hx
  · refine ⟨by rw [← pow_mul, show 2 * 4 = 4 * 2 from rfl, pow_mul, ← hw, pow_orderOf_eq_one,
      one_pow], fun h0 => ?_, fun h0 => ?_⟩
    · rw [h0, orderOf_one] at hw2; omega
    · have h10 : z.1 • ν = ν := by
        rw [← h0]; exact pow_fixes (σ := w.1) h7 h8 2
      have := fixCount_order_two hg h7 h10 (by rw [Subgroup.orderOf_coe, hz])
      omega
  · have h6 := hx.1
    refine ⟨by rw [← h6, pow_orderOf_eq_one], ?_, ?_⟩
    · rintro rfl; rw [orderOf_one] at h6; omega
    · rintro rfl; omega

/-- **In genus 3 a transitive group of order 24 is `S₄`.** -/
theorem IsTransitiveType.mulEquiv_perm_four
    (hcard : (weierstrassSet k E (genus k E)).ncard = genus k E ^ 3 - genus k E)
    (hg : genus k E = 3) (he : e = 1) (hm : m = [2, 2, 2, 3] ∨ m = [3, 4, 4]) :
    Nonempty (G ≃* Equiv.Perm (Fin 4)) := by
  have hG : Nat.card G = 24 := by rw [h.card, hg, he]; norm_num
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have h3 : 8 ≤ {x : G | orderOf x = 3}.ncard := by
    have h1 := h.count_elements (n := 3) (by norm_num) (by omega) fun σ _ ν h2 h3 h4 =>
      fixCount_order_three hg h2 h3 h4
    have h2 : m.count 3 = 1 := by rcases hm with rfl | rfl <;> decide
    rw [h2, hG, Nat.totient_prime Nat.prime_three] at h1
    change _ ≤ 3 * ((fixingElements G 3).ncard * 2) at h1
    have h4 : (fixingElements G 3).ncard ≤ {x : G | orderOf x = 3}.ncard :=
      Set.ncard_le_ncard (fun x hx => hx.1) (Set.toFinite _)
    omega
  refine CommutingInvolution.nonempty_mulEquiv_perm_four hG h3 fun z hz => ?_
  by_contra hc
  push_neg at hc
  -- the central element of order 2 has no fixed point
  obtain ⟨hfin, g', h1, h2⟩ := hurwitz_involution (t := z.1) (by rw [Subgroup.orderOf_coe, hz])
    (h.ncard_weierstrass (by omega) hcard)
  obtain ⟨u, hu⟩ : {x : G | orderOf x = 3}.Nonempty :=
    Set.nonempty_of_ncard_ne_zero (by omega)
  have h4 := h.dvd_fixCount hz hu (hc u) (by rcases hm with rfl | rfl <;> decide) hfin
  rw [hg] at h2
  have hz0 : fixCount z.1 = 0 := by omega
  rcases hm with hm | hm
  · exact h.not_central₂ hg he hm hG h3 hz hc hz0
  · exact h.not_central₄ hg he hm hG h3 hz hc hz0

omit h in
/-- **Transitive groups on `g³ - g` Weierstrass points.** Let `E` be the function field of a curve
of genus `g ≥ 3` over an algebraically closed field of characteristic zero, with exactly `g³ - g`
Weierstrass points. If a finite group `G` of automorphisms permutes them transitively, then `g = 3`
and `G ≅ S₄` or `|G| = 168`, or `g = 4` and `|G|` is 60 or 120. -/
theorem transitive_cases (hg : 3 ≤ genus k E)
    (hcard : (weierstrassSet k E (genus k E)).ncard = genus k E ^ 3 - genus k E)
    (G : Subgroup (E ≃ₐ[k] E)) [Finite G]
    (htrans : ∀ ν ∈ weierstrassSet k E (genus k E), ∀ ν' ∈ weierstrassSet k E (genus k E),
      ∃ σ ∈ G, ν' = fun f => ν (σ f)) :
    (genus k E = 3 ∧ (Nonempty (G ≃* Equiv.Perm (Fin 4)) ∨ Nat.card G = 168)) ∨
      (genus k E = 4 ∧ (Nat.card G = 60 ∨ Nat.card G = 120)) := by
  obtain ⟨e, m, h⟩ := exists_type hg hcard G htrans
  have hG := h.card
  rcases h.cases₁ with ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
  · exact .inl ⟨h1, .inl (h.mulEquiv_perm_four hcard h1 h2 h3)⟩
  · exact .inl ⟨h1, .inr (by rw [hG, h1, h2]; norm_num)⟩
  · exact .inr ⟨h1, .inl (by rw [hG, h1, h2]; norm_num)⟩
  · exact .inr ⟨h1, .inr (by rw [hG, h1, h2]; norm_num)⟩
  · exact (h.not_genus_six hcard h1 h2 h3).elim

end RiemannRoch
