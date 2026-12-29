import QOU.Transcendental.MathlibExt.Tauberian.WindowBound
import Mathlib.NumberTheory.LSeries.PrimesInAP
import Mathlib.Analysis.PSeries

/-!
# Pairs of primes with a prescribed ratio

For `s > 0`, `ε > 0` and every modulus `N` there are disjoint pairs of primes `p, q ≡ 1 mod N` with
`|log q - log p - s| < ε`, such that the sum of `p ^ (-β)` over the pairs is as large as one wants, for each `β ≤ 1`
(`exists_prime_pairs`). This follows from a lower bound for the primes `≡ 1 mod N` in the windows
`|log p - y| < δ` (`exists_card_window`), which is the Tauberian theorem `exists_window_lower_bound` for the logarithmic
derivatives of the Dirichlet `L`-functions.
-/

set_option autoImplicit false

namespace Tauberian

open Filter Topology ArithmeticFunction.vonMangoldt

variable (N : ℕ)

/-- The primes `p ≡ 1 mod N` with `|log p - y| < δ`. -/
noncomputable def primeWindow (δ y : ℝ) : Finset ℕ :=
  (Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).filter fun p : ℕ =>
    |Real.log p - y| < δ ∧ p.Prime ∧ (p : ZMod N) = 1

variable {N}

theorem mem_primeWindow {δ y : ℝ} {p : ℕ} :
    p ∈ primeWindow N δ y ↔ |Real.log p - y| < δ ∧ p.Prime ∧ (p : ZMod N) = 1 := by
  rw [primeWindow, Finset.mem_filter, and_iff_right_iff_imp]
  intro h
  have := (mem_window h.2.1.ne_zero).2 h.1
  exact (Finset.mem_filter.1 this).1

theorem exp_lt_of_mem {δ y : ℝ} {p : ℕ} (h : |Real.log p - y| < δ) (hp : 0 < p) :
    Real.exp (y - δ) < p ∧ (p : ℝ) < Real.exp (y + δ) := by
  have h0 : (0 : ℝ) < p := by exact_mod_cast hp
  rw [← Real.exp_log h0, Real.exp_lt_exp, Real.exp_lt_exp]
  have := abs_lt.1 h
  constructor <;> linarith

/-- The window sums of a convergent series tend to zero. -/
theorem tendsto_windowSum {f : ℕ → ℝ} (hf : Summable fun n => f n / n) (h0 : ∀ n, 0 ≤ f n) (δ : ℝ) :
    Tendsto (windowSum f δ) atTop (𝓝 0) := by
  have h1 := (tendsto_sum_nat_add fun n => f n / n).comp
    (tendsto_nat_floor_atTop.comp (Real.tendsto_exp_atTop.comp (tendsto_atTop_add_const_right atTop (-δ) tendsto_id)))
  refine squeeze_zero' (Eventually.of_forall fun y => Finset.sum_nonneg fun n _ => div_nonneg (h0 n) n.cast_nonneg)
    ?_ h1
  refine Eventually.of_forall fun y => ?_
  set M := ⌊Real.exp (y + -δ)⌋₊ with hM
  show windowSum f δ y ≤ ∑' k, f (k + M) / ((k + M : ℕ) : ℝ)
  have hn : ∀ n ∈ (Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).filter (fun n : ℕ => |Real.log n - y| < δ),
      n = 0 ∨ M ≤ n := fun n hn => by
    rcases Nat.eq_zero_or_pos n with h | h
    · exact Or.inl h
    · refine Or.inr (Nat.floor_le_of_le ?_)
      have := (exp_lt_of_mem (Finset.mem_filter.1 hn).2 h).1.le
      rwa [sub_eq_add_neg] at this
  have hs : Summable fun k => f (k + M) / ((k + M : ℕ) : ℝ) := (summable_nat_add_iff M).2 hf
  calc windowSum f δ y ≤ ∑ n ∈ ((Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).filter
          (fun n : ℕ => |Real.log n - y| < δ)).filter (M ≤ ·), f n / n := by
        rw [windowSum]
        refine (Finset.sum_filter_of_ne fun n hn1 hn2 => ?_).symm.le
        refine (hn n hn1).resolve_left fun h => hn2 ?_
        rw [h]; simp
    _ ≤ ∑ n ∈ (Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).map (addRightEmbedding M), f n / n := by
        refine Finset.sum_le_sum_of_subset_of_nonneg (fun n hn1 => ?_) fun n _ _ => div_nonneg (h0 n) n.cast_nonneg
        obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hn1
        have h3 := Finset.mem_range.1 (Finset.mem_filter.1 h1).1
        exact Finset.mem_map.2 ⟨n - M, Finset.mem_range.2 (by omega), Nat.sub_add_cancel h2⟩
    _ ≤ _ := by
        rw [Finset.sum_map]
        exact hs.sum_le_tsum _ fun k _ => div_nonneg (h0 _) (Nat.cast_nonneg _)

