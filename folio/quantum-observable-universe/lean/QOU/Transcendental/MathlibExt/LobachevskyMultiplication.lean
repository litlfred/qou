import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.LobAddPi
import QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral.LobEqIntegral
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# The multiplication formula of the Lobachevsky function

Milnor's Lemma 1 on `Λ(θ) = -∫₀^θ log |2 sin u| du`: the function is odd, has period `π`, and

  `Λ(nθ) = n ∑_{k mod n} Λ(θ + kπ/n)`

for every integer `n` and every real `θ`. For `n = 0` both sides are `0`; for `n < 0` the sum runs
over `|n|` residues.

Milnor integrates the logarithm of `2 sin nθ = ∏ₖ 2 sin (θ + kπ/n)`. Here the formula is read off
the Fourier series `Λ(θ) = ½ ∑ sin(2mθ)/m²` instead: summing `sin m(φ + 2πk/n)` over the residues
`k` leaves `n sin mφ` when `n` divides `m` and `0` otherwise, and the surviving terms form the series
at `nφ`. Every series converges absolutely, so no improper integral has to be rearranged.
`Lob_eq_neg_integral` identifies the series with Milnor's integral for all real `θ`.

* `Cl_2_mul`: the formula for the Clausen function.
* `Lob_natCast_mul`, `Lob_intCast_mul`: the formula for `Λ`.
* `Lob_eq_neg_integral`: the series is Milnor's integral.
* `milnor_lemma_one`: the lemma, stated for the integral.

-- Ref: [milnor1982] J. Milnor, Hyperbolic geometry: the first 150 years, Lemma 1.
-/

namespace LobachevskyMultiplication

open Finset ClausenFunctionMathlibFiller BlochWignerLobachevsky IdealTetrahedronConcavity

/-- Summing `sin m(θ + 2πj/n)` over the residues `j` keeps the multiples `m` of `n` only. -/
theorem sum_sin_add (n : ℕ) (hn : n ≠ 0) (m : ℕ) (θ : ℝ) :
    ∑ j ∈ range n, Real.sin (m * (θ + 2 * Real.pi * j / n)) =
      if n ∣ m then n * Real.sin (m * θ) else 0 := by
  have hζ := Complex.isPrimitiveRoot_exp n hn
  set ζ := Complex.exp (2 * Real.pi * Complex.I / n) with hζdef
  have hn' : (n : ℂ) ≠ 0 := by exact_mod_cast hn
  have hterm : ∀ j : ℕ, Real.sin (m * (θ + 2 * Real.pi * j / n)) =
      (Complex.exp ((m * θ : ℝ) * Complex.I) * (ζ ^ m) ^ j).im := fun j => by
    rw [← Complex.exp_ofReal_mul_I_im, hζdef, ← Complex.exp_nat_mul, ← Complex.exp_nat_mul,
      ← Complex.exp_add]
    congr 2
    push_cast
    field_simp
  simp_rw [hterm]
  rw [← Complex.im_sum, ← mul_sum]
  split_ifs with h
  · rw [(hζ.pow_eq_one_iff_dvd m).2 h]
    simp only [one_pow, sum_const, card_range, nsmul_eq_mul, mul_one]
    rw [mul_comm, ← Complex.ofReal_natCast, Complex.im_ofReal_mul, Complex.exp_ofReal_mul_I_im]
  · have h1 : ζ ^ m ≠ 1 := fun h' => h ((hζ.pow_eq_one_iff_dvd m).1 h')
    rw [geom_sum_eq h1, ← pow_mul, mul_comm m n, pow_mul, hζ.pow_eq_one]
    simp

