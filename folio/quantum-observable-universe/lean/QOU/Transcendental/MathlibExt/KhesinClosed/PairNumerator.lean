import QOU.Transcendental.MathlibExt.KhesinClosed.PairNumerator.DetSame

/-!
# The volume spanned by the difference of two curves and their velocities

Upper bounds for `det (u - v, u', v')` for two curves with velocities close to `p` and `q`, near a
closest pair of points. For times with the same sign (`det_same`) the bound uses the cross product
of the difference `y` at equal times with its derivative, which is small as well (`cross_growth`).

Archimedean step: T2 det_other
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open QOU.FluidDynamics.KhesinHelicityR3
local infixl:74 " ⨯₃ " => crossProduct

/-- Times with opposite signs: `w = z + σ p - τ q + O(ρ²)`, `u' = p + O(ρ)` and `v' = q + O(ρ)`. -/
theorem det_other {w z p q u' v' : E3} {σ τ K ρ : ℝ} (hK : 1 ≤ K) (hσ : |σ| ≤ ρ) (hτ : |τ| ≤ ρ)
    (h1 : ‖w - (z + (σ • p - τ • q))‖ ≤ K * ρ ^ 2) (h2 : ‖u' - p‖ ≤ K * ρ) (h3 : ‖v' - q‖ ≤ K * ρ)
    (hp : ‖p‖ ≤ K) (hq : ‖q‖ ≤ K) (hu : ‖u'‖ ≤ K) (hv : ‖v'‖ ≤ K) :
    |det3 w u' v'| ≤ 36 * K ^ 3 * (‖z‖ + ρ ^ 2) := by
  set e := w - (z + (σ • p - τ • q)) with he
  set f := u' - p with hf
  set g := v' - q with hg
  have hρ : 0 ≤ ρ := (abs_nonneg _).trans hσ
  have ex : det3 w u' v' = det3 z u' v' + σ * det3 p f v' - τ * det3 q u' g + det3 e u' v' := by
    have a1 : w = z + (σ • (u' - f) - τ • (v' - g)) + e := by rw [he, hf, hg]; abel_nf
    have a2 : p = u' - f := by rw [hf]; abel
    have a3 : q = v' - g := by rw [hg]; abel
    rw [a1, a2, a3]
    simp only [det3_expand, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
    ring
  have hK0 : 0 ≤ K := by linarith
  have hKK' : K ^ 2 ≤ K ^ 3 := by nlinarith [mul_nonneg hK0 hK0]
  have b1 : |det3 z u' v'| ≤ 36 * K ^ 3 * ‖z‖ := by
    calc _ ≤ 6 * (‖z‖ * K * K) := (abs_det3_le' _ _ _).trans (by gcongr)
      _ = 6 * K ^ 2 * ‖z‖ := by ring
      _ ≤ _ := by gcongr; norm_num
  have b2 : |σ * det3 p f v'| ≤ 6 * K ^ 3 * ρ ^ 2 := by
    rw [abs_mul]
    calc _ ≤ ρ * (6 * (K * (K * ρ) * K)) := by gcongr; exact (abs_det3_le' _ _ _).trans (by gcongr)
      _ = _ := by ring
  have b3 : |τ * det3 q u' g| ≤ 6 * K ^ 3 * ρ ^ 2 := by
    rw [abs_mul]
    calc _ ≤ ρ * (6 * (K * K * (K * ρ))) := by gcongr; exact (abs_det3_le' _ _ _).trans (by gcongr)
      _ = _ := by ring
  have b4 : |det3 e u' v'| ≤ 6 * K ^ 3 * ρ ^ 2 := by
    calc _ ≤ 6 * (K * ρ ^ 2 * K * K) := (abs_det3_le' _ _ _).trans (by gcongr)
      _ = _ := by ring
  rw [ex]
  have := abs_add_le (det3 z u' v' + σ * det3 p f v' - τ * det3 q u' g) (det3 e u' v')
  have := abs_sub (det3 z u' v' + σ * det3 p f v') (τ * det3 q u' g)
  have := abs_add_le (det3 z u' v') (σ * det3 p f v')
  have : 0 ≤ K ^ 3 * ρ ^ 2 := by positivity
  linarith

end MathlibExt.KhesinClosed