/-- **Primes `≡ 1 mod N` in short windows**, a lower bound of the right order. -/
theorem exists_card_window (N : ℕ) [NeZero N] {δ : ℝ} (hδ : 0 < δ) :
    ∃ c, 0 < c ∧ ∀ᶠ y in atTop, c * Real.exp y / y ≤ (primeWindow N δ y).card := by
  have hu : IsUnit (1 : ZMod N) := isUnit_one
  obtain ⟨c, hc, h1⟩ := exists_window_lower_bound (a := residueClass (1 : ZMod N)) (residueClass_nonneg 1)
    (fun s hs => LSeriesSummable_of_abscissaOfAbsConv_lt_re
      ((abscissaOfAbsConv_residueClass_le_one 1).trans_lt (by exact_mod_cast hs)))
    (A := (N.totient : ℝ)⁻¹) (inv_pos.2 (by exact_mod_cast Nat.totient_pos.2 (NeZero.pos N)))
    (continuousOn_LFunctionResidueClassAux 1)
    (fun s hs => by
      have := eqOn_LFunctionResidueClassAux hu hs
      push_cast
      exact this) hδ
  -- the part of the numbers that are not prime
  let f : ℕ → ℝ := fun n => if n.Prime then 0 else residueClass (1 : ZMod N) n
  have hf0 : ∀ n, 0 ≤ f n := fun n => by
    show 0 ≤ if n.Prime then (0 : ℝ) else residueClass (1 : ZMod N) n
    split
    · exact le_rfl
    · exact residueClass_nonneg 1 n
  have h2 := (tendsto_windowSum (summable_residueClass_non_primes_div (a := (1 : ZMod N))) hf0 δ).eventually_lt_const
    (half_pos hc)
  refine ⟨c / 2 * Real.exp (-δ) / 2, by positivity, ?_⟩
  filter_upwards [h1, h2, eventually_ge_atTop (max δ 1)] with y h1 h2 hy
  have hy1 : 1 ≤ y := (le_max_right _ _).trans hy
  have hy2 : δ ≤ y := (le_max_left _ _).trans hy
  have h3 : windowSum (residueClass (1 : ZMod N)) δ y ≤
      windowSum f δ y + (primeWindow N δ y).card * ((y + δ) * Real.exp (-(y - δ))) := by
    have h4 : ∑ n ∈ primeWindow N δ y, residueClass (1 : ZMod N) n / n ≤
        (primeWindow N δ y).card * ((y + δ) * Real.exp (-(y - δ))) := by
      rw [← nsmul_eq_mul]
      refine Finset.sum_le_card_nsmul _ _ _ fun p hp => ?_
      obtain ⟨hp1, hp2, -⟩ := mem_primeWindow.1 hp
      have hp0 : (0 : ℝ) < p := by exact_mod_cast hp2.pos
      have h5 : residueClass (1 : ZMod N) p ≤ y + δ := (residueClass_le 1 p).trans (by
        rw [ArithmeticFunction.vonMangoldt_apply_prime hp2]
        have := (abs_lt.1 hp1).2
        linarith)
      rw [div_eq_mul_inv, Real.exp_neg]
      exact mul_le_mul h5 (inv_anti₀ (Real.exp_pos _) (exp_lt_of_mem hp1 hp2.pos).1.le) (inv_nonneg.2 hp0.le)
        (by linarith)
    refine le_trans ?_ (add_le_add_right h4 _)
    rw [windowSum, windowSum, primeWindow]
    rw [show ((Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).filter fun p : ℕ =>
        |Real.log p - y| < δ ∧ p.Prime ∧ (p : ZMod N) = 1) =
      ((Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).filter fun p : ℕ => |Real.log p - y| < δ).filter
        fun p : ℕ => p.Prime ∧ (p : ZMod N) = 1 from (Finset.filter_filter _ _ _).symm]
    rw [Finset.sum_filter (fun p : ℕ => p.Prime ∧ (p : ZMod N) = 1), ← Finset.sum_add_distrib]
    refine Finset.sum_le_sum fun n _ => ?_
    show residueClass (1 : ZMod N) n / n ≤ (if n.Prime then (0 : ℝ) else residueClass (1 : ZMod N) n) / n +
      if n.Prime ∧ (n : ZMod N) = 1 then residueClass (1 : ZMod N) n / n else 0
    by_cases h6 : n.Prime
    · rw [if_pos h6, zero_div, zero_add]
      by_cases h7 : (n : ZMod N) = 1
      · rw [if_pos ⟨h6, h7⟩]
      · rw [if_neg fun h => h7 h.2]
        refine le_of_eq ?_
        rw [residueClass, Set.indicator_of_notMem (by exact h7), zero_div]
    · rw [if_neg h6, if_neg fun h => h6 h.1, add_zero]
  have h7 : c / 2 ≤ (primeWindow N δ y).card * ((y + δ) * Real.exp (-(y - δ))) := by linarith
  have h8 : (y + δ) * Real.exp (-(y - δ)) ≤ 2 * y * (Real.exp δ * Real.exp (-y)) := by
    rw [← Real.exp_add, show -(y - δ) = δ + -y by ring]
    exact mul_le_mul_of_nonneg_right (by linarith) (Real.exp_pos _).le
  have h9 := h7.trans (mul_le_mul_of_nonneg_left h8 (Nat.cast_nonneg _))
  rw [div_le_iff₀ (by linarith)]
  have h10 := mul_le_mul_of_nonneg_right h9 (mul_nonneg (Real.exp_pos (-δ)).le (Real.exp_pos y).le)
  have e1 : Real.exp δ * Real.exp (-δ) = 1 := by rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
  have e2 : Real.exp (-y) * Real.exp y = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
  calc _ = c / 2 * (Real.exp (-δ) * Real.exp y) / 2 := by ring
    _ ≤ _ := by
      refine (div_le_div_of_nonneg_right h10 zero_le_two).trans_eq ?_
      linear_combination (primeWindow N δ y).card * y * (Real.exp (-y) * Real.exp y) * e1 +
        (primeWindow N δ y).card * y * e2

