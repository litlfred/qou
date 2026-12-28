import QOU.MathlibExt.Plucker.Main
import QOU.MathlibExt.RiemannHurwitz.TransitiveQuartics
import QOU.MathlibExt.RiemannHurwitz.Lewittes
import QOU.MathlibExt.RiemannHurwitz.QuotientByGroup
import QOU.MathlibExt.RiemannHurwitz.Signature

/-!
# Weierstrass points and weights

`F / k(x)` is a function field of genus `g` over an algebraically closed field of characteristic
zero.

* `isWeierstrass_iff_weight_ne`: a place is a Weierstrass point exactly when its weight is not zero.
* `exists_weierstrass_finset`: the weights add up to `g³ - g`.
* `simple_iff_ncard`: all Weierstrass points have weight 1 exactly when there are `g³ - g` of them.
* `two_mul_weight_le`: a weight is at most `g (g - 1) / 2`.
* `le_ncard_weierstrassSet`: for `g ≥ 2` there are at least `2 g + 2` Weierstrass points.
* `card_autEquiv_le`: for `g ≥ 2` the automorphism group is finite, with at most `84 (g - 1)` elements.

## Why

There are `g` gaps, and they are positive, so their sum is at least `1 + … + g`, with equality only
for the gaps `1, …, g`. The weights add up to `g³ - g` by the Plücker formula, and each weight at a
Weierstrass point is at least 1.

The orders of poles form a semigroup. So if `n` is a gap and `0 < a < n`, then `a` or `n - a` is a gap, and the `i`th gap is at most
`2 i - 1`. Hence the gaps add up to at most `g²`, and a weight is at most `g² - g (g + 1) / 2`. An automorphism that fixes more than
`g + 1` Weierstrass points fixes a function that is not constant, so a group that is not finite would not fit.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain Finset

namespace RiemannRoch

/-- `g` different positive numbers with the sum `1 + … + g` are `1, …, g`. -/
theorem eq_Icc_of_sum : ∀ (T : Finset ℕ), 0 ∉ T →
    2 * ∑ n ∈ T, n ≤ T.card * (T.card + 1) → T = Finset.Icc 1 T.card := by
  intro T
  induction T using Finset.induction_on_max with
  | empty => simp
  | insert a s hlt ih =>
    intro h0 hs
    have ha : a ∉ s := fun h => lt_irrefl a (hlt a h)
    have h0s : 0 ∉ s := fun h => h0 (mem_insert_of_mem h)
    have ha0 : a ≠ 0 := fun h => h0 (h ▸ mem_insert_self a s)
    have hcard : s.card + 1 ≤ a := by
      have : s ⊆ (Finset.Icc 1 (a - 1)) := fun x hx => by
        have := hlt x hx
        have h1 : x ≠ 0 := fun h => h0s (h ▸ hx)
        rw [Finset.mem_Icc]; omega
      have := Finset.card_le_card this
      rw [Nat.card_Icc] at this
      omega
    rw [Finset.card_insert_of_notMem ha] at hs ⊢
    rw [Finset.sum_insert ha] at hs
    have h1 := card_mul_succ_le_two_mul_sum s h0s
    have h2 : a = s.card + 1 := by nlinarith
    have h3 := ih h0s (by nlinarith)
    ext x
    have hx : x ∈ s ↔ 1 ≤ x ∧ x ≤ s.card := by
      conv_lhs => rw [h3]
      exact Finset.mem_Icc
    rw [Finset.mem_insert, hx, Finset.mem_Icc]
    omega

