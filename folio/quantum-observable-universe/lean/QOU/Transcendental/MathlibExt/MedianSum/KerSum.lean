import QOU.Transcendental.MathlibExt.MedianSum.KerSum.AnalyticAtKerSum

/-!
# Sums of one kernel at the points of a tower

`kerSum b α R u = Σ_{m ≥ 1} (b_m / αm) R(u / αm)`. If `R` vanishes to order `ℓ` at `0` and
`Σ |b_m| m^{-ℓ-1}` converges, the sum is analytic at every `u` for which `R` is analytic at all the
points `u / αm`. If `R(x) = Σ_{n ≥ ℓ} k_n x^n`, the power series of the sum at `0` has the
coefficients `k_n Σ_m b_m (αm)^{-n-1}`.

Archimedean step: T2 hasSum_kerSum
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.MedianSum

/-- The power series at `0`. -/
theorem hasSum_kerSum {b : ℕ → ℂ} (hb0 : b 0 = 0) {α : ℂ} (hα : α ≠ 0) {R : ℂ → ℂ} {ℓ : ℕ}
    {k : ℕ → ℂ} (hk : ∀ x : ℂ, ‖x‖ < 1 → HasSum (fun n => if ℓ ≤ n then k n * x ^ n else 0) (R x))
    (hb : Summable fun m : ℕ => ‖b m‖ / (m : ℝ) ^ (ℓ + 1)) {u : ℂ} (hu : ‖u‖ ≤ ‖α‖ / 2) :
    HasSum (fun n => if ℓ ≤ n then k n * (∑' m : ℕ, b m / (α * m) ^ (n + 1)) * u ^ n else 0)
      (kerSum b α R u) := by
  have hα' : 0 < ‖α‖ := norm_pos_iff.2 hα
  set f : ℕ × ℕ → ℂ := fun q =>
    if ℓ ≤ q.2 then b q.1 / (α * q.1) * (k q.2 * (u / (α * q.1)) ^ q.2) else 0 with hf
  have hks : Summable fun n => ‖if ℓ ≤ n then k n * (1 / 2 : ℂ) ^ n else 0‖ :=
    (hk (1 / 2) (by norm_num)).summable.norm
  have hfs : Summable f := by
    refine Summable.of_norm_bounded ((hb.mul_of_nonneg hks (fun m => by positivity)
      fun n => norm_nonneg _).mul_left (2 ^ ℓ * (‖u‖ ^ ℓ / ‖α‖ ^ (ℓ + 1)))) fun q => ?_
    obtain ⟨m, n⟩ := q
    rw [hf]
    simp only
    by_cases hn : ℓ ≤ n
    · rcases Nat.eq_zero_or_pos m with rfl | h0
      · simp [hb0]
      have hm' : (1 : ℝ) ≤ m := by exact_mod_cast h0
      have hnm : ‖α * (m : ℂ)‖ = ‖α‖ * m := by rw [norm_mul, norm_natCast]
      obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hn
      have h1 : ‖u‖ / (‖α‖ * m) ≤ 1 / 2 := by
        rw [div_le_iff₀ (by positivity)]; nlinarith
      rw [if_pos hn, if_pos hn, norm_mul, norm_div, norm_mul (k _), norm_mul (k _), norm_pow,
        norm_pow, norm_div, norm_div, hnm, norm_one, Complex.norm_ofNat]
      calc _ = ‖b m‖ / (‖α‖ * m) * (‖k (ℓ + j)‖ * ((‖u‖ / (‖α‖ * m)) ^ ℓ *
            (‖u‖ / (‖α‖ * m)) ^ j)) := by rw [pow_add]
        _ ≤ ‖b m‖ / (‖α‖ * m) * (‖k (ℓ + j)‖ * ((‖u‖ / (‖α‖ * m)) ^ ℓ * (1 / 2) ^ j)) := by gcongr
        _ = _ := by rw [pow_add (1 / 2 : ℝ), one_div, inv_pow, inv_pow, div_pow, mul_pow, pow_succ,
              pow_succ]; field_simp
    · rw [if_neg hn, if_neg hn]; simp
  have h1 : ∀ m : ℕ, HasSum (fun n => f (m, n)) (b m / (α * m) * R (u / (α * m))) := fun m => by
    rcases Nat.eq_zero_or_pos m with rfl | h0
    · simpa [hf, hb0] using (hasSum_zero : HasSum (fun _ : ℕ => (0 : ℂ)) 0)
    have hm' : (1 : ℝ) ≤ m := by exact_mod_cast h0
    have h2 : ‖u / (α * m)‖ < 1 := by
      rw [norm_div, norm_mul, Complex.norm_natCast, div_lt_one (by positivity)]; nlinarith
    refine ((hk _ h2).mul_left (b m / (α * m))).congr_fun fun n => ?_
    rw [hf]; simp only [mul_ite, mul_zero]
  have h2 : ∑' q, f q = kerSum b α R u := (hfs.hasSum.prod_fiberwise h1).tsum_eq.symm
  have h3 := hfs.prod_symm
  have h4 : ∑' q : ℕ × ℕ, f q.swap = kerSum b α R u := by
    rw [← h2]; exact (Equiv.prodComm ℕ ℕ).tsum_eq f
  rw [← h4]
  refine (h3.hasSum.prod_fiberwise fun n => (h3.prod_factor n).hasSum).congr_fun fun n => ?_
  simp only [hf, Prod.swap_prod_mk]
  split_ifs with hn
  · rw [← tsum_mul_left, ← tsum_mul_right]
    refine tsum_congr fun m => ?_
    rw [div_pow, pow_succ]
    ring
  · exact tsum_zero.symm

end MathlibExt.MedianSum
