import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Group.Units.Basic

namespace QOU.SpectralChartCorrespondence

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- Hecke spectral data: `λ₊ = q`, `λ₋ = -q⁻¹`, so `λ₊ λ₋ = -1` and `λ₊⁻¹ = -λ₋ = q⁻¹`. -/
theorem hecke_eigen (q : Rˣ) : (q : R) * (-(↑q⁻¹ : R)) = -1 ∧ (↑q⁻¹ : R) = -(-(↑q⁻¹ : R)) := by
  constructor
  · rw [mul_neg, Units.mul_inv]
  · rw [neg_neg]

/-- **Chart transition of the quantum projective line.** In the quantum plane with
invertible weight coordinates `x, y` and the relation `x y = q y x` read off from the
antisymmetric eigenline, the chart coordinates `z = x y⁻¹` and `w = x⁻¹ y` satisfy
`z w = q⁻¹`. -/
theorem spectral_chart_correspondence (q : Rˣ) (x y : Aˣ)
    (hxy : (x : A) * y = (q : R) • ((y : A) * x)) :
    ((x : A) * ↑y⁻¹) * (↑x⁻¹ * y) = (↑q⁻¹ : R) • (1 : A) := by
  -- `y⁻¹ x⁻¹ = (x y)⁻¹ = q⁻¹ x⁻¹ y⁻¹`
  have key : (↑y⁻¹ : A) * ↑x⁻¹ = (↑q⁻¹ : R) • ((↑x⁻¹ : A) * ↑y⁻¹) := by
    have h1 : ((↑y⁻¹ : A) * ↑x⁻¹) * ((x : A) * y) = 1 := by
      rw [mul_assoc, ← mul_assoc (↑x⁻¹ : A), Units.inv_mul, one_mul, Units.inv_mul]
    rw [hxy, mul_smul_comm] at h1
    have h2 : ((↑y⁻¹ : A) * ↑x⁻¹) * ((y : A) * x) = (↑q⁻¹ : R) • (1 : A) := by
      calc _ = (↑q⁻¹ * (q : R)) • (((↑y⁻¹ : A) * ↑x⁻¹) * ((y : A) * x)) := by
              rw [Units.inv_mul, one_smul]
        _ = (↑q⁻¹ : R) • ((q : R) • (((↑y⁻¹ : A) * ↑x⁻¹) * ((y : A) * x))) := by rw [smul_smul]
        _ = _ := by rw [h1]
    calc (↑y⁻¹ : A) * ↑x⁻¹ = (((↑y⁻¹ : A) * ↑x⁻¹) * ((y : A) * x)) * (↑x⁻¹ * ↑y⁻¹) := by
          simp [mul_assoc]
      _ = _ := by rw [h2, smul_mul_assoc, one_mul]
  calc ((x : A) * ↑y⁻¹) * (↑x⁻¹ * y) = (x : A) * ((↑y⁻¹ * ↑x⁻¹) * y) := by simp [mul_assoc]
    _ = (↑q⁻¹ : R) • ((x : A) * (↑x⁻¹ * (↑y⁻¹ * y))) := by
        rw [key, smul_mul_assoc, mul_smul_comm, mul_assoc]
    _ = _ := by simp

/-- Classical limit `q = 1`: commuting coordinates, transition `z w = 1`. -/
theorem spectral_chart_classical (x y : Aˣ) (hxy : (x : A) * y = (y : A) * x) :
    ((x : A) * ↑y⁻¹) * (↑x⁻¹ * y) = 1 := by
  have := spectral_chart_correspondence (R := ℤ) 1 x y (by simpa using hxy)
  simpa using this

/-- **Every item of the chart statement.** With `x y = q y x` the chart coordinates satisfy
`(x y⁻¹)(x⁻¹ y) = q⁻¹`; when `x` and `y` commute the transition is `z w = 1`. -/
theorem spectral_chart_every_item (x y : Aˣ) :
    (∀ q : Rˣ, (x : A) * y = (q : R) • ((y : A) * x) →
      ((x : A) * ↑y⁻¹) * (↑x⁻¹ * y) = (↑q⁻¹ : R) • (1 : A)) ∧
    ((x : A) * y = (y : A) * x → ((x : A) * ↑y⁻¹) * (↑x⁻¹ * y) = 1) :=
  ⟨fun q h => spectral_chart_correspondence q x y h, spectral_chart_classical x y⟩

end QOU.SpectralChartCorrespondence