/-- If `n ∈ T` and `0 < a < n` imply `a ∈ T` or `n - a ∈ T`, the `i`th element of `T` is at most `2 i - 1`, so the sum is at most the
square of the number of elements. -/
theorem sum_gaps_le : ∀ (T : Finset ℕ), 0 ∉ T → (∀ n ∈ T, ∀ a, 1 ≤ a → a < n → a ∈ T ∨ n - a ∈ T) → ∑ n ∈ T, n ≤ T.card ^ 2 := by
  intro T
  induction T using Finset.induction_on_max with
  | empty => simp
  | insert a s hlt ih =>
    intro h0 hT
    have ha : a ∉ s := fun h => lt_irrefl a (hlt a h)
    have hsub : Finset.Icc 1 (a - 1) ⊆ s ∪ s.image (a - ·) := fun x hx => by
      rw [Finset.mem_Icc] at hx
      rw [Finset.mem_union, Finset.mem_image]
      rcases hT a (mem_insert_self a s) x hx.1 (by omega) with h | h
      · exact .inl ((mem_insert.1 h).resolve_left (by omega))
      · exact .inr ⟨a - x, (mem_insert.1 h).resolve_left (by omega), by omega⟩
    have h1 := (Finset.card_le_card hsub).trans (Finset.card_union_le _ _)
    have h2 : (s.image (a - ·)).card ≤ s.card := Finset.card_image_le
    rw [Nat.card_Icc] at h1
    have h3 := ih (fun h => h0 (mem_insert_of_mem h)) fun n hn b hb hbn => by
      have h4 := hlt n hn
      exact (hT n (mem_insert_of_mem hn) b hb hbn).imp (fun h => (mem_insert.1 h).resolve_left (by omega))
        fun h => (mem_insert.1 h).resolve_left (by omega)
    have h4 : a ≤ 2 * s.card + 1 := by omega
    rw [Finset.sum_insert ha, Finset.card_insert_of_notMem ha]
    nlinarith

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F] [IsAlgClosed k]

/-- **The Weierstrass points are the points whose weight is not zero.** -/
theorem isWeierstrass_iff_weight_ne (hg : 1 ≤ genus k F) (p : Place (chart₁ k F) (chart₂ k F)) :
    IsWeierstrass k F p ↔ weierstrassWeight k F p ≠ 0 := by
  have hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F) := mem_range_of_isAlgClosed
  have hp := placeDeg_eq_one (k := k) p
  obtain ⟨l, hl⟩ : ∃ l : ℕ → ℕ, ∀ n, l n = Module.finrank k (L k F (pointDiv k F p (n : ℤ))) :=
    ⟨_, fun _ => rfl⟩
  have h0 : l 0 = 1 := by rw [hl]; exact finrank_L_pointDiv_zero hk
  have h1 : ∀ n : ℕ, l n ≤ l (n + 1) := fun n => by
    rw [hl, hl]; push_cast; exact finrank_L_pointDiv_le_succ _
  have h2 : ∀ n : ℕ, l (n + 1) ≤ l n + 1 := fun n => by
    rw [hl, hl]; push_cast; exact finrank_L_pointDiv_succ_le hk hp _
  set g := genus k F with hgdef
  set G := (Finset.Icc 1 (2 * g - 1)).filter fun n => l n = l (n - 1) with hG
  have hGc : G.card = g := by
    have := card_gaps (k := k) (F := F) hk hp
    simp only [← hl] at this
    exact this
  have hG0 : 0 ∉ G := fun h => by
    have := (Finset.mem_Icc.1 (Finset.mem_filter.1 h).1).1; omega
  have hw : weierstrassWeight k F p = (∑ n ∈ G, n) - g * (g + 1) / 2 := by
    rw [weierstrassWeight, hG, Finset.sum_filter]
    simp only [← hl, ← hgdef]
  -- the dimension at `g` counts the steps
  have hcount := card_steps l h1 h2 g
  rw [h0] at hcount
  have hW : IsWeierstrass k F p ↔ 2 ≤ l g := by rw [hl]; exact Iff.rfl
  have hlow := card_mul_succ_le_two_mul_sum G hG0
  rw [hGc] at hlow
  have hdvd : 2 * (g * (g + 1) / 2) = g * (g + 1) := Nat.mul_div_cancel'
      (Nat.even_mul_succ_self g).two_dvd
  rw [hW, hw]
  constructor
  · intro h h3
    have h4 := eq_Icc_of_sum G hG0 (by rw [hGc]; omega)
    rw [hGc] at h4
    have h5 : ((Finset.Icc 1 g).filter fun n => ¬l n = l (n - 1)) = ∅ := by
      refine Finset.filter_eq_empty_iff.2 fun n hn => not_not.2 ?_
      rw [← h4] at hn
      exact (Finset.mem_filter.1 hn).2
    rw [h5, Finset.card_empty] at hcount
    omega
  · intro h
    by_contra h3
    push_neg at h3
    apply h
    have h5 : ((Finset.Icc 1 g).filter fun n => ¬l n = l (n - 1)) = ∅ := Finset.card_eq_zero.1
        (by omega)
    have h6 : Finset.Icc 1 g ⊆ G := fun n hn => by
      have h7 := not_not.1 (Finset.filter_eq_empty_iff.1 h5 hn)
      rw [Finset.mem_Icc] at hn
      exact Finset.mem_filter.2 ⟨Finset.mem_Icc.2 (by omega), h7⟩
    have h7 : Finset.Icc 1 g = G := Finset.eq_of_subset_of_card_le h6 (by
      rw [hGc, Nat.card_Icc]; omega)
    rw [← h7]
    have h8 : ∑ n ∈ Finset.Icc 1 g, n = g * (g + 1) / 2 := by
      have := Finset.sum_range_id_mul_two (g + 1)
      have h9 : ∑ n ∈ Finset.range (g + 1), n = ∑ n ∈ Finset.Icc 1 g, n := by
        rw [Finset.range_eq_Ico, Finset.sum_eq_sum_Ico_succ_bot (by omega), zero_add, zero_add]
        rfl
      rw [h9, Nat.add_sub_cancel, mul_comm (g + 1) g] at this
      omega
    omega

