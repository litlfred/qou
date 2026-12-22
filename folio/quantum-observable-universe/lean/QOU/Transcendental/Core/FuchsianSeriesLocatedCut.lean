import QOU.Transcendental.Core.NormedGeometricMajorantLocatedCut
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.KzHasDerivAt
import QOU.Transcendental.BraidsAndKnots.KZComplex

/-!
# The Fuchsian / KZ local series `H(t) = Σ t^k H_k` (real and complex variable) as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
Suppose `H` has radius at least `r` in the `BoundedOn` form, which is what
`bounded_weighted` produces. For `|t| < r`, put `s = (|t| + r)/2`. Then
`‖H_k‖ s^k ≤ D`, so `‖t^k H_k‖ ≤ D·(|t|/s)^k` with `|t|/s < 1`. The same holds for a complex
`z` with `‖z‖ < r`. By `NormedGeometricMajorantLocatedCut`, the norm of the partial-sum
error is then a located cut converging to `0`, for both `series` (over a real Banach
algebra) and `cseries` (over a complex one).

Archimedean step: T2 fuchsianSeries_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.FuchsianSeriesLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.NormedGeometricMajorantLocatedCut
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex

/-- **The real and complex Fuchsian local series are located**: inside the radius, the norm
of the partial-sum error is a located cut converging to `0` at a geometric rate. -/
theorem fuchsianSeries_convergesTo
    {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]
    {S : Type*} [NormedRing S] [NormedAlgebra ℂ S] [CompleteSpace S]
    {H : ℕ → R} {K : ℕ → S} {r ρ : ℝ} (hH : BoundedOn H r) (hK : BoundedOn K ρ)
    {t : ℝ} (ht : |t| < r) {z : ℂ} (hz : ‖z‖ < ρ) :
    ConvergesTo (fun n => ‖(∑ k ∈ Finset.range n, t ^ k • H k) - series H t‖) 0 ∧
    ConvergesTo (fun n => ‖(∑ k ∈ Finset.range n, z ^ k • K k) - cseries K z‖) 0 := by
  constructor
  · set s := (|t| + r) / 2 with hsdef
    have hs0 : 0 < s := by have := abs_nonneg t; rw [hsdef]; linarith
    obtain ⟨D, hD⟩ := hH s hs0 (by rw [hsdef]; linarith)
    have hq0 : 0 ≤ |t| / s := div_nonneg (abs_nonneg t) hs0.le
    have hq1 : |t| / s < 1 := (div_lt_one hs0).2 (by rw [hsdef]; linarith)
    clear_value s
    exact (convergesTo_norm_sub_tsum_of_geometric_majorant (f := fun k => t ^ k • H k)
      (C := D) hq0 hq1 fun k => by
        have hsk : 0 < s ^ k := pow_pos hs0 k
        calc ‖t ^ k • H k‖ = (‖H k‖ * s ^ k) * (|t| / s) ^ k := by
              rw [norm_smul, norm_pow, Real.norm_eq_abs, div_pow]; field_simp
          _ ≤ D * (|t| / s) ^ k := by gcongr; exact hD k).1
  · set s := (‖z‖ + ρ) / 2 with hsdef
    have hs0 : 0 < s := by have := norm_nonneg z; rw [hsdef]; linarith
    obtain ⟨D, hD⟩ := hK s hs0 (by rw [hsdef]; linarith)
    have hq0 : 0 ≤ ‖z‖ / s := div_nonneg (norm_nonneg z) hs0.le
    have hq1 : ‖z‖ / s < 1 := (div_lt_one hs0).2 (by rw [hsdef]; linarith)
    clear_value s
    exact (convergesTo_norm_sub_tsum_of_geometric_majorant (f := fun k => z ^ k • K k)
      (C := D) hq0 hq1 fun k => by
        have hsk : 0 < s ^ k := pow_pos hs0 k
        calc ‖z ^ k • K k‖ = (‖K k‖ * s ^ k) * (‖z‖ / s) ^ k := by
              rw [norm_smul, norm_pow, div_pow]; field_simp
          _ ≤ D * (‖z‖ / s) ^ k := by gcongr; exact hD k).1

end QOU.Transcendental.FuchsianSeriesLocatedCut
