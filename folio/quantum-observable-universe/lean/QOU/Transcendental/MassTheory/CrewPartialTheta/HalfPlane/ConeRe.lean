import QOU.Transcendental.MassTheory.CrewPartialTheta.Resurgent

/-!
# Resurgence of partial theta series: the right half-plane: `cone_re`

A step of `HalfPlane`.

Archimedean step: T2 cone_re
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The approach region of the boundary point `x₀` of the right half-plane, with opening `δ`. -/
def cone (x₀ : ℂ) (δ : ℝ) : Set ℂ := {x | x ≠ x₀ ∧ δ * ‖x - x₀‖ ≤ x.re}

/-- `F` has the radial limit `L` at the boundary point `x₀` of the right half-plane: the limit
exists in every cone with vertex `x₀`. -/
def HasRadialLimit (F : ℂ → ℂ) (x₀ L : ℂ) : Prop :=
  ∀ δ : ℝ, 0 < δ → Tendsto F (𝓝[cone x₀ δ] x₀) (𝓝 L)

theorem cone_re {x₀ : ℂ} {δ : ℝ} (hδ : 0 < δ) {x : ℂ} (hx : x ∈ cone x₀ δ) : 0 < x.re :=
  (mul_pos hδ (norm_pos_iff.2 (sub_ne_zero.2 hx.1))).trans_le hx.2

end MathlibExt.PartialTheta
