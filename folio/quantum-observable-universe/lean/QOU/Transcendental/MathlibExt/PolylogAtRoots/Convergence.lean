import QOU.Transcendental.MathlibExt.MultipleZetaReal.TendstoZetaTrunc
import QOU.Transcendental.MathlibExt.PolylogAtRoots.Average
import QOU.Transcendental.MathlibExt.PolylogAtRoots.StepBound

/-!
# Every admitted word has a value

Let `(s₁, ζ₁), …, (sₙ, ζₙ)` be a word at the `N`-th roots of unity with `(s₁, ζ₁) ≠ (1, 1)`. The partial sums converge.
All sums are compared with the partial sums of multiple zeta values, which bound them term by term.

* If `s₁ ≥ 2`, the multiple zeta value of `(s₁, …, sₙ)` converges, so the series converges absolutely.
* If `s₁ = 1`, then `ζ₁ ≠ 1`. Summation by parts writes the partial sum as `(1 - ζ₁)⁻¹` times a boundary term that
  converges and the sum of the differences of `S(k) / (k + 1)`, where `S` is the partial sum of the rest of the word.
  These differences are bounded by the terms of the multiple zeta values of `(2, s₂, …, sₙ)` and `(2, s₃, …, sₙ)`.

Archimedean step: T3 `exists_tendsto_polylogSum`: convergence of the series, by comparison and summation by parts.
-/

set_option autoImplicit false

open Filter Topology MZV

