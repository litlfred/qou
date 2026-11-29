import MathlibExt.MultipleZeta

/-!
# Euler's identity `ζ(2, 1) = ζ(3)`

For the multiple zeta values of `MathlibExt.MultipleZeta`,

  `ζ(2, 1) = ∑_{n > m ≥ 1} 1 / (n² m) = ∑_{n ≥ 1} 1 / n³ = ζ(3)`.

## Proof

Consider the double series `T = ∑_{a, b ≥ 1} 1 / (a b (a + b))` of nonnegative terms.

* The partial fraction `1 / (a b) = (1 / (a + b)) (1 / a + 1 / b)` splits `T` into two sums
  exchanged by the symmetry `a ↔ b`, so `T = 2 ∑_{a, b ≥ 1} 1 / (a (a + b)²)`. Grouping the
  terms of the last sum by `n = a + b` gives `∑_{n} n^{-2} ∑_{m < n} m^{-1} = ζ(2, 1)`. Hence
  `T = 2 ζ(2, 1)`.
* For fixed `a`, the inner sum telescopes:
  `∑_{b ≥ 1} 1 / (b (a + b)) = (1 / a) ∑_{b ≥ 1} (1 / b - 1 / (a + b)) = H_a / a`, where
  `H_a = ∑_{m ≤ a} 1 / m`. Since `H_a = H_{a-1} + 1 / a`,
  `T = ∑_a H_a / a² = ζ(2, 1) + ζ(3)`.

Comparing the two evaluations of `T` gives `ζ(2, 1) = ζ(3)`. The double series is handled in
`ℝ≥0∞`, where rearrangement of nonnegative terms needs no summability hypotheses.

## Main results

* `hasSum_mzv_cons`: for an admissible word `s :: l`, `ζ(s, l) = ∑_n (n+1)^{-s} ζ_n(l)` as a
  `HasSum`.
* `hasSum_telescope`: `∑_{k ≥ 0} 1 / ((n+1)(k+1)(n+k+2)) = H_{n+1} / (n+1)²`.
* `mzv_two_one`: `ζ(2, 1) = ζ(3)`.

## References

* L. Euler, *Meditationes circa singulare serierum genus*, Novi Comm. Acad. Sci. Petropol. 20
  (1775), 140–186.
* D. Zagier, *Values of zeta functions and their applications*, First European Congress of
  Mathematics, Vol. II, Birkhäuser, 1994, 497–512.
* J. M. Borwein, D. M. Bradley, D. J. Broadhurst, *Evaluations of k-fold Euler/Zagier sums: a
  compendium of results for arbitrary k*, Electron. J. Combin. 4(2) (1997), R5.

This file imports only Mathlib and `MathlibExt.MultipleZeta`.
-/

namespace QOU.MathlibExt.MZV

open Finset Filter Topology
open scoped ENNReal

/-- A multiple zeta value of an admissible word as the sum of its outermost series. -/
theorem hasSum_mzv_cons {s : ℕ} {l : List ℕ} (h : Admissible (s :: l)) :
    HasSum (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ s * zetaTrunc l n) (mzv (s :: l)) := by
  rw [hasSum_iff_tendsto_nat_of_nonneg
    (fun n => mul_nonneg (by positivity) (zetaTrunc_nonneg l n))]
  have : (fun N => ∑ n ∈ range N, 1 / ((n : ℝ) + 1) ^ s * zetaTrunc l n) = zetaTrunc (s :: l) :=
    funext fun N => (zetaTrunc_cons s l N).symm
  rw [this]
  exact tendsto_zetaTrunc h

/-- The harmonic number `H_N = ζ_N(1) = ∑_{m < N} 1 / (m + 1)`. -/
theorem zetaTrunc_one (N : ℕ) : zetaTrunc [1] N = ∑ m ∈ range N, 1 / ((m : ℝ) + 1) := by
  simp [zetaTrunc_cons]