/-- Disjoint pairs of primes `p, q ≡ 1 mod N` with `|log q - log p - s| < ε` and `p > m`. -/
structure IsPairs (N : ℕ) (s ε : ℝ) (m : ℕ) (T : Finset (ℕ × ℕ)) : Prop where
  prime : ∀ t ∈ T, t.1.Prime ∧ t.2.Prime
  one : ∀ t ∈ T, (t.1 : ZMod N) = 1 ∧ (t.2 : ZMod N) = 1
  large : ∀ t ∈ T, m < t.1 ∧ m < t.2
  ratio : ∀ t ∈ T, |Real.log t.2 - Real.log t.1 - s| < ε
  fst : ∀ t ∈ T, ∀ t' ∈ T, t.1 = t'.1 → t = t'
  snd : ∀ t ∈ T, ∀ t' ∈ T, t.2 = t'.2 → t = t'
  disj : ∀ t ∈ T, ∀ t' ∈ T, t.1 ≠ t'.2

/-- Pairs between two windows. -/
theorem exists_pairs_window {δ y y' : ℝ} : ∃ T : Finset (ℕ × ℕ),
    (∀ t ∈ T, t.1 ∈ primeWindow N δ y ∧ t.2 ∈ primeWindow N δ y') ∧
    (∀ t ∈ T, ∀ t' ∈ T, t.1 = t'.1 → t = t') ∧ (∀ t ∈ T, ∀ t' ∈ T, t.2 = t'.2 → t = t') ∧
    T.card = min (primeWindow N δ y).card (primeWindow N δ y').card := by
  obtain ⟨A, hA, hA'⟩ := Finset.exists_subset_card_eq (min_le_left (primeWindow N δ y).card (primeWindow N δ y').card)
  obtain ⟨B, hB, hB'⟩ := Finset.exists_subset_card_eq (min_le_right (primeWindow N δ y).card (primeWindow N δ y').card)
  let e : A ≃ B := Finset.equivOfCardEq (hA'.trans hB'.symm)
  let g : A ↪ ℕ × ℕ := ⟨fun a => (a, e a), fun a b h => Subtype.ext (congrArg Prod.fst h)⟩
  have hg : ∀ t ∈ Finset.univ.map g, ∃ a : A, g a = t := fun t ht => by simpa using ht
  refine ⟨Finset.univ.map g, fun t ht => ?_, fun t ht t' ht' h => ?_, fun t ht t' ht' h => ?_, ?_⟩
  · obtain ⟨a, rfl⟩ := hg t ht
    exact ⟨hA a.2, hB (e a).2⟩
  · obtain ⟨a, rfl⟩ := hg t ht
    obtain ⟨a', rfl⟩ := hg t' ht'
    exact congrArg g (Subtype.ext h)
  · obtain ⟨a, rfl⟩ := hg t ht
    obtain ⟨a', rfl⟩ := hg t' ht'
    exact congrArg g (e.injective (Subtype.ext h))
  · rw [Finset.card_map, Finset.card_univ, Fintype.card_coe, hA']

/-- **Pairs of primes with a prescribed ratio.** For `s > 0`, `ε > 0`, `β ≤ 1` and a modulus `N` there are finitely
many disjoint pairs of large primes `p, q ≡ 1 mod N` with `|log q - log p - s| < ε`, for which the sum of `p ^ (-β)`
exceeds any given bound. -/
theorem exists_prime_pairs (N : ℕ) [NeZero N] {s ε : ℝ} (hs : 0 < s) (hε : 0 < ε) (m : ℕ) {β : ℝ} (hβ : β ≤ 1)
    (C : ℝ) : ∃ T, IsPairs N s ε m T ∧ C ≤ ∑ t ∈ T, (t.1 : ℝ) ^ (-β) := by
  set δ := min (ε / 2) (s / 2) with hδ
  have hδ0 : 0 < δ := lt_min (half_pos hε) (half_pos hs)
  have hδε : 2 * δ ≤ ε := by have := min_le_left (ε / 2) (s / 2); linarith
  have hδs : 2 * δ ≤ s := by have := min_le_right (ε / 2) (s / 2); linarith
  obtain ⟨c, hc, h1⟩ := exists_card_window N hδ0
  obtain ⟨Y₀, hY⟩ := eventually_atTop.1 h1
  set Y := max Y₀ (Real.log (m + 1) + δ + 1) with hYd
  have hY1 : 1 ≤ Y := by
    have := le_max_right Y₀ (Real.log (m + 1) + δ + 1)
    have := Real.log_nonneg (by have := m.cast_nonneg (α := ℝ); linarith : (1 : ℝ) ≤ m + 1)
    linarith
  -- the windows
  choose T hT1 hT2 hT3 hT4 using fun k : ℕ =>
    exists_pairs_window (N := N) (δ := δ) (y := Y + k * (2 * s)) (y' := Y + k * (2 * s) + s)
  have near : ∀ {p : ℕ} {u v : ℝ}, p ∈ primeWindow N δ u → p ∈ primeWindow N δ v → |u - v| < s := fun hu hv => by
    have a := abs_lt.1 (mem_primeWindow.1 hu).1
    have b := abs_lt.1 (mem_primeWindow.1 hv).1
    rw [abs_lt]; constructor <;> linarith
  have sep : ∀ {k l : ℕ}, |((k : ℤ) - l : ℤ)| < 1 → k = l := fun h => by have := Int.abs_lt_one_iff.1 h; omega
  have int : ∀ {z : ℤ}, |(z : ℝ) * s| < s → |z| < 1 := fun h => by
    rw [abs_mul, abs_of_pos hs] at h
    have := lt_of_mul_lt_mul_right (h.trans_eq (one_mul s).symm) hs.le
    exact_mod_cast this
  have large : ∀ (k : ℕ) {p : ℕ} {u : ℝ}, 0 ≤ u → p ∈ primeWindow N δ (Y + k * (2 * s) + u) → m < p := by
    intro k p u hu hp
    obtain ⟨a, b, -⟩ := mem_primeWindow.1 hp
    have h2 := (exp_lt_of_mem a b.pos).1
    have h3 : (m : ℝ) + 1 ≤ Real.exp (Y + k * (2 * s) + u - δ) := by
      rw [← Real.log_le_iff_le_exp (by positivity)]
      have := le_max_right Y₀ (Real.log (m + 1) + δ + 1)
      have : 0 ≤ (k : ℝ) * (2 * s) := by positivity
      linarith
    have : (m : ℝ) < p := by linarith
    exact_mod_cast this
  have weight : ∀ k : ℕ, c * Real.exp (-(2 * δ)) / (Y + s + δ + k * (2 * s)) ≤ ∑ t ∈ T k, (t.1 : ℝ) ^ (-β) := by
    intro k
    set y := Y + k * (2 * s) with hy
    have hk : 0 ≤ (k : ℝ) * (2 * s) := by positivity
    have y1 : 1 ≤ y := by linarith
    have hYy : Y₀ ≤ y := by have := le_max_left Y₀ (Real.log (m + 1) + δ + 1); linarith
    have h2 : ∀ t ∈ T k, Real.exp (-(y + δ)) ≤ (t.1 : ℝ) ^ (-β) := fun t ht => by
      obtain ⟨a, b, -⟩ := mem_primeWindow.1 (hT1 k t ht).1
      have hp1 : (1 : ℝ) ≤ t.1 := by exact_mod_cast b.pos
      calc Real.exp (-(y + δ)) ≤ (t.1 : ℝ)⁻¹ := by
            rw [Real.exp_neg]
            exact inv_anti₀ (by linarith) (exp_lt_of_mem a b.pos).2.le
        _ = (t.1 : ℝ) ^ (-1 : ℝ) := (Real.rpow_neg_one _).symm
        _ ≤ _ := Real.rpow_le_rpow_of_exponent_le hp1 (by linarith)
    have h3 := Finset.card_nsmul_le_sum _ _ _ h2
    have h4 : c * Real.exp y / (y + s) ≤ (T k).card := by
      rw [hT4, Nat.cast_min]
      refine le_min ?_ ?_
      · exact (div_le_div_of_nonneg_left (by positivity) (by linarith) (by linarith)).trans (hY y hYy)
      · refine le_trans ?_ (hY (y + s) (by linarith))
        exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 (by linarith)) hc.le)
          (by linarith)
    rw [nsmul_eq_mul] at h3
    refine le_trans ?_ (le_trans (mul_le_mul_of_nonneg_right h4 (Real.exp_pos _).le) h3)
    rw [div_mul_eq_mul_div, mul_assoc c, ← Real.exp_add]
    refine (div_le_div_of_nonneg_left (by positivity) (by linarith)
      (by linarith : y + s ≤ Y + s + δ + k * (2 * s))).trans ?_
    exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 (by linarith)) hc.le) (by linarith)
  -- the weights are not summable
  have div : Tendsto (fun n : ℕ => ∑ k ∈ Finset.range n, c * Real.exp (-(2 * δ)) / (Y + s + δ + k * (2 * s))) atTop
      atTop := by
    have hD : 0 < Y + s + δ := by linarith
    refine (not_summable_iff_tendsto_nat_atTop_of_nonneg fun k => by positivity).1 fun h => ?_
    have h5 : Summable fun k : ℕ => c * Real.exp (-(2 * δ)) / (Y + s + δ + 2 * s) * (1 / ((k + 1 : ℕ) : ℝ)) := by
      refine Summable.of_nonneg_of_le (fun k => by positivity) (fun k => ?_) h
      rw [div_mul_div_comm, mul_one]
      refine div_le_div_of_nonneg_left (by positivity) (by positivity) ?_
      push_cast
      have := k.cast_nonneg (α := ℝ)
      nlinarith
    have h6 := (summable_mul_left_iff (by positivity)).1 h5
    exact Real.not_summable_one_div_natCast ((summable_nat_add_iff 1).1 h6)
  obtain ⟨n, hn⟩ := (div.eventually_ge_atTop C).exists
  have hdisj : ∀ k l : ℕ, k ≠ l → Disjoint (T k) (T l) := fun k l hkl => by
    refine Finset.disjoint_left.2 fun t h1 h2 => hkl ?_
    have h3 := near (hT1 k t h1).1 (hT1 l t h2).1
    refine sep ((lt_of_le_of_lt ?_ (int (z := 2 * ((k : ℤ) - l)) ?_)))
    · rw [abs_mul]; have := abs_nonneg ((k : ℤ) - l); norm_num; linarith
    · convert h3 using 2; push_cast; ring
  have pick : ∀ t ∈ (Finset.range n).biUnion T, ∃ k, t ∈ T k := fun t ht => by
    obtain ⟨k, -, hk⟩ := Finset.mem_biUnion.1 ht; exact ⟨k, hk⟩
  refine ⟨(Finset.range n).biUnion T, ⟨fun t ht => ?_, fun t ht => ?_, fun t ht => ?_, fun t ht => ?_,
    fun t ht t' ht' h => ?_, fun t ht t' ht' h => ?_, fun t ht t' ht' h => ?_⟩, ?_⟩
  · obtain ⟨k, hk⟩ := pick t ht
    exact ⟨(mem_primeWindow.1 (hT1 k t hk).1).2.1, (mem_primeWindow.1 (hT1 k t hk).2).2.1⟩
  · obtain ⟨k, hk⟩ := pick t ht
    exact ⟨(mem_primeWindow.1 (hT1 k t hk).1).2.2, (mem_primeWindow.1 (hT1 k t hk).2).2.2⟩
  · obtain ⟨k, hk⟩ := pick t ht
    exact ⟨large k le_rfl (by rw [add_zero]; exact (hT1 k t hk).1), large k hs.le (hT1 k t hk).2⟩
  · obtain ⟨k, hk⟩ := pick t ht
    have a := abs_lt.1 (mem_primeWindow.1 (hT1 k t hk).1).1
    have b := abs_lt.1 (mem_primeWindow.1 (hT1 k t hk).2).1
    rw [abs_lt]; constructor <;> linarith
  · obtain ⟨k, hk⟩ := pick t ht
    obtain ⟨l, hl⟩ := pick t' ht'
    have h3 := near (hT1 k t hk).1 (by rw [h]; exact (hT1 l t' hl).1)
    obtain rfl : k = l := by
      refine sep ((lt_of_le_of_lt ?_ (int (z := 2 * ((k : ℤ) - l)) ?_)))
      · rw [abs_mul]; have := abs_nonneg ((k : ℤ) - l); norm_num; linarith
      · convert h3 using 2; push_cast; ring
    exact hT2 k t hk t' hl h
  · obtain ⟨k, hk⟩ := pick t ht
    obtain ⟨l, hl⟩ := pick t' ht'
    have h3 := near (hT1 k t hk).2 (by rw [h]; exact (hT1 l t' hl).2)
    obtain rfl : k = l := by
      refine sep ((lt_of_le_of_lt ?_ (int (z := 2 * ((k : ℤ) - l)) ?_)))
      · rw [abs_mul]; have := abs_nonneg ((k : ℤ) - l); norm_num; linarith
      · convert h3 using 2; push_cast; ring
    exact hT3 k t hk t' hl h
  · obtain ⟨k, hk⟩ := pick t ht
    obtain ⟨l, hl⟩ := pick t' ht'
    have h3 := near (hT1 k t hk).1 (by rw [h]; exact (hT1 l t' hl).2)
    have h4 := int (z := 2 * ((k : ℤ) - l) - 1) (by convert h3 using 2; push_cast; ring)
    have := Int.abs_lt_one_iff.1 h4
    omega
  · rw [Finset.sum_biUnion fun k _ l _ hkl => hdisj k l hkl]
    exact hn.trans (Finset.sum_le_sum fun k _ => weight k)

end Tauberian
