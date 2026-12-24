import MathlibExt.MultipleZeta
import Mathlib.NumberTheory.ZetaValues
import Mathlib.Analysis.PSeries

/-!
# QOU.Transcendental.MathlibExt.MultipleZetaReal — Archimedean Convergence & `π²/6, π⁴/90, π⁴/120`

Real `ciSup` convergence `mzv : List ℕ → ℝ`, stuffle limit theorem `mzv_mul`, and even single/double
zeta evaluations behind `QOU/Transcendental/` (`qou-dk7p`). The combinatorial stuffle algebra and
finite-`N` homomorphism `zetaTruncField_mul` over arbitrary fields `[Field K]` live in
`MathlibExt/MultipleZeta.lean`.

Archimedean step: T3 `summable_succ_rpow_neg`. The remaining 10 statement(s) of this file are one per module in the `MultipleZetaReal/` chain; import `QOU.Transcendental.MathlibExt.MultipleZetaReal.MzvTwoTwo` for all of them.
-/

namespace MZV

open Finset Filter Topology Real

/-- Real specialisation `ζ_N(s)` of `zetaTruncField`. -/
noncomputable abbrev zetaTrunc : List ℕ → ℕ → ℝ := zetaTruncField (K := ℝ)

@[simp] theorem zetaTrunc_nil (N : ℕ) : zetaTrunc [] N = 1 := rfl

theorem zetaTrunc_cons (s : ℕ) (l : List ℕ) (N : ℕ) :
    zetaTrunc (s :: l) N = ∑ n ∈ range N, (1 / ((n : ℝ) + 1) ^ s) * zetaTrunc l n := rfl

@[simp] theorem zetaTrunc_cons_zero (s : ℕ) (l : List ℕ) : zetaTrunc (s :: l) 0 = 0 :=
  zetaTruncField_cons_zero s l

theorem zetaTrunc_cons_succ (s : ℕ) (l : List ℕ) (N : ℕ) :
    zetaTrunc (s :: l) (N + 1) =
      zetaTrunc (s :: l) N + (1 / ((N : ℝ) + 1) ^ s) * zetaTrunc l N :=
  zetaTruncField_cons_succ s l N

theorem zetaTrunc_nonneg (l : List ℕ) (N : ℕ) : 0 ≤ zetaTrunc l N :=
  zetaTruncField_nonneg l N

theorem zetaTrunc_monotone (l : List ℕ) : Monotone (zetaTrunc l) :=
  zetaTruncField_monotone l

/-- **The stuffle relation for truncated sums**: `ζ_N(u) ζ_N(v) = ∑_{w ∈ u ∗ v} ζ_N(w)`. -/
theorem zetaTrunc_mul (N : ℕ) (u v : List ℕ) :
    zetaTrunc u N * zetaTrunc v N = ((stuffle u v).map fun w => zetaTrunc w N).sum :=
  zetaTruncField_mul N u v

/-! ## Convergence -/

/-- The comparison constant `C(δ) = ∑_{m ≥ 0} (m + 1)^{-(1+δ)}`. -/
noncomputable def compConst (δ : ℝ) : ℝ := ∑' m : ℕ, ((m : ℝ) + 1) ^ (-(1 + δ))

theorem summable_succ_rpow_neg {p : ℝ} (hp : 1 < p) :
    Summable fun m : ℕ => ((m : ℝ) + 1) ^ (-p) := by
  have h : Summable fun n : ℕ => (n : ℝ) ^ (-p) := Real.summable_nat_rpow.mpr (by linarith)
  have := (summable_nat_add_iff 1).mpr h
  simpa [Nat.cast_add, Nat.cast_one] using this

theorem compConst_nonneg (δ : ℝ) : 0 ≤ compConst δ :=
  tsum_nonneg fun _ => by positivity

