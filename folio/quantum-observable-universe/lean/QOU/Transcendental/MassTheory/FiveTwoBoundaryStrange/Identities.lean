import QOU.Transcendental.MassTheory.FiveTwoInnerRecurrence.InnerFRec
import QOU.Transcendental.MassTheory.FiveTwoInnerRecurrence.QPochZEndpoint
import QOU.BraidsAndKnots.StrangeFineRootOfUnity

/-!
# `FiveTwoBoundaryStrange`, step 1 of 2: the boundary values are strange sums

`F(ζ) = (Σ_{n<N} (ζ;ζ)_n)/N²`, Kontsevich's strange function over `N²`, and
`|F(1)| = |Σ_{n<N} (ζ;ζ)_n²|/N²`, at `ζ = e^{2πi/N}`. The algebra is in
`QOU.BraidsAndKnots.StrangeFineRootOfUnity` (`inner_at_zeta`, `inner_at_one`, from the
BOPR identity and the reflection `a_j b_{N−1−j} = a_{N−1}`). This module only realises it
at `ζ = e^{2πi/N}`: `|ζ| = 1`, so `conj ζ = ζ⁻¹` and `(ζ⁻¹;ζ⁻¹)_m = conj (ζ;ζ)_m`.

Archimedean step: T1 innerF_boundary_strange
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-- **Boundary values of the 5₂ inner sum.** At `ζ = e^{2πi/N}`,
`F(ζ) = (Σ_{n<N} (ζ;ζ)_n)/N²` and `|F(1)| = |Σ_{n<N} (ζ;ζ)_n²|/N²`. -/
theorem innerF_boundary_strange {N : ℕ} (hN : N ≠ 0) :
    innerF N (zetaN N) = (∑ n ∈ Finset.range N, qPochZ N n) / (N : ℂ) ^ 2 ∧
      ‖innerF N 1‖ = ‖∑ n ∈ Finset.range N, qPochZ N n ^ 2‖ / (N : ℝ) ^ 2 := by
  set z := zetaN N with hz
  have hzN : z ^ N = 1 := zetaN_pow_N hN
  have hz0 : z ≠ 0 := by
    intro h; rw [h, zero_pow hN] at hzN; exact zero_ne_one hzN
  have hzt : z * z⁻¹ = 1 := mul_inv_cancel₀ hz0
  -- `qPochZ` is `apoch` (an `Icc 1 n` product reindexed to `range n`)
  have hq : ∀ n, qPochZ N n = StrangeFine.apoch z n := by
    intro n; unfold qPochZ StrangeFine.apoch
    induction n with
    | zero => simp
    | succ n ih => rw [Finset.prod_Icc_succ_top (by omega), Finset.prod_range_succ, ih]
  have hA : StrangeFine.apoch z (N - 1) = (N : ℂ) := by rw [← hq]; exact qPochZ_endpoint hN
  have hNK : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have hNpos : 0 < N := Nat.pos_of_ne_zero hN
  -- `|z| = 1`, so `conj z = z⁻¹`
  have hnorm : ‖z‖ = 1 := by
    have h := congrArg norm hzN
    rw [norm_pow, norm_one] at h
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) hN).1 h
  have hconj : (starRingEnd ℂ) z = z⁻¹ := by
    rw [Complex.inv_def, Complex.normSq_eq_norm_sq, hnorm]; simp
  have hb : ∀ m, StrangeFine.apoch z⁻¹ m = (starRingEnd ℂ) (StrangeFine.apoch z m) := by
    intro m; unfold StrangeFine.apoch
    rw [map_prod]
    refine Finset.prod_congr rfl (fun j _ => ?_)
    rw [map_sub, map_one, map_pow, hconj, inv_pow]
  -- `c_j = 1/a_j` inverts `a_j` on `j < N`
  set c : ℕ → ℂ := fun j => 1 / StrangeFine.apoch z j with hcdef
  have hc : ∀ j < N, c j * StrangeFine.apoch z j = 1 := by
    intro j hj
    have h0 : StrangeFine.apoch z j ≠ 0 := by rw [← hq]; exact qPochZ_ne_zero hj
    simp only [hcdef]; field_simp
  have hN2 : (N : ℂ) ^ 2 ≠ 0 := pow_ne_zero _ hNK
  refine ⟨?_, ?_⟩
  · unfold innerF
    simp_rw [hq]
    rw [eq_div_iff hN2, mul_comm, ← StrangeFine.inner_at_zeta z z⁻¹ N hNpos hzt hzN hA c hc]
    congr 1
    refine Finset.sum_congr rfl (fun j _ => ?_)
    simp only [hcdef]; ring
  · have hF : innerF N 1 = (∑ m ∈ Finset.range N, StrangeFine.apoch z⁻¹ m ^ 2) / (N : ℂ) ^ 2 := by
      unfold innerF
      simp_rw [hq]
      rw [eq_div_iff hN2, mul_comm, ← StrangeFine.inner_at_one z z⁻¹ N hzt hzN hA c hc]
      congr 1
      refine Finset.sum_congr rfl (fun j _ => ?_)
      simp only [hcdef]; ring
    rw [hF, norm_div, norm_pow, Complex.norm_natCast]
    congr 1
    simp_rw [hb, hq, ← map_pow, ← map_sum, Complex.norm_conj]

end QOU.Knot.FiveTwoHorn
