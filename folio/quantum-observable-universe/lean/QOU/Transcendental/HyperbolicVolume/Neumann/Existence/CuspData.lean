import QOU.BraidsAndKnots.NeumannFrames.Transl

/-!
# The cusps of a hyperbolic manifold, with the signs of the lifts

`CuspData Γ` describes the cusps of `ℍ³/Γ`: elements `g i` such that the points `g i • ∞` represent the cusps, levels `T i` such that the
horoballs `g i {t > T i}` are disjoint modulo `Γ`, and a compact set that covers the rest. The elements of `Γ` that preserve such a horoball are
`± g i T_σ (g i)⁻¹`. If `Y i = 0`, the sign is always `+`. Otherwise `1` is a primitive translation, `Im σ` is a multiple `n Y i`, every `n`
occurs, and the sign is `(-1)ⁿ`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The cusps of `ℍ³/Γ`.** -/
structure CuspData (Γ : Subgroup SL2C) where
  /-- The number of cusps. -/
  n : ℕ
  /-- The coordinates at a cusp. -/
  g : Fin n → SL2C
  /-- The level of the horoball. -/
  T : Fin n → ℝ
  T_pos : ∀ i, 0 < T i
  /-- The period of the sign, or `0`. -/
  Y : Fin n → ℝ
  /-- The compact part. -/
  K : Set (Fin 3 → ℝ)
  compact : IsCompact K
  K_sub : K ⊆ upperHalfSpace
  eq_of_meet : ∀ i j, ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, ∀ q ∈ upperHalfSpace, T i < p 2 → T j < q 2 → γ • g i • p = g j • q →
    i = j ∧ ∃ σ, SameFrame (γ * g i) (g i * transl σ)
  sign : ∀ i, ∀ γ ∈ Γ, ∀ σ, SameFrame (γ * g i) (g i * transl σ) → (Y i = 0 ∧ γ * g i = g i * transl σ) ∨
    (0 < Y i ∧ ∃ m n : ℤ, σ.im = n * Y i ∧ (σ.im = 0 → σ = m) ∧
      ((Even n ∧ γ * g i = g i * transl σ) ∨ (Odd n ∧ γ * g i = -(g i * transl σ))))
  unit : ∀ i, 0 < Y i → g i * transl 1 * (g i)⁻¹ ∈ Γ
  step : ∀ i, 0 < Y i → ∃ γ ∈ Γ, ∃ σ : ℂ, σ.im = Y i ∧ SameFrame (γ * g i) (g i * transl σ)
  cover : ∀ p ∈ upperHalfSpace, (∃ γ : Γ, γ • p ∈ K) ∨ ∃ i, ∃ γ ∈ Γ, ∃ q ∈ upperHalfSpace, 2 * T i < q 2 ∧ γ • p = g i • q
  parabolic : ∀ (h : SL2C) (b : ℂ), b ≠ 0 → (∃ γ ∈ Γ, SameFrame γ (h * transl b * h⁻¹)) → ∃ i, ∃ γ ∈ Γ, ((g i)⁻¹ * γ * h) 1 0 = 0

end QOU.HyperbolicVolume.Neumann
