import QOU.Transcendental.Confinement.SU3WilsonAreaLaw
import Mathlib.Analysis.Complex.ExponentialBounds

set_option autoImplicit false

/-!
# The area law for `SU(3)` lattice gauge theory for `0 ≤ β ≤ 1/12`

The condition `exp (3β/2) ≤ 57/50` of `su3_wilson_area_law_exp` holds for `β ≤ 1/12`, because
`exp 1 ≤ (57/50) ^ 8`.

Archimedean step: T2 `su3_wilson_area_law`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Finset
open QOU.StandardModel.CubicalMinimalSurface QOU.StandardModel.CubicalAreaLawVolumeUniform
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- **Area law for `SU(3)` in four dimensions**, for `0 ≤ β ≤ 1/12`. -/
theorem su3_wilson_area_law (h3 : Module.finrank ℂ V = 3) {T : Type*}
    [AddCommGroup T] [DecidableEq T] (ε : Fin 2 → T)
    {Λ : Finset (Plaq T (Fin 2))} (hΛ : Ordered Λ) (Rt Rx : ℕ) {β : ℝ} (h0 : 0 ≤ β)
    (h1 : β ≤ 1 / 12) :
    |linkIntegral (Edge T (Fin 2)) (SU V) ((∏ q : Λ, ofHol (wilson V β) (pword ε q.1)) *
        ofHol (reTr V) (rword T (Fin 2) Rt Rx))| ≤
      3 * (2 ^ (2 * (Rt + Rx)) * (50 / 7 * (Real.exp (3 * β / 2) - 1)) ^ (Rt * Rx)) *
        linkIntegral (Edge T (Fin 2)) (SU V) (∏ q : Λ, ofHol (wilson V β) (pword ε q.1)) := by
  have h8 : Real.exp (1 / 8) ^ 8 ≤ (57 / 50 : ℝ) ^ 8 := by
    rw [← Real.exp_nat_mul]
    have : ((8 : ℕ) : ℝ) * (1 / 8) = 1 := by norm_num
    rw [this]
    exact Real.exp_one_lt_d9.le.trans (by norm_num)
  exact su3_wilson_area_law_exp h3 ε hΛ Rt Rx h0 ((Real.exp_le_exp.2 (by linarith)).trans
    (le_of_pow_le_pow_left₀ (by norm_num) (by norm_num) h8))

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
