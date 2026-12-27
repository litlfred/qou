import QOU.Transcendental.MathlibExt.KhesinClosed.ClosestLower.OtherSide

/-!
# Two almost straight curves near a closest pair of points

Let `p` and `q` be two vectors of almost the same length for a scalar product `Q`, with
`Q p q ≥ 0`. The length of `σ p - τ q` bounds the difference of the times, and the smaller time
multiplied by `|p - q|` (`same_side`, `other_side`). A point at which the distance is smallest turns
this into a lower bound for the distance of two curves with these velocities (`closest_lower`).

Archimedean step: T2 closest_lower
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {Q : E →ₗ[ℝ] E →ₗ[ℝ] ℝ} {c K M d : ℝ} {p q : E}

omit [NormedSpace ℝ E] in
/-- A lower bound for a vector `w` close to `z + w₀`, if `|z| = d ≤ |w|`. -/
theorem closest_lower {X C δ : ℝ} {w w₀ z : E} (hM : 1 ≤ M) (hX : X ≤ M * (‖w₀‖ + d))
    (hz : ‖z‖ = d) (hw : d ≤ ‖w‖) (hX0 : 0 ≤ X)
    (he : ‖w - (z + w₀)‖ ≤ δ * C * (d + X)) (hδ : 2 * (δ * C * M) ≤ 1) :
    d + X ≤ (10 * M) * ‖w‖ := by
  have h1 : ‖w₀‖ ≤ ‖w‖ + ‖z‖ + ‖w - (z + w₀)‖ := by
    calc ‖w₀‖ = ‖w - z - (w - (z + w₀))‖ := by congr 1; abel
      _ ≤ _ := (norm_sub_le _ _).trans (by gcongr; exact norm_sub_le _ _)
  have hd : 0 ≤ d := hz ▸ norm_nonneg _
  have h2 : X ≤ M * (‖w‖ + 2 * d) + (δ * C * M) * (d + X) := by
    calc X ≤ M * (‖w₀‖ + d) := hX
      _ ≤ M * (‖w‖ + d + δ * C * (d + X) + d) := by gcongr; linarith
      _ = _ := by ring
  have h3 : (δ * C * M) * (d + X) ≤ 1 / 2 * (d + X) := by gcongr; linarith
  have h4 : M * (‖w‖ + 2 * d) ≤ M * (3 * ‖w‖) := by gcongr; linarith
  nlinarith [norm_nonneg w]

end MathlibExt.KhesinClosed
