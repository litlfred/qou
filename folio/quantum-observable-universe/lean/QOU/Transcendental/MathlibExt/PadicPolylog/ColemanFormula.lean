/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.HasMomentSeriesSubSeries
import QOU.Transcendental.MathlibExt.PadicPolylog.HasSumOfEqOnDisc

/-!
# Coleman's formula

Archimedean step: T3 `IsColemanPolylog.hasMoment`

Coleman's `p`-adic polylogarithm enters by its two defining properties (`IsColemanPolylog`). They
determine `Li_n(z) - Li_n(z^p) / p^n`: it is the integral of `x^{-n}` over `ℤ_p^×` against the
measure `μ_z(a + p^m ℤ_p) = z^a / (1 - z^{p^m})`. The values may lie in any complete ultrametric
normed commutative `ℚ_p`-algebra. That a function with the two properties exists is
`exists_isColemanPolylog`.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]
variable [IsUltrametricDist R] [CompleteSpace R]

/-- Coleman's `p`-adic polylogarithm `Li_n`, on the closed unit disc without the residue disc of
`1`, by its two defining properties: it is `∑ z^k / k^n` on the open unit disc, and
`Li_n(z) - Li_n(z^p) / p^n` is a convergent power series in `u = 1 / (1 - z)`. -/
structure IsColemanPolylog (p : ℕ) [Fact p.Prime] {R : Type*} [NormedCommRing R]
    [NormedAlgebra ℚ_[p] R] (n : ℕ) (Li : R → R) : Prop where
  series : ∀ z : R, ‖z‖ < 1 → HasSum
    (fun k : ℕ => algebraMap ℚ_[p] R (((k + 1 : ℕ) : ℚ_[p]) ^ n)⁻¹ * z ^ (k + 1)) (Li z)
  rigid : ∃ c : ℕ → R, Tendsto c atTop (𝓝 0) ∧ ∀ z u : R, ‖z‖ ≤ 1 → ‖u‖ ≤ 1 → u * (1 - z) = 1 →
    HasSum (fun j => c j * u ^ j) (Li z - algebraMap ℚ_[p] R ((p : ℚ_[p]) ^ n)⁻¹ * Li (z ^ p))

/-- **Coleman's formula**: `Li_n(z) - Li_n(z^p) / p^n = ∫_{ℤ_p^×} x^{-n} dμ_z(x)`. -/
theorem IsColemanPolylog.hasMoment {n : ℕ} {Li : R → R} (hLi : IsColemanPolylog p n Li)
    {z u : R} (hz : ‖z‖ ≤ 1) (hu : ‖u‖ ≤ 1) (h : u * (1 - z) = 1) :
    HasMoment (invPow p n) z u
      (Li z - algebraMap ℚ_[p] R ((p : ℚ_[p]) ^ n)⁻¹ * Li (z ^ p)) := by
  obtain ⟨c, hc, hc'⟩ := hLi.rigid
  obtain ⟨m, hm⟩ := exists_hasMoment (R := R) (invPow p n) hz hu
  have e := (hc' z u hz hu h).unique
    (hasSum_of_eq_on_disc (p := p) _ hc (fun w v hw hv hwv m' hm' => ?_) hz hu h hm)
  · rw [e]; exact hm
  have hwp : ‖w ^ p‖ < 1 := lt_of_le_of_lt (_root_.norm_pow_le w p)
    (pow_lt_one₀ (norm_nonneg _) hw hp.out.ne_zero)
  have := hasMoment_series_sub_series hw hv hwv (hLi.series w hw) (hLi.series _ hwp)
  rw [HasSum.unique hm' this]
  exact hc' w v hw.le hv hwv

end MathlibExt.PadicPolylog
