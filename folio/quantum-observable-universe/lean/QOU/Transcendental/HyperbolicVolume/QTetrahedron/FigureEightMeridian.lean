import QOU.Transcendental.HyperbolicVolume.QTetrahedron.StretchedPair
import QOU.Transcendental.HyperbolicVolume.QTetrahedron.EdgeAngleSum

set_option autoImplicit false

/-!
# The figure-eight tetrahedra with meridian holonomy `q`: `figure_eight_meridian`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.QTetrahedron`.

Archimedean step: T3 `figure_eight_meridian`

-- Ref: [thurston1978] eq. 4.6.1
-- Ref: [murakami-h2010] §5.2
-/

open Complex BlochWignerLobachevsky

namespace QOU.HyperbolicVolume.QTetrahedron
open QOU.Core.FigureEightStretchedPair

/-- **The figure-eight tetrahedra with meridian holonomy `q`.** Let `q > 0`.

1. If `q² - 3q + 1 < 0`, exactly one pair of shapes `z₀, z₁` with `Im z₁ > 0` satisfies the edge
   equation and `z₀ (1 - z₁) = q`. Both shapes lie in the upper half plane, `|z₀|² = q`,
   `|z₁|² = q⁻¹`, and the dihedral angles around each of the two edges sum to `2π`.
2. For `q = 1` every solution has `z₀ = z₁` and `z₁² - z₁ + 1 = 0`.
3. If `q² - 3q + 1 = 0`, every solution is real. -/
theorem figure_eight_meridian {q : ℝ} (hq : 0 < q) :
    (q ^ 2 - 3 * q + 1 < 0 → ∃ z₀ z₁ : ℂ,
      (Stretched (q : ℂ) z₀ z₁ ∧ 0 < z₀.im ∧ 0 < z₁.im ∧ normSq z₀ = q ∧ normSq z₁ = q⁻¹ ∧
        2 * tetAngle₁ z₀ + tetAngle₃ z₀ + 2 * tetAngle₁ z₁ + tetAngle₃ z₁ = 2 * Real.pi ∧
        2 * tetAngle₂ z₀ + tetAngle₃ z₀ + 2 * tetAngle₂ z₁ + tetAngle₃ z₁ = 2 * Real.pi) ∧
      ∀ y₀ y₁ : ℂ, Stretched (q : ℂ) y₀ y₁ → 0 < y₁.im → y₀ = z₀ ∧ y₁ = z₁) ∧
    (∀ z₀ z₁ : ℂ, Stretched 1 z₀ z₁ → z₀ = z₁ ∧ z₁ ^ 2 - z₁ + 1 = 0) ∧
    (q ^ 2 - 3 * q + 1 = 0 → ∀ z₀ z₁ : ℂ, Stretched (q : ℂ) z₀ z₁ → z₀.im = 0 ∧ z₁.im = 0) := by
  refine ⟨fun hd => ?_, fun _ _ h => shapes_regular h, fun hd z₀ z₁ h => ?_⟩
  · obtain ⟨z₀, z₁, ⟨h, i₀, i₁, n₀, n₁⟩, u⟩ := stretched_pair hq hd
    obtain ⟨e₁, e₂⟩ := edge_angle_sums i₀ i₁ h.edge
    exact ⟨z₀, z₁, ⟨h, i₀, i₁, n₀, n₁, e₁, e₂⟩, u⟩
  · have hu : (q : ℂ) * ((q⁻¹ : ℝ) : ℂ) = 1 := by
      rw [← ofReal_mul, mul_inv_cancel₀ hq.ne', ofReal_one]
    obtain ⟨d, r⟩ := (stretched_iff hu).mp h
    have t : z₁ + ((1 - q + q⁻¹ : ℝ) - z₁) = 1 - (q : ℂ) + ((q⁻¹ : ℝ) : ℂ) := by push_cast; ring
    have f := flat hu t (norm_z₁ t r) (by exact_mod_cast hd)
    have i₁ : z₁.im = 0 := by
      have := congrArg Complex.im f
      rw [sub_im, ofReal_im] at this
      linarith
    refine ⟨?_, i₁⟩
    have := congrArg Complex.im d
    rw [sub_im, sub_im, ofReal_im, ofReal_im, i₁] at this
    linarith

end QOU.HyperbolicVolume.QTetrahedron
