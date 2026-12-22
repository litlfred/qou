import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.HasDerivAtCassonRivinVolumeLine
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity

/-!
# `RivinAffineSliceStrictConcavity`, step 12 of 17: `deriv2_cassonRivinVolume_line_neg`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deriv2_cassonRivinVolume_line_neg
-/

set_option autoImplicit false

namespace QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

open Real Set QOU.MathlibExt QOU.Knot.Rivin
open scoped BigOperators

/-- **Second Derivative of `cassonRivinVolume` Along Any Nonzero Tangent Vector is `-∑ cotQuadratic < 0`:**
Connects `RivinConcavity.hasDerivAt_neg_log_two_sin` (`Λ'' = -cot`) directly to `cot_quadratic_pos`
across all `n` coupled tetrahedra. -/
theorem deriv2_cassonRivinVolume_line_neg {n : ℕ} {θ v : Fin n → Fin 3 → ℝ}
    (hsum : ∀ i : Fin n, θ i 0 + θ i 1 + θ i 2 = Real.pi)
    (htan : ∀ i : Fin n, v i 0 + v i 1 + v i 2 = 0)
    (hv_ne : v ≠ 0) {t : ℝ}
    (ht : ∀ i : Fin n, t ∈ tetLineDomain (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2)) :
    deriv^[2] (fun s : ℝ => cassonRivinVolume (θ + s • v)) t < 0 := by
  have hopen_i : ∀ i : Fin n,
      IsOpen (tetLineDomain (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2)) := by
    intro i
    have heq : tetLineDomain (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2) =
        (fun s : ℝ => θ i 0 + s * v i 0) ⁻¹' Ioi 0 ∩
          ((fun s : ℝ => θ i 1 + s * v i 1) ⁻¹' Ioi 0 ∩
            (fun s : ℝ => θ i 2 + s * v i 2) ⁻¹' Ioi 0) := by
      ext s; simp [tetLineDomain]
    rw [heq]
    exact (isOpen_Ioi.preimage (by fun_prop)).inter
      ((isOpen_Ioi.preimage (by fun_prop)).inter (isOpen_Ioi.preimage (by fun_prop)))
  have hnhds : (⋂ i : Fin n, tetLineDomain (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2)) ∈
      nhds t :=
    (isOpen_iInter_of_finite hopen_i).mem_nhds (Set.mem_iInter.mpr ht)
  have hev : deriv (fun s : ℝ => cassonRivinVolume (θ + s • v)) =ᶠ[nhds t]
      fun s : ℝ => ∑ i : Fin n,
        (-Real.log (2 * Real.sin (θ i 0 + s * v i 0)) * v i 0 +
         -Real.log (2 * Real.sin (θ i 1 + s * v i 1)) * v i 1 +
         -Real.log (2 * Real.sin (θ i 2 + s * v i 2)) * v i 2) := by
    filter_upwards [hnhds] with s hs
    exact (hasDerivAt_cassonRivinVolume_line hsum htan (Set.mem_iInter.mp hs)).deriv
  have hd_each : ∀ i : Fin n,
      HasDerivAt
        (fun s : ℝ =>
          -Real.log (2 * Real.sin (θ i 0 + s * v i 0)) * v i 0 +
          -Real.log (2 * Real.sin (θ i 1 + s * v i 1)) * v i 1 +
          -Real.log (2 * Real.sin (θ i 2 + s * v i 2)) * v i 2)
        (-cotQuadratic (θ i 0 + t * v i 0) (θ i 1 + t * v i 1) (θ i 2 + t * v i 2)
          (v i 0) (v i 1) (v i 2)) t := by
    intro i
    obtain ⟨h1, h2, h3⟩ := ht i
    have hs_i := tetLine_sum (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2) t (hsum i) (htan i)
    have b1 : θ i 0 + t * v i 0 < Real.pi := by linarith
    have b2 : θ i 1 + t * v i 1 < Real.pi := by linarith
    have b3 : θ i 2 + t * v i 2 < Real.pi := by linarith
    have i1 : HasDerivAt (fun s : ℝ => θ i 0 + s * v i 0) (v i 0) t := by
      simpa using ((hasDerivAt_id t).mul_const (v i 0)).const_add (θ i 0)
    have i2 : HasDerivAt (fun s : ℝ => θ i 1 + s * v i 1) (v i 1) t := by
      simpa using ((hasDerivAt_id t).mul_const (v i 1)).const_add (θ i 1)
    have i3 : HasDerivAt (fun s : ℝ => θ i 2 + s * v i 2) (v i 2) t := by
      simpa using ((hasDerivAt_id t).mul_const (v i 2)).const_add (θ i 2)
    have d1 := ((hasDerivAt_neg_log_two_sin h1 b1).comp t i1).mul_const (v i 0)
    have d2 := ((hasDerivAt_neg_log_two_sin h2 b2).comp t i2).mul_const (v i 1)
    have d3 := ((hasDerivAt_neg_log_two_sin h3 b3).comp t i3).mul_const (v i 2)
    have hd_raw := (d1.add d2).add d3
    have hval :
        -(Real.cos (θ i 0 + t * v i 0) / Real.sin (θ i 0 + t * v i 0)) * v i 0 * v i 0 +
        -(Real.cos (θ i 1 + t * v i 1) / Real.sin (θ i 1 + t * v i 1)) * v i 1 * v i 1 +
        -(Real.cos (θ i 2 + t * v i 2) / Real.sin (θ i 2 + t * v i 2)) * v i 2 * v i 2 =
        -cotQuadratic (θ i 0 + t * v i 0) (θ i 1 + t * v i 1) (θ i 2 + t * v i 2)
          (v i 0) (v i 1) (v i 2) := by
      unfold cotQuadratic; ring
    rwa [hval] at hd_raw
  have hd2 : HasDerivAt (deriv (fun s : ℝ => cassonRivinVolume (θ + s • v)))
      (∑ i : Fin n, -cotQuadratic (θ i 0 + t * v i 0) (θ i 1 + t * v i 1) (θ i 2 + t * v i 2)
        (v i 0) (v i 1) (v i 2)) t := by
    have hsum_d : HasDerivAt
        (fun s : ℝ => ∑ i : Fin n,
          (-Real.log (2 * Real.sin (θ i 0 + s * v i 0)) * v i 0 +
           -Real.log (2 * Real.sin (θ i 1 + s * v i 1)) * v i 1 +
           -Real.log (2 * Real.sin (θ i 2 + s * v i 2)) * v i 2))
        (∑ i : Fin n, -cotQuadratic (θ i 0 + t * v i 0) (θ i 1 + t * v i 1) (θ i 2 + t * v i 2)
          (v i 0) (v i 1) (v i 2)) t := by
      have hfn_eq :
          (fun s : ℝ => ∑ i : Fin n,
            (-Real.log (2 * Real.sin (θ i 0 + s * v i 0)) * v i 0 +
             -Real.log (2 * Real.sin (θ i 1 + s * v i 1)) * v i 1 +
             -Real.log (2 * Real.sin (θ i 2 + s * v i 2)) * v i 2)) =
          ∑ i : Fin n, fun s : ℝ =>
            -Real.log (2 * Real.sin (θ i 0 + s * v i 0)) * v i 0 +
            -Real.log (2 * Real.sin (θ i 1 + s * v i 1)) * v i 1 +
            -Real.log (2 * Real.sin (θ i 2 + s * v i 2)) * v i 2 := by
        ext s; simp
      rw [hfn_eq]
      exact HasDerivAt.sum fun i _ => hd_each i
    exact hsum_d.congr_of_eventuallyEq hev
  rw [Function.iterate_succ, Function.iterate_one, Function.comp_apply, hd2.deriv,
    Finset.sum_neg_distrib]
  obtain ⟨i₀, hi₀⟩ : ∃ i₀ : Fin n, v i₀ ≠ 0 := Function.ne_iff.mp hv_ne
  have hpos_sum : 0 < ∑ i : Fin n,
      cotQuadratic (θ i 0 + t * v i 0) (θ i 1 + t * v i 1) (θ i 2 + t * v i 2)
        (v i 0) (v i 1) (v i 2) := by
    refine Finset.sum_pos' (fun i _ => ?_) ⟨i₀, Finset.mem_univ i₀, ?_⟩
    · by_cases hvi : v i = 0
      · have hv0 : v i 0 = 0 := congrFun hvi 0
        have hv1 : v i 1 = 0 := congrFun hvi 1
        have hv2 : v i 2 = 0 := congrFun hvi 2
        unfold cotQuadratic
        rw [hv0, hv1, hv2]
        norm_num
      · obtain ⟨h1, h2, h3⟩ := ht i
        have hs_i := tetLine_sum (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2) t (hsum i) (htan i)
        exact (cot_quadratic_pos h1 h2 h3 hs_i (htan i)
          (not_both_zero_of_sum_zero_ne_zero (htan i) hvi)).le
    · obtain ⟨h1, h2, h3⟩ := ht i₀
      have hs_i := tetLine_sum (θ i₀ 0) (θ i₀ 1) (θ i₀ 2) (v i₀ 0) (v i₀ 1) (v i₀ 2) t
        (hsum i₀) (htan i₀)
      exact cot_quadratic_pos h1 h2 h3 hs_i (htan i₀)
        (not_both_zero_of_sum_zero_ne_zero (htan i₀) hi₀)
  linarith

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