private theorem key_le {δ : ℝ} (hδ : 0 < δ) {n N : ℕ} (hn : n < N) (k : ℕ) :
    (1 / ((n : ℝ) + 1)) * (n : ℝ) ^ (δ * k) ≤
      ((n : ℝ) + 1) ^ (-(1 + δ)) * (N : ℝ) ^ (δ * ((k : ℝ) + 1)) := by
  have hpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hnN : (n : ℝ) + 1 ≤ (N : ℝ) := by exact_mod_cast hn
  have h1 : (n : ℝ) ^ (δ * k) ≤ ((n : ℝ) + 1) ^ (δ * k) :=
    rpow_le_rpow (by positivity) (by linarith) (by positivity)
  have h2 : ((n : ℝ) + 1) ^ (δ * ((k : ℝ) + 1)) ≤ (N : ℝ) ^ (δ * ((k : ℝ) + 1)) :=
    rpow_le_rpow hpos.le hnN (by positivity)
  have h3 : (1 / ((n : ℝ) + 1)) * ((n : ℝ) + 1) ^ (δ * k) =
      ((n : ℝ) + 1) ^ (-(1 + δ)) * ((n : ℝ) + 1) ^ (δ * ((k : ℝ) + 1)) := by
    rw [← rpow_add hpos, one_div, ← rpow_neg_one, ← rpow_add hpos]
    congr 1; ring
  calc (1 / ((n : ℝ) + 1)) * (n : ℝ) ^ (δ * k)
      ≤ (1 / ((n : ℝ) + 1)) * ((n : ℝ) + 1) ^ (δ * k) :=
        mul_le_mul_of_nonneg_left h1 (by positivity)
    _ = _ := h3
    _ ≤ _ := mul_le_mul_of_nonneg_left h2 (by positivity)

private theorem one_div_pow_le {n s : ℕ} (hs : 1 ≤ s) :
    1 / ((n : ℝ) + 1) ^ s ≤ 1 / ((n : ℝ) + 1) := by
  apply one_div_le_one_div_of_le (by positivity)
  calc ((n : ℝ) + 1) = ((n : ℝ) + 1) ^ 1 := (pow_one _).symm
    _ ≤ _ := pow_le_pow_right₀ (by linarith [n.cast_nonneg (α := ℝ)]) hs