/-- **Every admitted word has a value**: its partial sums converge. -/
theorem exists_tendsto_polylogSum {N w : ℕ} (hN : 1 ≤ N) {l : List (ℕ × ℂ)} (h : IsPolylogWord N w l) :
    ∃ v, Tendsto (polylogSum l) atTop (𝓝 v) := by
  obtain ⟨h1, -, h3⟩ := h
  have hn : ∀ a ∈ l, 1 ≤ a.1 ∧ ‖a.2‖ = 1 := fun a ha => ⟨(h1 a ha).1,
    (pow_eq_one_iff_of_nonneg (norm_nonneg _) (by omega : N ≠ 0)).1 (by rw [← norm_pow, (h1 a ha).2, norm_one])⟩
  have zetaTrunc_step : ∀ (s : ℕ) (l : List ℕ) (k : ℕ),
      zetaTrunc (s :: l) (k + 1) - zetaTrunc (s :: l) k = 1 / ((k : ℝ) + 1) ^ s * zetaTrunc l k := fun s l k => by
    rw [zetaTrunc_cons_succ, add_sub_cancel_left]
  have polylogSum_step : ∀ (a : ℕ × ℂ) (l : List (ℕ × ℂ)) (k : ℕ), polylogSum (a :: l) (k + 1) - polylogSum (a :: l) k =
      a.2 ^ (k + 1) / ((k + 1 : ℕ) : ℂ) ^ a.1 * polylogSum l k := fun a l k => by
    rw [polylogSum, polylogSum, Finset.sum_range_succ, add_sub_cancel_left]
  rcases l with _ | ⟨⟨s, ζ⟩, l⟩
  · exact ⟨1, tendsto_const_nhds⟩
  have hl : ∀ a ∈ l, 1 ≤ a.1 ∧ ‖a.2‖ = 1 := fun a ha => hn a (List.mem_cons_of_mem _ ha)
  obtain ⟨hs, hζ⟩ := hn (s, ζ) List.mem_cons_self
  have adm : ∀ m : List (ℕ × ℂ), (∀ a ∈ m, 1 ≤ a.1 ∧ ‖a.2‖ = 1) → ∀ s, 2 ≤ s → Admissible (s :: m.map Prod.fst) := by
    intro m hm s hs
    refine ⟨fun t ht => ?_, by simpa using hs⟩
    rcases List.mem_cons.1 ht with rfl | ht
    · omega
    · obtain ⟨a, ha, rfl⟩ := List.mem_map.1 ht; exact (hm a ha).1
  rcases Nat.lt_or_ge s 2 with hs2 | hs2
  · obtain rfl : s = 1 := by simp only at hs; omega
    have hne : ζ ≠ 1 := fun h => h3 (1, ζ) rfl (by rw [h])
    set a : ℕ → ℂ := fun k => polylogSum l k / ((k + 1 : ℕ) : ℂ) with ha
    obtain ⟨g, c, hg, hstep⟩ : ∃ (g : ℕ → ℝ) (c : ℝ), Tendsto g atTop (𝓝 c) ∧
        ∀ k, ‖polylogSum l (k + 1) - polylogSum l k‖ / ((k : ℝ) + 2) ≤ g (k + 1) - g k := by
      rcases l with _ | ⟨b, l'⟩
      · exact ⟨fun _ => 0, 0, tendsto_const_nhds, fun k => by simp [polylogSum]⟩
      have hl' : ∀ a ∈ l', 1 ≤ a.1 ∧ ‖a.2‖ = 1 := fun a ha => hl a (List.mem_cons_of_mem _ ha)
      obtain ⟨hb1, hb2⟩ := hl b List.mem_cons_self
      refine ⟨_, _, tendsto_zetaTrunc (adm l' hl' 2 le_rfl), fun k => ?_⟩
      rw [polylogSum_step, zetaTrunc_step, norm_mul, norm_div, norm_pow, norm_pow, hb2, one_pow, Complex.norm_natCast]
      have hZ := norm_polylogSum_le (fun a ha => (hl' a ha).2) k
      have hk : (0 : ℝ) < (k : ℝ) + 1 := by positivity
      have hp : ((k : ℝ) + 1) ≤ ((k : ℝ) + 1) ^ b.1 :=
        le_self_pow₀ (by linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]) (by omega)
      push_cast
      calc 1 / ((k : ℝ) + 1) ^ b.1 * ‖polylogSum l' k‖ / ((k : ℝ) + 2)
          ≤ 1 / ((k : ℝ) + 1) * zetaTrunc (l'.map Prod.fst) k / ((k : ℝ) + 1) := by
            refine div_le_div₀ (mul_nonneg (by positivity) (zetaTrunc_nonneg _ _))
              (mul_le_mul (one_div_le_one_div_of_le hk hp) hZ (norm_nonneg _) (by positivity)) hk (by linarith)
        _ = 1 / ((k : ℝ) + 1) ^ 2 * zetaTrunc (l'.map Prod.fst) k := by field_simp
    obtain ⟨v, hv⟩ : ∃ v, Tendsto (fun K => ∑ k ∈ Finset.range K, ζ ^ (k + 2) * (a (k + 1) - a k)) atTop (𝓝 v) := by
      refine exists_tendsto_of_step_le (hg.add (tendsto_zetaTrunc (adm l hl 2 le_rfl))) fun k => ?_
      have hk : (0 : ℝ) < (k : ℝ) + 1 := by positivity
      have hc1 : ((k + 1 : ℕ) : ℂ) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero k
      have hc2 : ((k + 1 + 1 : ℕ) : ℂ) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero (k + 1)
      have hdiff : a (k + 1) - a k = (polylogSum l (k + 1) - polylogSum l k) / ((k + 1 + 1 : ℕ) : ℂ) -
          polylogSum l k / (((k + 1 : ℕ) : ℂ) * ((k + 1 + 1 : ℕ) : ℂ)) := by
        simp only [ha]
        field_simp
        push_cast; ring
      have hsplit : g (k + 1) + zetaTrunc (2 :: l.map Prod.fst) (k + 1) - (g k + zetaTrunc (2 :: l.map Prod.fst) k) =
          (g (k + 1) - g k) + 1 / ((k : ℝ) + 1) ^ 2 * zetaTrunc (l.map Prod.fst) k := by
        rw [← zetaTrunc_step]; ring
      rw [Finset.sum_range_succ, add_sub_cancel_left, norm_mul, norm_pow, hζ, one_pow, one_mul, hdiff, hsplit]
      refine (norm_sub_le _ _).trans (add_le_add ?_ ?_)
      · refine le_trans (le_of_eq ?_) (hstep k)
        rw [norm_div, Complex.norm_natCast]; push_cast; ring_nf
      · rw [norm_div, norm_mul, Complex.norm_natCast, Complex.norm_natCast, div_eq_mul_one_div, mul_comm]
        refine mul_le_mul (one_div_le_one_div_of_le (by positivity) ?_)
          (norm_polylogSum_le (fun a ha => (hl a ha).2) k) (norm_nonneg _) (by positivity)
        push_cast
        nlinarith
    have h1ζ : 1 - ζ ≠ 0 := sub_ne_zero.2 (Ne.symm hne)
    have hb : Tendsto (fun K => ζ ^ (K + 1) * a K) atTop (𝓝 0) := by
      refine squeeze_zero_norm (fun K => ?_) (tendsto_zero_iff_norm_tendsto_zero.1 (tendsto_average hl))
      rw [norm_mul, norm_pow, hζ, one_pow, one_mul]
    refine ⟨(1 - ζ)⁻¹ * (ζ * a 0 - 0 + v), (((hb.const_sub _).add hv).const_mul _).congr fun K => ?_⟩
    rw [← one_sub_mul_sum, inv_mul_cancel_left₀ h1ζ, polylogSum]
    exact Finset.sum_congr rfl fun k _ => by simp only [ha, pow_one]; ring
  · refine exists_tendsto_of_step_le (tendsto_zetaTrunc (adm l hl s hs2)) fun k => ?_
    rw [polylogSum_step, zetaTrunc_step, norm_mul, norm_div, norm_pow, norm_pow, hζ, one_pow, Complex.norm_natCast]
    push_cast
    exact mul_le_mul_of_nonneg_left (norm_polylogSum_le (fun a ha => (hl a ha).2) k) (by positivity)
