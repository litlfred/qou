import QOU.MathlibExt.Plucker.Main
import QOU.MathlibExt.RiemannHurwitz.TransitiveQuartics

/-!
# Weierstrass points and weights

`F / k(x)` is a function field of genus `g` over an algebraically closed field of characteristic
zero.

* `isWeierstrass_iff_weight_ne`: a place is a Weierstrass point exactly when its weight is not zero.
* `simple_iff_ncard`: all Weierstrass points have weight 1 exactly when there are `g³ - g` of them.

## Why

There are `g` gaps, and they are positive, so their sum is at least `1 + … + g`, with equality only
for the gaps `1, …, g`. The weights add up to `g³ - g` by the Plücker formula, and each weight at a
Weierstrass point is at least 1.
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

variable [CharZero k]

/-- **All Weierstrass points are simple exactly when there are `g³ - g` of them.** -/
theorem simple_iff_ncard (hg : 1 ≤ genus k F) :
    (∀ p : Place (chart₁ k F) (chart₂ k F), weierstrassWeight k F p ≠ 0 →
      weierstrassWeight k F p = 1) ↔
    (weierstrassSet k F (genus k F)).ncard = genus k F ^ 3 - genus k F := by
  obtain ⟨Δ, hΔ, hd⟩ := weierstrassWeight_sum (k := k) (F := F)
  set f := (divEquiv k F).symm Δ with hf
  have hQf : Δ = divEquiv k F f := by rw [hf, AddEquiv.apply_symm_apply]
  have hfp : ∀ p, f p = weierstrassWeight k F p := fun p => by rw [← hΔ, hQf, dcoeff_divEquiv]
  have hsum : ∑ p ∈ f.support, (weierstrassWeight k F p : ℤ) =
      ((genus k F : ℤ) - 1) * genus k F * (genus k F + 1) := by
    rw [← hd, hQf, deg_divEquiv, Finsupp.sum]
    exact Finset.sum_congr rfl fun p _ => by
      rw [placeDeg_eq_one, Nat.cast_one, mul_one, hfp]
  have hset : weierstrassSet k F (genus k F) = pord '' (f.support : Set
      (Place (chart₁ k F) (chart₂ k F))) := by
    ext ν
    constructor
    · rintro ⟨h1, h2⟩
      obtain ⟨p, rfl⟩ := mem_curvePoints_iff.1 h1
      refine ⟨p, ?_, rfl⟩
      rw [Finset.mem_coe, Finsupp.mem_support_iff, hfp, Nat.cast_ne_zero,
        ← isWeierstrass_iff_weight_ne hg, isWeierstrass_iff mem_range_of_isAlgClosed
          (fun P Q h => place_unique fun x _ => congrFun h x)]
      exact h2
    · rintro ⟨p, hp, rfl⟩
      rw [Finset.mem_coe, Finsupp.mem_support_iff, hfp, Nat.cast_ne_zero,
        ← isWeierstrass_iff_weight_ne hg, isWeierstrass_iff mem_range_of_isAlgClosed
          (fun P Q h => place_unique fun x _ => congrFun h x)] at hp
      exact ⟨pord_mem_curvePoints p, hp⟩
  have hcard : (weierstrassSet k F (genus k F)).ncard = f.support.card := by
    rw [hset, Set.ncard_image_of_injective _ fun P Q h => place_unique fun x _ => congrFun h x,
      Set.ncard_coe_finset]
  have hN : ((genus k F ^ 3 - genus k F : ℕ) : ℤ) =
      ((genus k F : ℤ) - 1) * genus k F * (genus k F + 1) := by
    rw [Nat.cast_sub (Nat.le_self_pow (by norm_num) _)]
    push_cast; ring
  have h1 : ∀ p ∈ f.support, (0 : ℤ) ≤ weierstrassWeight k F p - 1 := fun p hp => by
    have := Finsupp.mem_support_iff.1 hp
    rw [hfp] at this
    omega
  have h2 : ∑ p ∈ f.support, ((weierstrassWeight k F p : ℤ) - 1) =
      ((genus k F ^ 3 - genus k F : ℕ) : ℤ) - f.support.card := by
    rw [Finset.sum_sub_distrib, hsum, hN]; simp
  rw [hcard]
  constructor
  · intro h
    have h3 : ∑ p ∈ f.support, ((weierstrassWeight k F p : ℤ) - 1) = 0 :=
      Finset.sum_eq_zero fun p hp => by
        have := Finsupp.mem_support_iff.1 hp
        rw [hfp] at this
        rw [h p (by omega)]; norm_num
    rw [h3] at h2
    omega
  · intro h p hp
    rw [h, sub_self] at h2
    have := (Finset.sum_eq_zero_iff_of_nonneg h1).1 h2 p
      (Finsupp.mem_support_iff.2 (by rw [hfp]; exact_mod_cast hp))
    omega

end RiemannRoch