/-- **Multiplication formula for the Clausen function**, `Cl₂(nθ) = n ∑ⱼ Cl₂(θ + 2πj/n)`. -/
theorem Cl_2_mul (n : ℕ) (hn : n ≠ 0) (θ : ℝ) :
    Cl_2 (n * θ) = n * ∑ j ∈ range n, Cl_2 (θ + 2 * Real.pi * j / n) := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  let F : ℕ → ℝ := fun k =>
    n * ((if n ∣ k + 1 then n * Real.sin (((k + 1 : ℕ) : ℝ) * θ) else 0) / ((k : ℝ) + 1) ^ 2)
  have hR : n * ∑ j ∈ range n, Cl_2 (θ + 2 * Real.pi * j / n) = ∑' k, F k := by
    unfold Cl_2
    rw [← Summable.tsum_finsetSum fun j _ => summable_clausen _, ← tsum_mul_left]
    refine tsum_congr fun k => ?_
    have h := sum_sin_add n hn (k + 1) θ
    simp only [F]
    rw [← sum_div, ← h]
    push_cast
    rfl
  let g : ℕ → ℕ := fun m => n * (m + 1) - 1
  have hg1 : ∀ m, g m + 1 = n * (m + 1) := fun m =>
    Nat.sub_add_cancel (Nat.mul_pos (Nat.pos_of_ne_zero hn) m.succ_pos)
  have hg : Function.Injective g := fun a b h => by
    have h' : n * (a + 1) = n * (b + 1) := by rw [← hg1, ← hg1, h]
    exact Nat.succ_injective (Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero hn) h')
  have hsupp : Function.support F ⊆ Set.range g := fun k hk => by
    have hd : n ∣ k + 1 := by
      by_contra h
      exact hk (by simp [F, h])
    obtain ⟨c, hc⟩ := hd
    obtain ⟨m, rfl⟩ : ∃ m, c = m + 1 :=
      Nat.exists_eq_succ_of_ne_zero (by rintro rfl; simp at hc)
    exact ⟨m, Nat.succ_injective ((hg1 m).trans hc.symm)⟩
  rw [hR, ← hg.tsum_eq hsupp]
  unfold Cl_2
  refine tsum_congr fun m => ?_
  have h1 : ((g m : ℕ) : ℝ) + 1 = n * (m + 1) := by exact_mod_cast hg1 m
  have h2 : (m : ℝ) + 1 ≠ 0 := by positivity
  simp only [F, hg1, dvd_mul_right, if_true, h1]
  rw [show ((n * (m + 1) : ℕ) : ℝ) * θ = ((m : ℝ) + 1) * (n * θ) by push_cast; ring]
  field_simp

/-- `Λ(nθ) = n ∑_{k < n} Λ(θ + kπ/n)` for natural `n`. -/
theorem Lob_natCast_mul (n : ℕ) (θ : ℝ) :
    Lob (n * θ) = n * ∑ k ∈ range n, Lob (θ + k * Real.pi / n) := by
  rcases eq_or_ne n 0 with rfl | hn
  · simp [Lob, Cl_2]
  · have h := Cl_2_mul n hn (2 * θ)
    unfold Lob
    rw [show 2 * ((n : ℝ) * θ) = n * (2 * θ) by ring, h, ← sum_div, mul_div_assoc]
    congr 2
    exact sum_congr rfl fun k _ => by congr 1; ring

/-- `Λ(nθ) = n ∑_{k mod n} Λ(θ + kπ/n)` for every integer `n`. -/
theorem Lob_intCast_mul (n : ℤ) (θ : ℝ) :
    Lob (n * θ) = n * ∑ k ∈ range n.natAbs, Lob (θ + k * Real.pi / n) := by
  obtain ⟨m, rfl | rfl⟩ := n.eq_nat_or_neg
  · simpa using Lob_natCast_mul m θ
  · have h := Lob_natCast_mul m (-θ)
    have h2 : ∀ k : ℕ, Lob (-θ + k * Real.pi / m) = -Lob (θ + k * Real.pi / ((-(m : ℤ) : ℤ) : ℝ)) :=
      fun k => by rw [← Lob_neg]; congr 1; push_cast; rw [div_neg]; ring
    simp_rw [h2] at h
    rw [show (((-(m : ℤ) : ℤ)) : ℝ) * θ = m * -θ by push_cast; ring, h, Int.natAbs_neg,
      Int.natAbs_natCast, sum_neg_distrib]
    push_cast
    ring