omit [IsAlgClosed k] in
/-- The orders of the poles at `p` form a semigroup. -/
theorem IsPoleOrder.add {p : Place (chart₁ k F) (chart₂ k F)} {m n : ℕ} (hm : IsPoleOrder p m) (hn : IsPoleOrder p n) :
    IsPoleOrder p (m + n) := by
  obtain ⟨f, hf, h1, h2⟩ := hm
  obtain ⟨g, hg, h3, h4⟩ := hn
  have h5 : ∀ q : Place (chart₁ k F) (chart₂ k F), pord q (f * g) = pord q f + pord q g := fun q =>
    (pord_mem_curvePoints q).1.mul f g hf hg
  exact ⟨f * g, mul_ne_zero hf hg, by rw [h5, h1, h3]; push_cast; ring, fun q hq => by rw [h5]; exact add_nonneg (h2 q hq) (h4 q hq)⟩

/-- **The Weierstrass weight of a point is at most `g (g - 1) / 2`.** -/
theorem two_mul_weight_le (p : Place (chart₁ k F) (chart₂ k F)) : 2 * weierstrassWeight k F p ≤ genus k F * (genus k F - 1) := by
  have hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F) := mem_range_of_isAlgClosed
  have hp := placeDeg_eq_one (k := k) p
  set g := genus k F with hg
  set G := (Finset.Icc 1 (2 * g - 1)).filter fun n : ℕ => Module.finrank k (L k F (pointDiv k F p n)) =
        Module.finrank k (L k F (pointDiv k F p ((n - 1 : ℕ) : ℤ))) with hG
  have hGc : G.card = g := card_gaps (k := k) (F := F) hk hp
  have hmem : ∀ n, n ∈ G ↔ (1 ≤ n ∧ n ≤ 2 * g - 1) ∧ ¬ IsPoleOrder p n := fun n => by
    rw [hG, Finset.mem_filter, Finset.mem_Icc]
    exact and_congr_right fun h => gap_iff p h.1
  have h1 := sum_gaps_le G (fun h => by have := ((hmem 0).1 h).1.1; omega) fun n hn a ha han => by
    obtain ⟨h2, h3⟩ := (hmem n).1 hn
    by_contra h
    rw [not_or, hmem, hmem] at h
    have h4 : IsPoleOrder p a := by_contra fun h5 => h.1 ⟨by omega, h5⟩
    have h5 : IsPoleOrder p (n - a) := by_contra fun h5 => h.2 ⟨by omega, h5⟩
    exact h3 (by simpa only [Nat.add_sub_cancel' han.le] using h4.add h5)
  have hw : weierstrassWeight k F p = (∑ n ∈ G, n) - g * (g + 1) / 2 := by
    rw [weierstrassWeight, hG, Finset.sum_filter]
  have hdvd : 2 * (g * (g + 1) / 2) = g * (g + 1) := Nat.mul_div_cancel' (Nat.even_mul_succ_self g).two_dvd
  rw [hGc] at h1
  rw [hw, Nat.mul_sub, hdvd, Nat.mul_sub]
  have : g * (g + 1) = g * g + g := by ring
  rw [mul_one, this]
  have : g ^ 2 = g * g := by ring
  omega

variable [CharZero k]

/-- **The weights of the Weierstrass points add up to `g³ - g`.** -/
theorem exists_weierstrass_finset (hg : 1 ≤ genus k F) : ∃ S : Finset (Place (chart₁ k F) (chart₂ k F)),
    weierstrassSet k F (genus k F) = pord '' (S : Set (Place (chart₁ k F) (chart₂ k F))) ∧
      ∑ p ∈ S, weierstrassWeight k F p = genus k F ^ 3 - genus k F := by
  obtain ⟨Δ, hΔ, hd⟩ := weierstrassWeight_sum (k := k) (F := F)
  set f := (divEquiv k F).symm Δ with hf
  have hQf : Δ = divEquiv k F f := by rw [hf, AddEquiv.apply_symm_apply]
  have hfp : ∀ p, f p = weierstrassWeight k F p := fun p => by rw [← hΔ, hQf, dcoeff_divEquiv]
  have hiff : ∀ p, p ∈ f.support ↔ IsWeierstrassPoint k (genus k F) (pord p) := fun p => by
    rw [Finsupp.mem_support_iff, hfp, Nat.cast_ne_zero, ← isWeierstrass_iff_weight_ne hg, isWeierstrass_iff mem_range_of_isAlgClosed
      (fun P Q h => place_unique fun x _ => congrFun h x)]
  refine ⟨f.support, Set.ext fun ν => ⟨fun ⟨h1, h2⟩ => ?_, ?_⟩, ?_⟩
  · obtain ⟨p, rfl⟩ := mem_curvePoints_iff.1 h1
    exact ⟨p, (hiff p).2 h2, rfl⟩
  · rintro ⟨p, hp, rfl⟩
    exact ⟨pord_mem_curvePoints p, (hiff p).1 hp⟩
  · have hsum : ∑ p ∈ f.support, (weierstrassWeight k F p : ℤ) = ((genus k F : ℤ) - 1) * genus k F * (genus k F + 1) := by
      rw [← hd, hQf, deg_divEquiv, Finsupp.sum]
      exact Finset.sum_congr rfl fun p _ => by rw [placeDeg_eq_one, Nat.cast_one, mul_one, hfp]
    have hN : ((genus k F ^ 3 - genus k F : ℕ) : ℤ) = ((genus k F : ℤ) - 1) * genus k F * (genus k F + 1) := by
      rw [Nat.cast_sub (Nat.le_self_pow (by norm_num) _)]
      push_cast; ring
    exact_mod_cast hsum.trans hN.symm

/-- **All Weierstrass points are simple exactly when there are `g³ - g` of them.** -/
theorem simple_iff_ncard (hg : 1 ≤ genus k F) :
    (∀ p : Place (chart₁ k F) (chart₂ k F), weierstrassWeight k F p ≠ 0 →
      weierstrassWeight k F p = 1) ↔
    (weierstrassSet k F (genus k F)).ncard = genus k F ^ 3 - genus k F := by
  have hinj : Function.Injective (pord : Place (chart₁ k F) (chart₂ k F) → F → ℤ) := fun P Q h =>
    place_unique fun x _ => congrFun h x
  obtain ⟨S, hS, hsum⟩ := exists_weierstrass_finset (k := k) (F := F) hg
  have hmem : ∀ p, p ∈ S ↔ weierstrassWeight k F p ≠ 0 := fun p => by
    rw [← isWeierstrass_iff_weight_ne hg, isWeierstrass_iff mem_range_of_isAlgClosed
      (fun P Q h => place_unique fun x _ => congrFun h x), ← Finset.mem_coe, ← hinj.mem_set_image, ← hS]
    exact and_iff_right (pord_mem_curvePoints p)
  rw [hS, Set.ncard_image_of_injective _ hinj, Set.ncard_coe_finset, ← hsum, Finset.card_eq_sum_ones,
    Finset.sum_eq_sum_iff_of_le fun p hp => Nat.one_le_iff_ne_zero.2 ((hmem p).1 hp)]
  exact ⟨fun h p hp => (h p ((hmem p).1 hp)).symm, fun h p hp => (h p ((hmem p).2 hp)).symm⟩

/-- **A curve of genus `g ≥ 2` has at least `2 g + 2` Weierstrass points.** -/
theorem le_ncard_weierstrassSet (hg : 2 ≤ genus k F) : 2 * genus k F + 2 ≤ (weierstrassSet k F (genus k F)).ncard := by
  obtain ⟨S, h1, h2⟩ := exists_weierstrass_finset (k := k) (F := F) (by omega)
  rw [h1, Set.ncard_image_of_injective _ fun P Q h => place_unique fun x _ => congrFun h x, Set.ncard_coe_finset]
  have h3 := Finset.sum_le_card_nsmul S (fun p => 2 * weierstrassWeight k F p) _ fun p _ => two_mul_weight_le p
  rw [← Finset.mul_sum, h2, smul_eq_mul] at h3
  obtain ⟨m, hm⟩ : ∃ m, genus k F = m + 2 := ⟨_, (Nat.sub_add_cancel hg).symm⟩
  rw [hm] at h3 ⊢
  have h4 : (m + 2) ^ 3 - (m + 2) = (m + 2) * (m + 1) * (m + 3) := Nat.sub_eq_of_eq_add (by ring)
  rw [h4, show m + 2 - 1 = m + 1 by omega] at h3
  refine le_of_mul_le_mul_left (a := (m + 2) * (m + 1)) ?_ (by positivity)
  calc _ = 2 * ((m + 2) * (m + 1) * (m + 3)) := by ring
    _ ≤ _ := h3
    _ = _ := by ring

/-- **The automorphism group of a curve of genus `g ≥ 2` is finite, of order at most `84 (g - 1)`.** -/
theorem card_autEquiv_le (hg : 2 ≤ genus k F) : Finite (F ≃ₐ[k] F) ∧ Nat.card (F ≃ₐ[k] F) ≤ 84 * (genus k F - 1) := by
  haveI : Finite (F ≃ₐ[k] F) := finite_autEquiv (by have := le_ncard_weierstrassSet (k := k) (F := F) hg; omega)
  refine ⟨this, ?_⟩
  obtain ⟨g', hq⟩ := exists_quotient (k := k) (E := F) (⊤ : Subgroup (F ≃ₐ[k] F))
  obtain ⟨l, hl1, -, hl3⟩ := hq.signature
  rw [Subgroup.card_top] at hl3
  exact le_84_of_signature hg l hl1 hl3

end RiemannRoch
