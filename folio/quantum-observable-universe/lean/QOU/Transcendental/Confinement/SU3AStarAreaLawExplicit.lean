import QOU.Transcendental.Confinement.SU3AStarAreaLaw
import Mathlib.Analysis.Complex.ExponentialBounds

set_option autoImplicit false

/-!
# The area law for `SU(3)` on the lattice `A₄*` for `0 ≤ β ≤ 1/18`

The condition `exp (3β/2) ≤ 109/100` of `su3_astar_area_law_exp` holds for `β ≤ 1/18`, because
`exp 1 < (109/100) ^ 12`. The factor per plaquette is then less than `1`.

Archimedean step: T2 `su3_astar_area_law`
-/

namespace QOU.Transcendental.Confinement.SU3AStarAreaLaw

open Finset
open QOU.StandardModel.AStarAreaLaw
open QOU.Transcendental.Confinement.CompactGaugeHaarModel
open QOU.Transcendental.Confinement.SU3WilsonAreaLaw

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- **Area law for `SU(3)` on `A₄*`**, for `0 ≤ β ≤ 1/18`, with a factor per plaquette that is less
than `1`. -/
theorem su3_astar_area_law (h3 : Module.finrank ℂ V = 3) {Λ : Finset (Cell (Fin 4 → ℤ))}
    (hΛ : Ordered Λ) (Rt Rx : ℕ) {β : ℝ} (h0 : 0 ≤ β) (h1 : β ≤ 1 / 18) :
    100 / 9 * (Real.exp (3 * β / 2) - 1) < 1 ∧
    |linkIntegral (Link (Fin 4 → ℤ)) (SU V) ((∏ q : Λ, ofHol (wilson V β) (pword astarStep q.1)) *
        ofHol (reTr V) (loopWord astarStep Rt Rx))| ≤
      3 * (2 ^ (2 * (Rt + Rx)) * (100 / 9 * (Real.exp (3 * β / 2) - 1)) ^ (Rt * Rx)) *
        linkIntegral (Link (Fin 4 → ℤ)) (SU V)
          (∏ q : Λ, ofHol (wilson V β) (pword astarStep q.1)) := by
  have h12 : Real.exp (1 / 12) ^ 12 < (109 / 100 : ℝ) ^ 12 := by
    rw [← Real.exp_nat_mul]
    have : ((12 : ℕ) : ℝ) * (1 / 12) = 1 := by norm_num
    rw [this]
    exact Real.exp_one_lt_d9.trans (by norm_num)
  have hlt : Real.exp (3 * β / 2) < 109 / 100 :=
    (Real.exp_le_exp.2 (by linarith)).trans_lt (lt_of_pow_lt_pow_left₀ 12 (by norm_num) h12)
  exact ⟨by linarith, su3_astar_area_law_exp h3 astarShadow astarStep_ne_zero hΛ Rt Rx h0 hlt.le⟩

end QOU.Transcendental.Confinement.SU3AStarAreaLaw