private theorem shift_sum (K n : ℕ) :
    ∑ i ∈ range (n + 1), 1 / (((K + 1 : ℕ) : ℝ) + i + 1) =
      ∑ i ∈ range (n + 1), 1 / ((K : ℝ) + i + 1) - 1 / ((K : ℝ) + 1) +
        1 / ((K : ℝ) + n + 2) := by
  have h1 := sum_range_succ' (fun i : ℕ => 1 / ((K : ℝ) + i + 1)) (n + 1)
  have h2 := sum_range_succ (fun i : ℕ => 1 / ((K : ℝ) + i + 1)) (n + 1)
  have h3 : ∑ i ∈ range (n + 1), 1 / (((K + 1 : ℕ) : ℝ) + i + 1) =
      ∑ i ∈ range (n + 1), 1 / ((K : ℝ) + ((i : ℝ) + 1) + 1) := by
    apply sum_congr rfl; intro i _; push_cast; ring_nf
  rw [h3]
  push_cast at h1 h2
  have e1 : (K : ℝ) + ((n : ℝ) + 1) + 1 = (K : ℝ) + n + 2 := by ring
  rw [e1] at h2
  simp only [add_zero] at h1
  linarith

/-- The finite telescoping identity
`∑_{k < K} 1 / ((n+1)(k+1)(n+k+2)) = (H_{n+1} - ∑_{i ≤ n} 1 / (K+i+1)) / (n+1)²`. -/
theorem sum_telescope (n K : ℕ) :
    ∑ k ∈ range K, 1 / (((n : ℝ) + 1) * ((k : ℝ) + 1) * ((n : ℝ) + k + 2)) =
      (zetaTrunc [1] (n + 1) - ∑ i ∈ range (n + 1), 1 / ((K : ℝ) + i + 1)) /
        ((n : ℝ) + 1) ^ 2 := by
  induction K with
  | zero => simp [zetaTrunc_one]
  | succ K ih =>
    rw [sum_range_succ, ih, shift_sum]
    field_simp
    ring

/-- `∑_{k ≥ 0} 1 / ((n+1)(k+1)(n+k+2)) = H_{n+1} / (n+1)²`. -/
theorem hasSum_telescope (n : ℕ) :
    HasSum (fun k : ℕ => 1 / (((n : ℝ) + 1) * ((k : ℝ) + 1) * ((n : ℝ) + k + 2)))
      (zetaTrunc [1] (n + 1) / ((n : ℝ) + 1) ^ 2) := by
  rw [hasSum_iff_tendsto_nat_of_nonneg (fun k => by positivity)]
  simp only [sum_telescope]
  have hS : Tendsto (fun K : ℕ => ∑ i ∈ range (n + 1), 1 / ((K : ℝ) + i + 1)) atTop (𝓝 0) := by
    have := tendsto_finset_sum (range (n + 1)) fun (i : ℕ) _ =>
      (tendsto_one_div_add_atTop_nhds_zero_nat.comp (tendsto_add_atTop_nat i))
    simpa [Function.comp_def, Nat.cast_add] using this
  simpa using (tendsto_const_nhds.sub hS).div_const (((n : ℝ) + 1) ^ 2)

