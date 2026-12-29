import QOU.BraidsAndKnots.NeumannFrames.HermVec
import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure

/-!
# Horoballs and tubes are cones

The points `z + t j` with `κ |z|² + s < t²`. For `κ = 0` this is a horoball at `∞`, for `s = 0` a tube around the geodesic from `0` to `∞`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicVolume

/-- A convex cone of Hermitian matrices, stable under the addition of the null vector of `∞`. -/
structure IsIdealCone (C : Set (ℝ × ℂ × ℝ)) : Prop where
  smul : ∀ {r : ℝ} {X}, 0 < r → X ∈ C → r • X ∈ C
  add : ∀ {X Y}, X ∈ C → Y ∈ C → X + Y ∈ C
  top : ∀ {r : ℝ} {X}, 0 ≤ r → X ∈ C → r • (1, 0, 0) + X ∈ C

/-- The cone of the points `z + t j` with `κ |z|² + s < t²`. -/
def horoTube (κ s : ℝ) : Set (ℝ × ℂ × ℝ) :=
  {X | 0 < X.1 ∧ 0 < X.2.2 ∧ (1 + κ) * (X.2.1.re ^ 2 + X.2.1.im ^ 2) + s * X.2.2 ^ 2 < X.1 * X.2.2}

/-- **The set is a cone.** -/
theorem isIdealCone_horoTube {κ s : ℝ} (hκ : 0 ≤ κ) (hs : 0 ≤ s) :
    IsIdealCone (horoTube κ s) ∧ ∀ p ∈ upperHalfSpace, hermVec p ∈ horoTube κ s ↔ κ * (p 0 ^ 2 + p 1 ^ 2) + s < p 2 ^ 2 := by
  refine ⟨⟨fun {r X} hr h => ?_, fun {X Y} h h' => ?_, fun {r X} hr h => ?_⟩, fun p hp => ?_⟩
  · obtain ⟨h1, h2, h3⟩ := h
    refine ⟨mul_pos hr h1, mul_pos hr h2, ?_⟩
    show (1 + κ) * ((r • X.2.1).re ^ 2 + (r • X.2.1).im ^ 2) + s * (r * X.2.2) ^ 2 < r * X.1 * (r * X.2.2)
    rw [Complex.smul_re, Complex.smul_im]
    show (1 + κ) * ((r * X.2.1.re) ^ 2 + (r * X.2.1.im) ^ 2) + s * (r * X.2.2) ^ 2 < r * X.1 * (r * X.2.2)
    have := mul_lt_mul_of_pos_left h3 (pow_pos hr 2)
    linarith
  · obtain ⟨A, w, D⟩ := X
    obtain ⟨A', w', D'⟩ := Y
    obtain ⟨h1, h2, h3⟩ := h
    obtain ⟨h1', h2', h3'⟩ := h'
    refine ⟨add_pos h1 h1', add_pos h2 h2', ?_⟩
    show (1 + κ) * ((w + w').re ^ 2 + (w + w').im ^ 2) + s * (D + D') ^ 2 < (A + A') * (D + D')
    simp only at h1 h2 h3 h1' h2' h3'
    rw [Complex.add_re, Complex.add_im]
    generalize w.re = x at *
    generalize w.im = y at *
    generalize w'.re = x' at *
    generalize w'.im = y' at *
    set P := (1 + κ) * (x ^ 2 + y ^ 2) + s * D ^ 2 with hP
    set P' := (1 + κ) * (x' ^ 2 + y' ^ 2) + s * D' ^ 2 with hP'
    set b := (1 + κ) * (x * x' + y * y') + s * (D * D') with hb
    have hk : 0 ≤ 1 + κ := by linarith
    have hP0 : 0 ≤ P := by positivity
    have hP0' : 0 ≤ P' := by positivity
    have e1 : b ^ 2 ≤ P * P' := by
      have : P * P' - b ^ 2 = (1 + κ) ^ 2 * (x * y' - y * x') ^ 2 + (1 + κ) * s * ((x * D' - x' * D) ^ 2 + (y * D' - y' * D) ^ 2) := by
        rw [hP, hP', hb]; ring
      have : 0 ≤ (1 + κ) ^ 2 * (x * y' - y * x') ^ 2 + (1 + κ) * s * ((x * D' - x' * D) ^ 2 + (y * D' - y' * D) ^ 2) := by positivity
      linarith
    have e2 : P * P' ≤ A * D * (A' * D') := mul_le_mul h3.le h3'.le hP0' (by positivity)
    have e3 : 2 * b ≤ A * D' + A' * D := by
      refine le_of_abs_le (abs_le_of_sq_le_sq ?_ (by positivity))
      nlinarith [sq_nonneg (A * D' - A' * D)]
    have : (1 + κ) * ((x + x') ^ 2 + (y + y') ^ 2) + s * (D + D') ^ 2 = P + 2 * b + P' := by rw [hP, hP', hb]; ring
    rw [this]; nlinarith
  · obtain ⟨h1, h2, h3⟩ := h
    refine ⟨show 0 < r * 1 + X.1 by linarith, show 0 < r * 0 + X.2.2 by linarith, ?_⟩
    show (1 + κ) * ((r • (0 : ℂ) + X.2.1).re ^ 2 + (r • (0 : ℂ) + X.2.1).im ^ 2) + s * (r * 0 + X.2.2) ^ 2 < (r * 1 + X.1) * (r * 0 + X.2.2)
    rw [smul_zero, zero_add, mul_zero, zero_add]
    nlinarith [mul_nonneg hr h2.le]
  · have hp' : 0 < p 2 := hp
    show (0 < p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2 ∧ (0 : ℝ) < 1 ∧ (1 + κ) * (p 0 ^ 2 + p 1 ^ 2) + s * 1 ^ 2 < (p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2) * 1) ↔ _
    refine ⟨fun h => by linarith [h.2.2], fun h => ⟨by positivity, one_pos, by linarith⟩⟩

end QOU.HyperbolicVolume.Neumann
