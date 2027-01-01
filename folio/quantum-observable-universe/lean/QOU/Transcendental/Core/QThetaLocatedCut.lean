import QOU.Transcendental.Core.RatioMajorantLocatedCut
import QOU.Transcendental.Nuclear.C1ConnectionPoles
import QOU.Transcendental.Nuclear.C1ConnectionPoles.ArgumentPrincipleAnnulusFinset

/-!
# The two-sided real `q`-theta `θ_P(w) = ∑_{n ∈ ℤ} P^{−n(n+1)} wⁿ` as a located cut

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
For `P > 1` and `w ≠ 0` the two-sided sum splits into the sides `n = k ≥ 0` and
`n = −(k+1)`. On the first side consecutive terms have ratio `w·P^{−2(k+1)}`, on the
second `w⁻¹·P^{−2(k+1)}`; both are at most `1/2` in absolute value from an explicit `K₀`
on, so each side is a located cut by the halving-majorant rate
(`convergesTo_tsum_of_halving_majorant`), and so is their sum.

Archimedean step: T2 qTheta_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.QThetaLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.RatioMajorantLocatedCut QOU.QBeta.C1Poles

/-- **`θ_P(w)` is a located cut for `P > 1`, `w ≠ 0`**: the symmetric partial sums
`∑_{k<n} (P^{−k(k+1)} w^k + P^{−k(k+1)} w^{−(k+1)})` converge to it with a geometric rate. -/
theorem qTheta_convergesTo {P w : ℝ} (hP : 1 < P) (hw : w ≠ 0) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n,
        (qThetaTerm P w (k : ℤ) + qThetaTerm P w (-((k : ℤ) + 1)))) (qTheta P w) := by
  have hP0 : 0 < P := by linarith
  have hPne : P ≠ 0 := hP0.ne'
  set r : ℝ := P⁻¹ with hr
  have hr0 : 0 < r := inv_pos.mpr hP0
  have hr1 : r < 1 := inv_lt_one_of_one_lt₀ hP
  have hwa : 0 < |w| := abs_pos.mpr hw
  -- closed forms of the two sides
  have hpos : ∀ k : ℕ, qThetaTerm P w (k : ℤ) = r ^ (k * (k + 1)) * w ^ k := by
    intro k
    simp only [qThetaTerm, hr]
    rw [show -((k : ℤ) * ((k : ℤ) + 1)) = -(((k * (k + 1) : ℕ) : ℤ)) by push_cast; ring,
      zpow_neg, zpow_natCast, inv_pow, zpow_natCast]
  have hneg : ∀ k : ℕ, qThetaTerm P w (-((k : ℤ) + 1)) = r ^ ((k + 1) * k) * w⁻¹ ^ (k + 1) := by
    intro k
    simp only [qThetaTerm, hr]
    rw [show -((-((k : ℤ) + 1)) * (-((k : ℤ) + 1) + 1)) = -((((k + 1) * k : ℕ) : ℤ)) by
        push_cast; ring,
      zpow_neg, zpow_natCast, inv_pow,
      show (-((k : ℤ) + 1)) = -(((k + 1 : ℕ) : ℤ)) by push_cast; ring,
      zpow_neg, zpow_natCast, inv_pow]
  -- an explicit index past which both ratios are at most 1/2
  obtain ⟨K₀, hK₀⟩ := exists_pow_lt_of_lt_one
    (show (0 : ℝ) < 1 / (2 * (|w| + |w|⁻¹ + 1)) by positivity) hr1
  have hsmall : ∀ k, K₀ ≤ k → r ^ (2 * (k + 1)) * (|w| + |w|⁻¹) ≤ 1 / 2 := by
    intro k hk
    have h1 : r ^ (2 * (k + 1)) ≤ r ^ K₀ := pow_le_pow_of_le_one hr0.le hr1.le (by omega)
    have h2 : r ^ K₀ * (2 * (|w| + |w|⁻¹ + 1)) < 1 := by
      rwa [lt_div_iff₀ (by positivity)] at hK₀
    have h3 : 0 ≤ |w|⁻¹ := by positivity
    nlinarith [pow_nonneg hr0.le (2 * (k + 1)), pow_nonneg hr0.le K₀]
  -- the positive side
  set a : ℕ → ℝ := fun k => qThetaTerm P w (k : ℤ) with ha
  set b : ℕ → ℝ := fun k => qThetaTerm P w (-((k : ℤ) + 1)) with hb
  have hA : ConvergesTo (fun n => ∑ k ∈ Finset.range n, a k) (∑' k, a k) := by
    refine convergesTo_tsum_of_halving_majorant (K₀ := K₀) (g := fun k => |a k|)
      (fun k => le_rfl) (fun k hk => ?_)
    have hstep : a (k + 1) = a k * (w * r ^ (2 * (k + 1))) := by
      simp only [ha]
      rw [show ((k + 1 : ℕ) : ℤ) = ((k + 1 : ℕ) : ℤ) from rfl, hpos, hpos]
      rw [show (k + 1) * (k + 1 + 1) = k * (k + 1) + 2 * (k + 1) by ring, pow_add, pow_succ]
      ring
    try simp only
    rw [hstep, abs_mul, abs_mul, abs_of_pos (pow_pos hr0 _)]
    have := hsmall k hk
    have hw' : |w| * r ^ (2 * (k + 1)) ≤ 1 / 2 := by
      have : 0 ≤ |w|⁻¹ * r ^ (2 * (k + 1)) := by positivity
      nlinarith
    nlinarith [abs_nonneg (a k)]
  have hB : ConvergesTo (fun n => ∑ k ∈ Finset.range n, b k) (∑' k, b k) := by
    refine convergesTo_tsum_of_halving_majorant (K₀ := K₀) (g := fun k => |b k|)
      (fun k => le_rfl) (fun k hk => ?_)
    have hstep : b (k + 1) = b k * (w⁻¹ * r ^ (2 * (k + 1))) := by
      simp only [hb]
      rw [show (((k + 1 : ℕ) : ℤ) + 1) = (((k + 1 : ℕ) : ℤ) + 1) from rfl]
      have e : -(((k + 1 : ℕ) : ℤ) + 1) = -((((k + 1 : ℕ)) : ℤ) + 1) := rfl
      rw [hneg, hneg]
      rw [show (k + 1 + 1) * (k + 1) = (k + 1) * k + 2 * (k + 1) by ring, pow_add,
        pow_succ (w⁻¹) (k + 1)]
      ring
    try simp only
    rw [hstep, abs_mul, abs_mul, abs_inv, abs_of_pos (pow_pos hr0 _)]
    have := hsmall k hk
    have hw' : |w|⁻¹ * r ^ (2 * (k + 1)) ≤ 1 / 2 := by
      have : 0 ≤ |w| * r ^ (2 * (k + 1)) := by positivity
      nlinarith
    nlinarith [abs_nonneg (b k)]
  -- sum of the two sides
  have hsumA : Summable a := by
    have := hA; exact (summable_qThetaTerm P w hP hw).comp_injective Nat.cast_injective
  have hsumB : Summable b := by
    refine (summable_qThetaTerm P w hP hw).comp_injective ?_
    intro i j h; simp only at h; omega
  have hT : qTheta P w = ∑' k, a k + ∑' k, b k := by
    simp only [qTheta, ha, hb]
    rw [tsum_of_nat_of_neg_add_one hsumA hsumB]
  rw [hT]
  have hA' := tendstoEps_of_convergesTo hA
  have hB' := tendstoEps_of_convergesTo hB
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N₁, h₁⟩ := hA' (ε / 2) (by positivity)
  obtain ⟨N₂, h₂⟩ := hB' (ε / 2) (by positivity)
  refine ⟨max N₁ N₂, fun n hn => ?_⟩
  have e1 := h₁ n (le_trans (le_max_left _ _) hn)
  have e2 := h₂ n (le_trans (le_max_right _ _) hn)
  rw [Finset.sum_add_distrib]
  calc |(∑ k ∈ Finset.range n, a k + ∑ k ∈ Finset.range n, b k) - (∑' k, a k + ∑' k, b k)|
      = |((∑ k ∈ Finset.range n, a k) - ∑' k, a k) + ((∑ k ∈ Finset.range n, b k) - ∑' k, b k)| := by
        ring_nf
    _ ≤ _ := abs_add_le _ _
    _ < ε / 2 + ε / 2 := add_lt_add e1 e2
    _ = ε := by ring

end QOU.Transcendental.QThetaLocatedCut