/-- The integrand `log |2 sin u|` has period `π`. -/
theorem log_abs_two_sin_periodic :
    Function.Periodic (fun u : ℝ => Real.log |2 * Real.sin u|) Real.pi := fun u => by
  simp [Real.sin_add_pi, abs_mul]

/-- `Λ(θ) = -∫₀^θ log |2 sin u| du` for every real `θ`. -/
theorem Lob_eq_neg_integral (θ : ℝ) : Lob θ = -∫ u in (0 : ℝ)..θ, Real.log |2 * Real.sin u| := by
  let f : ℝ → ℝ := fun u => Real.log |2 * Real.sin u|
  have hint : ∀ a b, IntervalIntegrable f MeasureTheory.volume a b := fun a b => by
    refine intervalIntegrable_log_norm_meromorphicOn (f := fun u => 2 * Real.sin u)
      fun u _ => ?_
    exact ((analyticAt_const).mul Real.analyticAt_sin).meromorphicAt
  have hbase : ∀ x, 0 ≤ x → x ≤ Real.pi → Lob x = -∫ u in (0 : ℝ)..x, f u := fun x h0 h1 => by
    rw [QOU.Archimedean.HyperbolicVolume.Lob_eq_integral h0 h1, intervalIntegral.integral_neg]
    simp only [f, Real.log_abs]
  have hpi : ∫ u in (0 : ℝ)..Real.pi, f u = 0 := by
    have h := hbase Real.pi Real.pi_pos.le le_rfl
    have h0 : Lob Real.pi = 0 := by
      have := Lob_add_pi 0
      rw [zero_add] at this
      rw [this]; simp [Lob, Cl_2]
    rw [h0] at h; linarith
  have hper : Function.Periodic (fun x => -∫ u in (0 : ℝ)..x, f u) Real.pi := fun x => by
    have h := Function.Periodic.intervalIntegral_add_eq log_abs_two_sin_periodic x 0
    rw [zero_add, hpi] at h
    simp only
    rw [← intervalIntegral.integral_add_adjacent_intervals (hint 0 x) (hint x (x + Real.pi)), h,
      add_zero]
  have hper' : Function.Periodic Lob Real.pi := Lob_add_pi
  obtain ⟨y, hy, h⟩ := (hper'.sub hper).exists_mem_Ico₀ Real.pi_pos θ
  have h' : Lob θ - -(∫ u in (0 : ℝ)..θ, f u) = 0 := by
    have h3 : Lob y - -(∫ u in (0 : ℝ)..y, f u) = 0 := by rw [hbase y hy.1 hy.2.le]; ring
    exact h.trans h3
  linarith

/-- **Milnor's Lemma 1.** `Λ(θ) = -∫₀^θ log |2 sin u| du` is odd, has period `π`, and satisfies
`Λ(nθ) = n ∑_{k mod n} Λ(θ + kπ/n)` for every integer `n`.
Cited result: milnor-1982-hyperbolic-geometry-the-first-150-years#lemma:1 -/
theorem milnor_lemma_one (L : ℝ → ℝ)
    (hL : ∀ θ, L θ = -∫ u in (0 : ℝ)..θ, Real.log |2 * Real.sin u|) :
    (∀ θ, L (-θ) = -L θ) ∧ Function.Periodic L Real.pi ∧
      ∀ (n : ℤ) (θ : ℝ), L (n * θ) = n * ∑ k ∈ range n.natAbs, L (θ + k * Real.pi / n) := by
  obtain rfl : L = Lob := funext fun θ => by rw [hL, Lob_eq_neg_integral]
  exact ⟨Lob_neg, Lob_add_pi, Lob_intCast_mul⟩

end LobachevskyMultiplication
