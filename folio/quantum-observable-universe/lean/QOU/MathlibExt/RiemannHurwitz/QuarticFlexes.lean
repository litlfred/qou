import QOU.MathlibExt.RiemannHurwitz.QuarticCanonical

/-!
# Weierstrass weights in genus 3 from the canonical orders

* `isWeierstrass_iff_weight`: in genus 3 a point is a Weierstrass point exactly when its weight is
  not zero.
* `ncard_le`: a curve of genus 3 has between 1 and 24 Weierstrass points, and fewer than 24 if one
  weight is at least 2.
* `weight_of_orders`: let `E` be the function field of a quartic `𝒞_t`, and let `f₀, f₁, f₂` be a
  basis of `span(1, x, y)`. If the orders of `f₁ / f₀` and `f₂ / f₀` at `p` are `m > 0` and `n m`,
  `n ≥ 2`, then the weight of `p` is `n - 2`.

## Why

The gaps at `p` are the orders of the canonical space, shifted by 1. A quartic `𝒞_t` has no function
of degree 2 (`finrank_L_eq_one`), so 1 and 2 are gaps, and `m = 1`. So the gaps are `1, 2, n + 1`.

-- Ref: [reyes-carocca-2022] Reyes-Carocca, §4, Theorem 2.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain

namespace RiemannRoch.KleinFourQuartic

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E]
  [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
  [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- In genus 3 the Weierstrass points are the points of weight not zero. -/
theorem isWeierstrass_iff_weight (hg : genus k E = 3) (p : Place (chart₁ k E) (chart₂ k E)) :
    IsWeierstrass k E p ↔ weierstrassWeight k E p ≠ 0 := by
  have hk : ∀ f : E, IsAlgebraic k f → f ∈ Set.range (algebraMap k E) := mem_range_of_isAlgClosed
  have hp := placeDeg_eq_one (k := k) p
  obtain ⟨l, hl⟩ : ∃ l : ℕ → ℕ, ∀ n, l n = Module.finrank k (L k E (pointDiv k E p (n : ℤ))) :=
    ⟨_, fun _ => rfl⟩
  have h0 : l 0 = 1 := by rw [hl]; exact finrank_L_pointDiv_zero hk
  have h1 : ∀ n : ℕ, l n ≤ l (n + 1) := fun n => by
    rw [hl, hl]; push_cast; exact finrank_L_pointDiv_le_succ _
  have h2 : ∀ n : ℕ, l (n + 1) ≤ l n + 1 := fun n => by
    rw [hl, hl]; push_cast; exact finrank_L_pointDiv_succ_le hk hp _
  have h5 : l 5 = 3 := by
    have := finrank_L_pointDiv_large hk hp 5 (by rw [hg]; norm_num)
    rw [hg] at this
    rw [hl]; push_cast at this ⊢; omega
  have hW : IsWeierstrass k E p ↔ 2 ≤ l 3 := by rw [IsWeierstrass, hg, hl]
  have hw : weierstrassWeight k E p =
      (∑ n ∈ Finset.Icc 1 5, if l n = l (n - 1) then n else 0) - 6 := by
    simp only [weierstrassWeight, hg, hl]
  rw [show Finset.Icc 1 5 = Finset.Ico 1 6 by decide, Finset.sum_Ico_eq_sum_range] at hw
  simp only [Finset.sum_range_succ, Finset.sum_range_zero] at hw
  have hi : ∀ a b c : ℕ, ((if a = b then c else 0) = c ∧ a = b) ∨
      ((if a = b then c else 0) = 0 ∧ a ≠ b) := fun a b c => by
    by_cases h : a = b
    · exact .inl ⟨if_pos h, h⟩
    · exact .inr ⟨if_neg h, h⟩
  have c0 := hi (l 1) (l 0) 1; have c1 := hi (l 2) (l 1) 2; have c2 := hi (l 3) (l 2) 3
  have c3 := hi (l 4) (l 3) 4; have c4 := hi (l 5) (l 4) 5
  have a0 := h1 0; have a1 := h1 1; have a2 := h1 2; have a3 := h1 3; have a4 := h1 4
  have b0 := h2 0; have b1 := h2 1; have b2 := h2 2; have b3 := h2 3; have b4 := h2 4
  have hw' : weierstrassWeight k E p = (if l 1 = l 0 then 1 else 0) + (if l 2 = l 1 then 2 else 0) +
      (if l 3 = l 2 then 3 else 0) + (if l 4 = l 3 then 4 else 0) +
      (if l 5 = l 4 then 5 else 0) - 6 := by rw [hw, zero_add]
  simp only [Nat.reduceAdd] at a0 a1 a2 a3 a4 b0 b1 b2 b3 b4
  rw [hW, hw']
  clear hw hw' hW hl h1 h2 hi
  omega

/-- The number of Weierstrass points in genus 3. -/
theorem ncard_le (hg : genus k E = 3) :
    0 < (weierstrassSet k E (genus k E)).ncard ∧ (weierstrassSet k E (genus k E)).ncard ≤ 24 ∧
      ∀ p : Place (chart₁ k E) (chart₂ k E), 2 ≤ weierstrassWeight k E p →
        (weierstrassSet k E (genus k E)).ncard < 24 := by
  classical
  obtain ⟨Δ, hΔ, hd⟩ := weierstrassWeight_sum (k := k) (F := E)
  rw [hg] at hd
  norm_num at hd
  obtain ⟨T, hT, hTs⟩ : ∃ T : Finset (Place (chart₁ k E) (chart₂ k E)),
      (∀ p, p ∈ T ↔ weierstrassWeight k E p ≠ 0) ∧ ∑ p ∈ T, weierstrassWeight k E p = 24 := by
    set f := (divEquiv k E).symm Δ
    have hf : ∀ p, f p = weierstrassWeight k E p := fun p => by
      rw [← hΔ, ← dcoeff_divEquiv, AddEquiv.apply_symm_apply]
    have hs : ∀ p, p ∈ f.support ↔ weierstrassWeight k E p ≠ 0 := fun p => by
      rw [Finsupp.mem_support_iff, hf]; exact Int.natCast_ne_zero
    refine ⟨f.support, hs, ?_⟩
    have h1 : (∑ p ∈ f.support, (weierstrassWeight k E p : ℤ)) = 24 := by
      rw [← hd, ← AddEquiv.apply_symm_apply (divEquiv k E) Δ, deg_divEquiv, Finsupp.sum]
      exact Finset.sum_congr rfl fun p _ => by rw [placeDeg_eq_one, Nat.cast_one, mul_one, hf]
    exact_mod_cast h1
  have hset : weierstrassSet k E (genus k E) =
      (fun p => (toPoint p).1) '' (T : Set (Place (chart₁ k E) (chart₂ k E))) := by
    ext ν
    constructor
    · rintro ⟨h1, h2⟩
      obtain ⟨P, rfl⟩ := mem_curvePoints_iff.1 h1
      exact ⟨P, (hT P).2 ((isWeierstrass_iff_weight hg P).1
        ((isWeierstrass_iff_mem P).2 ⟨h1, h2⟩)), rfl⟩
    · rintro ⟨P, hP, rfl⟩
      exact (isWeierstrass_iff_mem P).1 ((isWeierstrass_iff_weight hg P).2 ((hT P).1 hP))
  have hinj : Function.Injective fun p : Place (chart₁ k E) (chart₂ k E) => (toPoint p).1 :=
    Subtype.val_injective.comp (toPoint_bijective (k := k) (E := E)).1
  rw [hset, Set.ncard_image_of_injective _ hinj, Set.ncard_coe_finset]
  have h1 : ∀ p ∈ T, 1 ≤ weierstrassWeight k E p := fun p hp => by
    have := (hT p).1 hp; omega
  have h2 : T.card ≤ 24 := by
    rw [← hTs, Finset.card_eq_sum_ones]; exact Finset.sum_le_sum h1
  refine ⟨Finset.card_pos.2 ?_, h2, fun p hp => ?_⟩
  · by_contra h0
    rw [Finset.not_nonempty_iff_eq_empty.1 h0, Finset.sum_empty] at hTs
    omega
  · rw [← hTs, Finset.card_eq_sum_ones]
    exact Finset.sum_lt_sum h1 ⟨p, (hT p).2 (by omega), by omega⟩

/-- `weight_eq_sum` with an index type `Fin g`. -/
theorem weight_eq_sum' {W : Divisor (chart₁ k E) (chart₂ k E)}
    (hRR : ∀ D : Divisor (chart₁ k E) (chart₂ k E),
      (Module.finrank k (L k E D) : ℤ) - Module.finrank k (L k E (W - D)) = deg k D + 1 - genus k E)
    (p : Place (chart₁ k E) (chart₂ k E)) {g : ℕ} (hg : genus k E = g)
    (hW : deg k W = 2 * g - 2)
    (f : Fin g → E) (hfW : ∀ j, f j ∈ L k E W) (hf0 : ∀ j, f j ≠ 0)
    (hd : ∀ i j, i ≠ j → pord p (f i) ≠ pord p (f j))
    (hcov : ∀ v ∈ L k E W, v ≠ 0 → ∃ j, pord p v = pord p (f j)) :
    (weierstrassWeight k E p : ℤ) = ∑ j, pord p (f j) - g.choose 2 + g * dcoeff W p := by
  subst hg
  exact weight_eq_sum mem_range_of_isAlgClosed hRR (placeDeg_eq_one p) hW f hfW hf0 hd hcov

/-- The order of a combination of three functions of different orders. -/
theorem ord_combination {ν : E → ℤ} (h : IsNormVal ν)
    (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k E c) = 0) {f₀ f₁ f₂ : E} (h0 : f₀ ≠ 0) (h1 : f₁ ≠ 0)
    (h2 : f₂ ≠ 0) (h01 : ν f₀ < ν f₁) (h12 : ν f₁ < ν f₂) (c₀ c₁ c₂ : k)
    (hv : algebraMap k E c₀ * f₀ + (algebraMap k E c₁ * f₁ + algebraMap k E c₂ * f₂) ≠ 0) :
    ν (algebraMap k E c₀ * f₀ + (algebraMap k E c₁ * f₁ + algebraMap k E c₂ * f₂)) = ν f₀ ∨
    ν (algebraMap k E c₀ * f₀ + (algebraMap k E c₁ * f₁ + algebraMap k E c₂ * f₂)) = ν f₁ ∨
    ν (algebraMap k E c₀ * f₀ + (algebraMap k E c₁ * f₁ + algebraMap k E c₂ * f₂)) = ν f₂ := by
  have hm : ∀ {c : k} {f : E}, c ≠ 0 → f ≠ 0 →
      algebraMap k E c * f ≠ 0 ∧ ν (algebraMap k E c * f) = ν f := fun {c f} hc hf => by
    have hc' : algebraMap k E c ≠ 0 := (_root_.map_ne_zero _).2 hc
    exact ⟨mul_ne_zero hc' hf, by rw [h.mul _ _ hc' hf, hk c hc, zero_add]⟩
  -- the last two terms
  have key : algebraMap k E c₁ * f₁ + algebraMap k E c₂ * f₂ = 0 ∨
      ν (algebraMap k E c₁ * f₁ + algebraMap k E c₂ * f₂) = ν f₁ ∨
      ν (algebraMap k E c₁ * f₁ + algebraMap k E c₂ * f₂) = ν f₂ := by
    by_cases hc₁ : c₁ = 0
    · by_cases hc₂ : c₂ = 0
      · left; simp [hc₁, hc₂]
      · right; right; rw [hc₁, map_zero, zero_mul, zero_add]; exact (hm hc₂ h2).2
    · by_cases hc₂ : c₂ = 0
      · right; left; rw [hc₂, map_zero, zero_mul, add_zero]; exact (hm hc₁ h1).2
      · right; left
        rw [(h.add_eq (hm hc₁ h1).1 (hm hc₂ h2).1
          (by rw [(hm hc₁ h1).2, (hm hc₂ h2).2]; exact h12)).2]
        exact (hm hc₁ h1).2
  by_cases hc₀ : c₀ = 0
  · rw [hc₀, map_zero, zero_mul, zero_add] at hv ⊢
    exact .inr (key.resolve_left hv)
  · left
    by_cases h3 : algebraMap k E c₁ * f₁ + algebraMap k E c₂ * f₂ = 0
    · rw [h3, add_zero]; exact (hm hc₀ h0).2
    · rw [(h.add_eq (hm hc₀ h0).1 h3 (by
        rw [(hm hc₀ h0).2]; rcases key.resolve_left h3 with h4 | h4 <;> omega)).2]
      exact (hm hc₀ h0).2

/-- **The weight from the canonical orders.** -/
theorem weight_of_orders (hg : genus k E = 3) {t : k} {y : E}
    (h : IsQuartic k t (algebraMap k[X] E X) y) (p : Place (chart₁ k E) (chart₂ k E))
    {f₀ f₁ f₂ : E} (h0 : f₀ ≠ 0) (h1 : f₁ ≠ 0) (h2 : f₂ ≠ 0)
    (hspan : Submodule.span k (Set.range ![f₀, f₁, f₂]) =
      Submodule.span k (Set.range ![1, algebraMap k[X] E X, y]))
    {m : ℤ} {n : ℕ} (hm : 0 < m) (hn : 2 ≤ n) (h01 : pord p f₁ = pord p f₀ + m)
    (h02 : pord p f₂ = pord p f₀ + n * m) : (weierstrassWeight k E p : ℤ) = n - 2 := by
  obtain ⟨D, hRR, hD, hL3, hL, -⟩ := canonical hg h
  rw [← hspan] at hL
  have hk : ∀ f : E, IsAlgebraic k f → f ∈ Set.range (algebraMap k E) := mem_range_of_isAlgClosed
  have hν := isNormVal_pord p
  have hc := pord_const' (k := k) p
  have h12 : pord p f₁ < pord p f₂ := by
    rw [h01, h02]
    have : (2 : ℤ) ≤ n := by exact_mod_cast hn
    nlinarith
  have hcov : ∀ v ∈ L k E D, v ≠ 0 →
      pord p v = pord p f₀ ∨ pord p v = pord p f₁ ∨ pord p v = pord p f₂ := by
    intro v hv hv0
    rw [hL, Submodule.mem_span_range_iff_exists_fun] at hv
    obtain ⟨c, rfl⟩ := hv
    simp only [Fin.sum_univ_three, Algebra.smul_def, add_assoc] at hv0 ⊢
    exact ord_combination hν hc h0 h1 h2 (by omega) h12 (c 0) (c 1) (c 2) hv0
  have hmem : ∀ i, (![f₀, f₁, f₂] : Fin 3 → E) i ∈ L k E D := fun i => by
    rw [hL]; exact Submodule.subset_span ⟨i, rfl⟩
  -- the gaps 1 and 2
  have hxL : algebraMap k[X] E X ∈ L k E D := by
    rw [hL, hspan]; exact Submodule.subset_span ⟨1, rfl⟩
  have hyL : y ∈ L k E D := by rw [hL, hspan]; exact Submodule.subset_span ⟨2, rfl⟩
  have h1L : (1 : E) ∈ L k E D := by rw [hL, hspan]; exact Submodule.subset_span ⟨0, rfl⟩
  have hgen : IntermediateField.adjoin k ((fun a => a / (1 : E)) '' (L k E D : Set E)) = ⊤ := by
    rw [eq_top_iff, ← h.gen, IntermediateField.adjoin_le_iff]
    rintro z hz
    refine IntermediateField.subset_adjoin k _ ⟨z, ?_, div_one z⟩
    rcases hz with rfl | rfl <;> assumption
  have hone : ∀ i : ℕ, i ≤ 2 →
      Module.finrank k (L k E (pointDiv k E p (i : ℤ))) = 1 := fun i hi => by
    refine Hyperelliptic.finrank_L_eq_one k E hk D hRR (by rw [hL3, hg]) h1L one_ne_zero
      hgen _ ?_ ?_
    · rw [← pointDiv_zero (k := k) p]; exact pointDiv_mono p (by omega)
    · rw [deg_pointDiv, placeDeg_eq_one]; push_cast; omega
  have hlow : ∀ i, -dcoeff D p ≤ pord p ((![f₀, f₁, f₂] : Fin 3 → E) i) := fun i =>
    (mem_L_iff_pord (by fin_cases i <;> assumption)).1 (hmem i) p
  have hl0 : -dcoeff D p ≤ pord p f₀ := hlow 0
  obtain ⟨u, huL, hu0, hu⟩ := (gap_iff_exists hk hRR (placeDeg_eq_one p) 0).1 (by
    rw [show (0 + 1 - 1 : ℕ) = 0 from rfl, hone _ (by norm_num), hone _ (by norm_num)])
  obtain ⟨v, hvL, hv0, hv⟩ := (gap_iff_exists hk hRR (placeDeg_eq_one p) 1).1 (by
    rw [show (1 + 1 - 1 : ℕ) = 1 from rfl, hone _ (by norm_num), hone _ (by norm_num)])
  have hnm : m < n * m := by omega
  have hD0 : pord p f₀ = -dcoeff D p := by
    push_cast at hu
    rcases hcov u huL hu0 with h5 | h5 | h5 <;> omega
  have hm1 : m = 1 := by
    push_cast at hv
    rcases hcov v hvL hv0 with h5 | h5 | h5 <;> omega
  subst hm1
  have := weight_eq_sum' hRR p hg (by rw [hD]; norm_num) ![f₀, f₁, f₂] hmem
    (fun i => by fin_cases i <;> assumption) (fun i j hij => by
      fin_cases i <;> fin_cases j <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, ne_eq,
        not_true_eq_false] at hij ⊢
        <;> omega) (fun v hv hv0 => by
      rcases hcov v hv hv0 with h5 | h5 | h5
      · exact ⟨0, h5⟩
      · exact ⟨1, h5⟩
      · exact ⟨2, h5⟩)
  rw [this, Fin.sum_univ_three]
  change pord p f₀ + pord p f₁ + pord p f₂ - ((Nat.choose 3 2 : ℕ) : ℤ) + _ = _
  rw [show Nat.choose 3 2 = 3 by decide, h01, h02, hD0]
  push_cast
  ring

end RiemannRoch.KleinFourQuartic
