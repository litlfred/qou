import QOU.Transcendental.Core.ComplexRatioMajorantLocatedCut
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEight

/-!
# The derivative theta `θ'(x; q) = Σ_k k (−1)^k q^{k(k+1)/2} x^k` as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
Write `T_k` for the Jacobi theta term. For `x ≠ 0` and `0 < ‖q‖ < 1`, consecutive terms on
the side `k ≥ 0` have `‖T_{k+1}‖ = ‖T_k‖·‖q‖^{k+1}‖x‖`, and on the side `−(k+1)` they have
`‖T_{−(k+2)}‖ = ‖T_{−(k+1)}‖·‖q‖^{k+1}‖x‖⁻¹`. With the majorants `(k+1)‖T‖` these halve
once `‖q‖^{k+1}(‖x‖ + ‖x‖⁻¹) ≤ 1/4`, so each side is summable and the symmetric sum has a
halving majorant. `ComplexRatioMajorantLocatedCut` then makes the real and imaginary parts
of the symmetric partial sums located cuts.

Archimedean step: T2 thetaPrime_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.GWThetaPrimeLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.ComplexRatioMajorantLocatedCut
  QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QPochhammerTheta

/-- **`θ'(x; q)` is a pair of located cuts** for `x ≠ 0`, `0 < ‖q‖ < 1`: the real and imaginary
parts of the symmetric partial sums converge with a geometric rate. -/
theorem thetaPrime_convergesTo {x q : ℂ} (hx : x ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) :
    ConvergesTo (fun n => (∑ k ∈ Finset.range n,
        (((k : ℤ) : ℂ) * jacobiThetaTerm x q (k : ℤ) +
          ((-((k : ℤ) + 1) : ℤ) : ℂ) * jacobiThetaTerm x q (-((k : ℤ) + 1)))).re)
        (thetaPrime x q).re ∧
    ConvergesTo (fun n => (∑ k ∈ Finset.range n,
        (((k : ℤ) : ℂ) * jacobiThetaTerm x q (k : ℤ) +
          ((-((k : ℤ) + 1) : ℤ) : ℂ) * jacobiThetaTerm x q (-((k : ℤ) + 1)))).im)
        (thetaPrime x q).im := by
  have hqn : 0 < ‖q‖ := norm_pos_iff.mpr hq0
  have hxn : 0 < ‖x‖ := norm_pos_iff.mpr hx
  set T : ℤ → ℂ := jacobiThetaTerm x q with hT
  have htri : ∀ k : ℕ, (k + 1) * (k + 1 + 1) / 2 = k * (k + 1) / 2 + (k + 1) := by
    intro k
    rw [show (k + 1) * (k + 1 + 1) = k * (k + 1) + (k + 1) * 2 by ring,
      Nat.add_mul_div_right _ _ (by norm_num : 0 < 2)]
  -- closed forms of the norms on the two sides
  have hpos : ∀ k : ℕ, ‖T (k : ℤ)‖ = ‖q‖ ^ (k * (k + 1) / 2) * ‖x‖ ^ k := by
    intro k; rw [hT, norm_jacobiThetaTerm, tri_natCast, zpow_natCast, zpow_natCast]
  have hneg : ∀ k : ℕ, ‖T (-((k : ℤ) + 1))‖ = ‖q‖ ^ (k * (k + 1) / 2) * ‖x‖⁻¹ ^ (k + 1) := by
    intro k
    rw [hT, norm_jacobiThetaTerm, show -((k : ℤ) + 1) = -(k : ℤ) - 1 by ring, tri_neg_sub_one,
      tri_natCast, zpow_natCast, show -(k : ℤ) - 1 = -((k + 1 : ℕ) : ℤ) by push_cast; ring,
      zpow_neg, zpow_natCast, inv_pow]
  have hstepP : ∀ k : ℕ, ‖T ((k + 1 : ℕ) : ℤ)‖ = ‖T (k : ℤ)‖ * (‖q‖ ^ (k + 1) * ‖x‖) := by
    intro k; rw [hpos, hpos, htri, pow_add, pow_succ]; ring
  have hstepN : ∀ k : ℕ, ‖T (-(((k + 1 : ℕ) : ℤ) + 1))‖ =
      ‖T (-((k : ℤ) + 1))‖ * (‖q‖ ^ (k + 1) * ‖x‖⁻¹) := by
    intro k; rw [hneg, hneg, htri, pow_add, pow_succ ‖x‖⁻¹ (k + 1)]; ring
  -- an index past which both ratios are at most `1/4`
  obtain ⟨K₀, hK₀⟩ := exists_pow_lt_of_lt_one
    (show (0 : ℝ) < 1 / (4 * (‖x‖ + ‖x‖⁻¹ + 1)) by positivity) hq
  have hsmall : ∀ k, K₀ ≤ k → ‖q‖ ^ (k + 1) * (‖x‖ + ‖x‖⁻¹) ≤ 1 / 4 := by
    intro k hk
    have h1 : ‖q‖ ^ (k + 1) ≤ ‖q‖ ^ K₀ := pow_le_pow_of_le_one hqn.le hq.le (by omega)
    have h2 : ‖q‖ ^ K₀ * (4 * (‖x‖ + ‖x‖⁻¹ + 1)) < 1 := by
      rwa [lt_div_iff₀ (by positivity)] at hK₀
    have h3 : 0 ≤ ‖x‖⁻¹ := by positivity
    nlinarith [pow_nonneg hqn.le (k + 1), pow_nonneg hqn.le K₀]
  -- the two sides and their majorants
  set a : ℕ → ℂ := fun k => ((k : ℤ) : ℂ) * T (k : ℤ) with ha
  set b : ℕ → ℂ := fun k => ((-((k : ℤ) + 1) : ℤ) : ℂ) * T (-((k : ℤ) + 1)) with hb
  set ga : ℕ → ℝ := fun k => ((k : ℝ) + 1) * ‖T (k : ℤ)‖ with hga
  set gb : ℕ → ℝ := fun k => ((k : ℝ) + 1) * ‖T (-((k : ℤ) + 1))‖ with hgb
  have hna : ∀ k, ‖a k‖ ≤ ga k := fun k => by
    simp only [ha, hga, norm_mul, Int.cast_natCast, Complex.norm_natCast]
    gcongr; linarith
  have hnb : ∀ k, ‖b k‖ ≤ gb k := fun k => by
    simp only [hb, hgb, norm_mul]
    gcongr
    rw [show ((-((k : ℤ) + 1) : ℤ) : ℂ) = -((k : ℂ) + 1) by push_cast; ring, norm_neg,
      show (k : ℂ) + 1 = ((k + 1 : ℕ) : ℂ) by push_cast; ring, Complex.norm_natCast]
    push_cast; exact le_rfl
  have hcoef : ∀ k : ℕ, ((k + 1 : ℕ) : ℝ) + 1 ≤ 2 * ((k : ℝ) + 1) := fun k => by
    push_cast; linarith
  have hga2 : ∀ k, K₀ ≤ k → ga (k + 1) ≤ ga k / 2 := by
    intro k hk
    simp only [hga]
    rw [hstepP]
    have hs := hsmall k hk
    have hr : ‖q‖ ^ (k + 1) * ‖x‖ ≤ 1 / 4 := by
      have : 0 ≤ ‖q‖ ^ (k + 1) * ‖x‖⁻¹ := by positivity
      nlinarith
    have hT0 := norm_nonneg (T (k : ℤ))
    calc (((k + 1 : ℕ) : ℝ) + 1) * (‖T (k : ℤ)‖ * (‖q‖ ^ (k + 1) * ‖x‖))
        ≤ (2 * ((k : ℝ) + 1)) * (‖T (k : ℤ)‖ * (1 / 4)) := by
          gcongr; exact hcoef k
      _ = ((k : ℝ) + 1) * ‖T (k : ℤ)‖ / 2 := by ring
  have hgb2 : ∀ k, K₀ ≤ k → gb (k + 1) ≤ gb k / 2 := by
    intro k hk
    simp only [hgb]
    rw [hstepN]
    have hs := hsmall k hk
    have hr : ‖q‖ ^ (k + 1) * ‖x‖⁻¹ ≤ 1 / 4 := by
      have : 0 ≤ ‖q‖ ^ (k + 1) * ‖x‖ := by positivity
      nlinarith
    have hT0 := norm_nonneg (T (-((k : ℤ) + 1)))
    calc (((k + 1 : ℕ) : ℝ) + 1) * (‖T (-((k : ℤ) + 1))‖ * (‖q‖ ^ (k + 1) * ‖x‖⁻¹))
        ≤ (2 * ((k : ℝ) + 1)) * (‖T (-((k : ℤ) + 1))‖ * (1 / 4)) := by
          gcongr; exact hcoef k
      _ = ((k : ℝ) + 1) * ‖T (-((k : ℤ) + 1))‖ / 2 := by ring
  have hA := convergesTo_re_im_tsum_of_halving_majorant (f := a) (g := ga) (K₀ := K₀) hna hga2
  have hB := convergesTo_re_im_tsum_of_halving_majorant (f := b) (g := gb) (K₀ := K₀) hnb hgb2
  have hAB := convergesTo_re_im_tsum_of_halving_majorant (f := fun k => a k + b k)
    (g := fun k => ga k + gb k) (K₀ := K₀)
    (fun k => (norm_add_le _ _).trans (add_le_add (hna k) (hnb k)))
    (fun k hk => by
      have := hga2 k hk; have := hgb2 k hk; (try simp only); linarith)
  have hθ : thetaPrime x q = ∑' k, (a k + b k) := by
    have e := tsum_of_nat_of_neg_add_one (f := fun n : ℤ => (n : ℂ) * T n) hA.2.2.2 hB.2.2.2
    change ∑' n : ℤ, (n : ℂ) * T n = _
    rw [e]
    exact (hA.2.2.2.tsum_add hB.2.2.2).symm
  rw [hθ]
  exact ⟨hAB.1, hAB.2.1⟩

end QOU.Transcendental.GWThetaPrimeLocatedCut
