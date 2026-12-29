import QOU.Transcendental.MathlibExt.KhesinClosed.NearPair.NearPairGaussSame

/-!
# Gauss's density for two almost straight curves near a closest pair of points

`NearPair` collects what is used of two short geodesics in a chart: the closest points are at the
times `0`, the curves are of class `C²` with bounds, the velocities at the closest points are almost
of the same length for a scalar product, and the difference of the curves satisfies a second order
estimate. Gauss's density is then bounded by the function `major`
(`NearPair.gauss_same`, `NearPair.gauss_other`).

Archimedean step: T2 NearPair.gauss_other
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open Set QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking
local infixl:74 " ⨯₃ " => crossProduct
variable {c K : ℝ} {S T : Set ℝ} {u u' u'' v v' v'' : ℝ → E3}

/-- Times with opposite signs. -/
theorem NearPair.gauss_other (h : NearPair c K (shortTime c K) S T u u' u'' v v' v'') (hc : 0 < c)
    (hc1 : c ≤ 1) (hK : 1 ≤ K) {σ τ : ℝ} (hσ : σ ∈ S) (hτ : τ ∈ T) (hst : σ * τ ≤ 0) :
    |gauss (u σ) (v τ) (u' σ) (v' τ)| ≤ 3 * (384 * K ^ 5) * (10 * slope c K) ^ 3 *
      major ‖u 0 - v 0‖ 1 σ τ := by
  obtain ⟨m1, m2, m3, m4, m5, m6⟩ := slope_spec hc hc1 hK
  obtain ⟨Q, hQ⟩ := h.straight
  set M := slope c K
  set δ := shortTime c K
  set d := ‖u 0 - v 0‖ with hd
  have hd0 : 0 < d := h.pos
  have hK0 : 0 < K := by linarith
  have s0 := abs_nonneg σ
  have t0 := abs_nonneg τ
  have sδ := h.smallS σ hσ
  have tδ := h.smallT τ hτ
  have s1 : |σ| ≤ 1 := sδ.trans (m5.trans (by norm_num))
  obtain ⟨f1, f2⟩ := taylor_le h.convS h.du h.du' h.bu' hσ h.zeroS
  obtain ⟨g1, g2⟩ := taylor_le h.convT h.dv h.dv' h.bv' hτ h.zeroT
  replace f2 := f2 0 right_mem_uIcc
  replace g2 := g2 0 right_mem_uIcc
  rw [sub_zero] at f1 g1 f2 g2
  have er : ‖u σ - v τ - (u 0 - v 0 + (σ • u' 0 - τ • v' 0))‖ ≤ K * (σ ^ 2 + τ ^ 2) := by
    rw [show u σ - v τ - (u 0 - v 0 + (σ • u' 0 - τ • v' 0)) =
      (u σ - u 0 - σ • u' 0) - (v τ - v 0 - τ • v' 0) by abel]
    calc _ ≤ K * σ ^ 2 + K * τ ^ 2 := (norm_sub_le _ _).trans (add_le_add f2 g2)
      _ = _ := by ring
  have X := other_side hQ hc hc1 hK (zero_le_one.trans m1) m2 hd0.le hst
  have low : d + (|σ| + |τ|) ≤ 10 * M * ‖u σ - v τ‖ := by
    refine closest_lower m1 X rfl (h.closest σ hσ τ hτ) (by positivity) (er.trans ?_) m3
    rw [← sq_abs σ, ← sq_abs τ]
    calc K * (|σ| ^ 2 + |τ| ^ 2) ≤ K * (δ * |σ| + δ * |τ|) := by rw [pow_two, pow_two]; gcongr
      _ = δ * K * (|σ| + |τ|) := by ring
      _ ≤ δ * (3 * K) * (d + (|σ| + |τ|)) :=
          mul_le_mul (by gcongr; linarith) (by linarith) (by positivity) (by positivity)
  have num := det_other (ρ := |σ| + |τ|) hK (by linarith) (by linarith) (er.trans (by
      gcongr; rw [← sq_abs σ, ← sq_abs τ]; nlinarith)) (f1.trans (by gcongr; linarith))
    (g1.trans (by gcongr; linarith)) (h.bu 0 h.zeroS) (h.bv 0 h.zeroT) (h.bu σ hσ) (h.bv τ hτ)
  refine (abs_gauss_le_det _ _ _ _).trans (div_le_major hd0 zero_le_one rfl rfl s1 (by positivity)
    (by positivity) (num.trans ?_) (by linarith))
  have k3 : K ^ 3 ≤ K ^ 5 := pow_le_pow_right₀ hK (by norm_num)
  calc _ ≤ 36 * K ^ 3 * (2 * (d * 1 + |σ| * (d + 1) * (d + 1 * |σ|) + |τ| * (d + 1 * |σ|) +
        |τ| ^ 2 * (d + 1) + |τ| ^ 3)) := by
        gcongr
        have p1 : 0 ≤ |σ| * d := by positivity
        have p2 : 0 ≤ |σ| * d * d := by positivity
        have p3 : 0 ≤ |σ| * d * |σ| := by positivity
        have p4 : 0 ≤ |τ| * d := by positivity
        have p5 : 0 ≤ |τ| ^ 2 * d := by positivity
        have p6 : 0 ≤ |τ| ^ 3 := by positivity
        have p7 := sq_nonneg |σ|
        have p8 := sq_nonneg |τ|
        nlinarith
    _ = 72 * K ^ 3 * (d * 1 + |σ| * (d + 1) * (d + 1 * |σ|) + |τ| * (d + 1 * |σ|) +
        |τ| ^ 2 * (d + 1) + |τ| ^ 3) := by ring
    _ ≤ _ := by gcongr; norm_num

end MathlibExt.KhesinClosed