/-- **Polynomial-type bound.** For a word with letters `≥ 1` and any `δ > 0`,
`ζ_N(s) ≤ C(δ)^k N^{δ k}`, where `k` is the length of the word. -/
theorem zetaTrunc_le_rpow {δ : ℝ} (hδ : 0 < δ) : ∀ (l : List ℕ), (∀ s ∈ l, 1 ≤ s) →
    ∀ N : ℕ, zetaTrunc l N ≤ compConst δ ^ l.length * (N : ℝ) ^ (δ * l.length)
  | [], _, N => by simp
  | s :: l, hl, N => by
    have hs : 1 ≤ s := hl s (by simp)
    have ih := zetaTrunc_le_rpow hδ l (fun t ht => hl t (by simp [ht]))
    have hC0 := compConst_nonneg δ
    have hC : ∑ n ∈ range N, ((n : ℝ) + 1) ^ (-(1 + δ)) ≤ compConst δ :=
      (summable_succ_rpow_neg (by linarith)).sum_le_tsum _ (fun _ _ => by positivity)
    rw [zetaTrunc_cons]
    calc ∑ n ∈ range N, (1 / ((n : ℝ) + 1) ^ s) * zetaTrunc l n
        ≤ ∑ n ∈ range N, compConst δ ^ l.length *
            (((n : ℝ) + 1) ^ (-(1 + δ)) * (N : ℝ) ^ (δ * ((l.length : ℝ) + 1))) := by
          apply sum_le_sum
          intro n hn
          have hn' : n < N := mem_range.mp hn
          calc (1 / ((n : ℝ) + 1) ^ s) * zetaTrunc l n
              ≤ (1 / ((n : ℝ) + 1)) * (compConst δ ^ l.length * (n : ℝ) ^ (δ * l.length)) :=
                mul_le_mul (one_div_pow_le hs) (ih n) (zetaTrunc_nonneg l n) (by positivity)
            _ = compConst δ ^ l.length * ((1 / ((n : ℝ) + 1)) * (n : ℝ) ^ (δ * l.length)) := by
                ring
            _ ≤ _ := mul_le_mul_of_nonneg_left (key_le hδ hn' _) (by positivity)
      _ = compConst δ ^ l.length * (N : ℝ) ^ (δ * ((l.length : ℝ) + 1)) *
            ∑ n ∈ range N, ((n : ℝ) + 1) ^ (-(1 + δ)) := by
          rw [mul_sum]; apply sum_congr rfl; intros; ring
      _ ≤ compConst δ ^ l.length * (N : ℝ) ^ (δ * ((l.length : ℝ) + 1)) * compConst δ :=
          mul_le_mul_of_nonneg_left hC (by positivity)
      _ = compConst δ ^ (s :: l).length * (N : ℝ) ^ (δ * ((s :: l).length : ℕ)) := by
          simp only [List.length_cons, Nat.cast_add, Nat.cast_one, pow_succ]; ring

/-- The truncations of an admissible word are bounded. -/
theorem zetaTrunc_bddAbove {l : List ℕ} (h : Admissible l) : BddAbove (Set.range (zetaTrunc l)) := by
  rcases l with _ | ⟨s, l⟩
  · exact ⟨1, by rintro _ ⟨N, rfl⟩; simp⟩
  obtain ⟨hpos, hhead⟩ := h
  have hs : 2 ≤ s := hhead s (by simp)
  set k := l.length
  set δ : ℝ := 1 / (2 * ((k : ℝ) + 1)) with hδdef
  have hδ : 0 < δ := by positivity
  have hδk : δ * k ≤ 1 / 2 := by
    rw [hδdef, div_mul_eq_mul_div, one_mul, div_le_iff₀ (by positivity)]; linarith
  have ih := zetaTrunc_le_rpow hδ l (fun t ht => hpos t (by simp [ht]))
  have hC0 := compConst_nonneg δ
  have hsum := summable_succ_rpow_neg (p := 3 / 2) (by norm_num)
  refine ⟨compConst δ ^ k * ∑' m : ℕ, ((m : ℝ) + 1) ^ (-(3 / 2 : ℝ)), ?_⟩
  rintro _ ⟨N, rfl⟩
  rw [zetaTrunc_cons]
  calc ∑ n ∈ range N, (1 / ((n : ℝ) + 1) ^ s) * zetaTrunc l n
      ≤ ∑ n ∈ range N, compConst δ ^ k * ((n : ℝ) + 1) ^ (-(3 / 2 : ℝ)) := by
        apply sum_le_sum
        intro n _
        have hp : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        have h1 : (1 : ℝ) ≤ (n : ℝ) + 1 := by linarith [n.cast_nonneg (α := ℝ)]
        have hx : 1 / ((n : ℝ) + 1) ^ s ≤ ((n : ℝ) + 1) ^ (-(2 : ℝ)) := by
          rw [rpow_neg hp.le, ← one_div]
          apply one_div_le_one_div_of_le (by positivity)
          rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, rpow_natCast]
          exact pow_le_pow_right₀ h1 hs
        have hy : (n : ℝ) ^ (δ * k) ≤ ((n : ℝ) + 1) ^ (1 / 2 : ℝ) :=
          (rpow_le_rpow (by positivity) (by linarith) (by positivity)).trans
            (rpow_le_rpow_of_exponent_le h1 hδk)
        calc (1 / ((n : ℝ) + 1) ^ s) * zetaTrunc l n
            ≤ ((n : ℝ) + 1) ^ (-(2 : ℝ)) * (compConst δ ^ k * ((n : ℝ) + 1) ^ (1 / 2 : ℝ)) :=
              mul_le_mul hx ((ih n).trans (mul_le_mul_of_nonneg_left hy (by positivity)))
                (zetaTrunc_nonneg l n) (by positivity)
          _ = compConst δ ^ k * ((n : ℝ) + 1) ^ (-(3 / 2 : ℝ)) := by
              rw [mul_left_comm, ← rpow_add hp]; norm_num
    _ = compConst δ ^ k * ∑ n ∈ range N, ((n : ℝ) + 1) ^ (-(3 / 2 : ℝ)) := by rw [mul_sum]
    _ ≤ _ := mul_le_mul_of_nonneg_left
        (hsum.sum_le_tsum _ (fun _ _ => by positivity)) (by positivity)

/-- The **multiple zeta value** `ζ(s)`: the supremum of the truncated sums. -/
noncomputable def mzv (l : List ℕ) : ℝ := ⨆ N, zetaTrunc l N

/-! ## Depth one and two -/

theorem zetaTrunc_singleton (s N : ℕ) :
    zetaTrunc [s] N = ∑ n ∈ range N, 1 / ((n : ℝ) + 1) ^ s := by
  simp [zetaTrunc_cons]

end MZV