/-- Grouping a double series of `ℝ≥0∞` by antidiagonals. -/
private theorem tsum_prod_eq_tsum_antidiagonal (F : ℕ × ℕ → ℝ≥0∞) :
    ∑' p, F p = ∑' j, ∑ p ∈ antidiagonal j, F p := by
  rw [← (Finset.sigmaAntidiagonalEquivProd (A := ℕ)).tsum_eq, ENNReal.tsum_sigma']
  congr 1
  funext j
  exact Finset.tsum_subtype (antidiagonal j) F

private theorem admissible_two_one : Admissible [2, 1] := ⟨by simp, by simp⟩

/-- **Euler's identity** `ζ(2, 1) = ζ(3)`. -/
theorem mzv_two_one : mzv [2, 1] = mzv [3] := by
  set H : ℕ → ℝ := zetaTrunc [1] with hH
  set g : ℕ × ℕ → ℝ := fun p => 1 / (((p.1 : ℝ) + 1) * ((p.1 : ℝ) + p.2 + 2) ^ 2) with hg
  set f : ℕ × ℕ → ℝ :=
    fun p => 1 / (((p.1 : ℝ) + 1) * ((p.2 : ℝ) + 1) * ((p.1 : ℝ) + p.2 + 2)) with hf
  have h21 := hasSum_mzv_cons admissible_two_one
  have h3 := hasSum_mzv_cons (admissible_singleton (s := 3) (by norm_num))
  have Hnn : ∀ n, 0 ≤ H n := zetaTrunc_nonneg [1]
  -- the two depth-one and depth-two series in `ℝ≥0∞`
  have Z21 : ∑' n : ℕ, ENNReal.ofReal (1 / ((n : ℝ) + 1) ^ 2 * H n) =
      ENNReal.ofReal (mzv [2, 1]) := by
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun n => mul_nonneg (by positivity) (Hnn n))
      h21.summable, h21.tsum_eq]
  have Z3 : ∑' n : ℕ, ENNReal.ofReal (1 / ((n : ℝ) + 1) ^ 3 * zetaTrunc [] n) =
      ENNReal.ofReal (mzv [3]) := by
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun n => by simp; positivity) h3.summable, h3.tsum_eq]
  -- Step 1: `∑ 1 / (a (a+b)²) = ζ(2, 1)`
  have S1 : ∑' p, ENNReal.ofReal (g p) = ENNReal.ofReal (mzv [2, 1]) := by
    rw [tsum_prod_eq_tsum_antidiagonal, ← Z21]
    have H0 : H 0 = 0 := by simp [hH]
    conv_rhs => rw [tsum_eq_zero_add' ENNReal.summable]
    rw [H0, mul_zero, ENNReal.ofReal_zero, zero_add]
    congr 1
    funext j
    rw [← ENNReal.ofReal_sum_of_nonneg (fun _ _ => by positivity)]
    congr 1
    rw [Nat.sum_antidiagonal_eq_sum_range_succ_mk, hH, zetaTrunc_one, mul_sum]
    apply sum_congr rfl
    intro k hk
    have hk' : k ≤ j := Nat.lt_succ_iff.mp (mem_range.mp hk)
    simp only [hg]
    push_cast [Nat.cast_sub hk']
    rw [show (k : ℝ) + ((j : ℝ) - k) + 2 = (j : ℝ) + 1 + 1 by ring]
    field_simp
  -- Step 2: the partial fraction and the symmetry give `T = 2 ζ(2, 1)`
  have S2 : ∑' p, ENNReal.ofReal (f p) =
      ENNReal.ofReal (mzv [2, 1]) + ENNReal.ofReal (mzv [2, 1]) := by
    have hfg : ∀ p, f p = g p + g p.swap := by
      intro p
      simp only [hf, hg, Prod.fst_swap, Prod.snd_swap]
      field_simp
      ring
    have hsw : ∑' p : ℕ × ℕ, ENNReal.ofReal (g p.swap) = ∑' p, ENNReal.ofReal (g p) :=
      (Equiv.prodComm ℕ ℕ).tsum_eq (fun p => ENNReal.ofReal (g p))
    simp_rw [hfg]
    rw [← S1]
    nth_rewrite 2 [← hsw]
    rw [← ENNReal.tsum_add]
    congr 1
    funext p
    exact ENNReal.ofReal_add (by simp only [hg]; positivity) (by simp only [hg]; positivity)
  -- Step 3: summing the telescoping inner series gives `T = ζ(2, 1) + ζ(3)`
  have S3 : ∑' p, ENNReal.ofReal (f p) =
      ENNReal.ofReal (mzv [2, 1]) + ENNReal.ofReal (mzv [3]) := by
    rw [ENNReal.tsum_prod', ← Z21, ← Z3, ← ENNReal.tsum_add]
    congr 1
    funext n
    have ht : HasSum (fun k => f (n, k)) (H (n + 1) / ((n : ℝ) + 1) ^ 2) := hasSum_telescope n
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun k => by simp only [hf]; positivity) ht.summable]
    rw [ht.tsum_eq, ← ENNReal.ofReal_add (mul_nonneg (by positivity) (Hnn n)) (by simp; positivity)]
    congr 1
    rw [hH, zetaTrunc_cons_succ]
    simp
    field_simp
  have key := S2.symm.trans S3
  rw [ENNReal.add_right_inj ENNReal.ofReal_ne_top,
    ENNReal.ofReal_eq_ofReal_iff (mzv_nonneg _) (mzv_nonneg _)] at key
  exact key

end QOU.MathlibExt.MZV
