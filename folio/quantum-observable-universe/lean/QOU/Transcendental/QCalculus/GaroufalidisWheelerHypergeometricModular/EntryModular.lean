import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricModular.EulerCubeInversion
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometric

/-!
# `GaroufalidisWheelerHypergeometricModular`, step 2 of 2: `entry_S`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.4, eq. (18).

An entry of (18) is `(q;q)³ θ(β+z) θ(α−β+z) θ(α) / (θ(z) θ(α+z) θ(β) θ(α−β))` in additive
coordinates. Under inversion the quadratic exponentials cancel, because
`c² + (β+z+c)² + (α−β+z+c)² + (α+c)² = (z+c)² + (α+z+c)² + (β+c)² + (α−β+c)²`,
and so do the square roots; the factor `τ` from `(q; q)_∞³` is weight `1`.

Archimedean step: T3 entry_S
-/

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometric

open MathlibExt.QPochhammerTheta QOU.QCalculus.GaroufalidisWheelerSlash Complex
open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

noncomputable section

/-- An entry of the monodromy matrix (18) in additive coordinates. -/
def entry (z α β τ : ℂ) : ℂ :=
  qPochInf (e τ) (e τ) ^ 3 * th (β + z) τ * th (α - β + z) τ * th α τ /
    (th z τ * th (α + z) τ * th β τ * th (α - β) τ)

/-- **The inversion law of an entry of (18)**, weight `1`. It needs no genericity. -/
theorem entry_S (z α β : ℂ) {τ : ℂ} (hτ : 0 < τ.im) :
    entry (z / τ) (α / τ) (β / τ) (-1 / τ) = τ * entry z α β τ := by
  have hτ0 : τ ≠ 0 := fun h => by simp [h] at hτ
  have hs : (-I * τ) ^ (1 / 2 : ℂ) ≠ 0 := by simp [Complex.cpow_eq_zero_iff, hτ0]
  have key : ∀ y x, y = x / τ → th y (-1 / τ) =
      (-I * τ) ^ (1 / 2 : ℂ) * e ((x + (τ - 1) / 2) ^ 2 / (2 * τ)) * th x τ := by
    rintro _ x rfl; exact th_S x hτ0
  have hE : e (((τ - 1) / 2) ^ 2 / (2 * τ)) * e ((β + z + (τ - 1) / 2) ^ 2 / (2 * τ)) *
      e ((α - β + z + (τ - 1) / 2) ^ 2 / (2 * τ)) * e ((α + (τ - 1) / 2) ^ 2 / (2 * τ)) =
      e ((z + (τ - 1) / 2) ^ 2 / (2 * τ)) * e ((α + z + (τ - 1) / 2) ^ 2 / (2 * τ)) *
      e ((β + (τ - 1) / 2) ^ 2 / (2 * τ)) * e ((α - β + (τ - 1) / 2) ^ 2 / (2 * τ)) := by
    simp only [← e_add]; congr 1; ring
  unfold entry
  rw [euler_cube_S hτ, key _ (β + z) (by ring), key _ (α - β + z) (by ring), key _ α rfl,
    key _ z rfl, key _ (α + z) (by ring), key _ β rfl, key _ (α - β) (by ring)]
  have h1 := e_ne_zero ((z + (τ - 1) / 2) ^ 2 / (2 * τ))
  have h2 := e_ne_zero ((α + z + (τ - 1) / 2) ^ 2 / (2 * τ))
  have h3 := e_ne_zero ((β + (τ - 1) / 2) ^ 2 / (2 * τ))
  have h4 := e_ne_zero ((α - β + (τ - 1) / 2) ^ 2 / (2 * τ))
  generalize (-I * τ) ^ (1 / 2 : ℂ) = s at hs ⊢
  generalize e ((z + (τ - 1) / 2) ^ 2 / (2 * τ)) = b₁ at *
  generalize e ((α + z + (τ - 1) / 2) ^ 2 / (2 * τ)) = b₂ at *
  generalize e ((β + (τ - 1) / 2) ^ 2 / (2 * τ)) = b₃ at *
  generalize e ((α - β + (τ - 1) / 2) ^ 2 / (2 * τ)) = b₄ at *
  generalize e (((τ - 1) / 2) ^ 2 / (2 * τ)) = a₀ at *
  generalize e ((β + z + (τ - 1) / 2) ^ 2 / (2 * τ)) = a₁ at *
  generalize e ((α - β + z + (τ - 1) / 2) ^ 2 / (2 * τ)) = a₂ at *
  generalize e ((α + (τ - 1) / 2) ^ 2 / (2 * τ)) = a₃ at *
  generalize qPochInf (e τ) (e τ) ^ 3 = C
  generalize th (β + z) τ = x₁
  generalize th (α - β + z) τ = x₂
  generalize th α τ = x₃
  generalize th z τ = y₁
  generalize th (α + z) τ = y₂
  generalize th β τ = y₃
  generalize th (α - β) τ = y₄
  have hB : s ^ 4 * (b₁ * b₂ * b₃ * b₄) ≠ 0 := by simp [hs, h1, h2, h3, h4]
  rw [show τ * (s * a₀) * C * (s * a₁ * x₁) * (s * a₂ * x₂) * (s * a₃ * x₃) =
      (s ^ 4 * (a₀ * a₁ * a₂ * a₃)) * (τ * (C * x₁ * x₂ * x₃)) by ring,
    show s * b₁ * y₁ * (s * b₂ * y₂) * (s * b₃ * y₃) * (s * b₄ * y₄) =
      (s ^ 4 * (b₁ * b₂ * b₃ * b₄)) * (y₁ * y₂ * y₃ * y₄) by ring, hE,
    mul_div_mul_left _ _ hB, mul_div_assoc]

end

end QOU.QCalculus.GaroufalidisWheelerHypergeometric
