import Mathlib.Tactic

/-!
# Georgi–Jarlskog texture: what is exact (test T4)

For `M_d = [[0, A], [A, B]]` and `M_e = [[0, A], [A, -3B]]` the determinants agree and the
traces differ by `-3`. Hence `m_e m_μ = m_d m_s` holds exactly, while `m_μ = 3 m_s` holds only
at leading order in `A/B`: making it exact forces a massless first generation.
Audit: `docs/audits/2026-12-13-flavour-texture-derivation-results.md` §T4.
-/

namespace QOU.StandardModel.GeorgiJarlskogTextureExact

/-- Vieta for the Georgi–Jarlskog `1–2` texture: the eigenvalues `x₁, x₂` of
`M_d = [[0, A], [A, B]]` and `y₁, y₂` of `M_e = [[0, A], [A, -3B]]` satisfy
`y₁ y₂ = x₁ x₂` (equal determinants `-A²`) and `y₁ + y₂ = -3 (x₁ + x₂)`. -/
theorem gj_vieta {R : Type*} [CommRing R] (A B x₁ x₂ y₁ y₂ : R)
    (hxs : x₁ + x₂ = B) (hxp : x₁ * x₂ = -A ^ 2)
    (hys : y₁ + y₂ = -3 * B) (hyp : y₁ * y₂ = -A ^ 2) :
    y₁ * y₂ = x₁ * x₂ ∧ y₁ + y₂ = -3 * (x₁ + x₂) := by
  constructor
  · rw [hxp, hyp]
  · rw [hys, hxs]

/-- An exact heavy-generation ratio `y₁ = -3 x₁` forces the light down-type eigenvalue
to vanish, over a field of characteristic zero: the factor `3` between the second-generation
masses is leading order only. -/
theorem gj_exact_ratio_forces_massless {K : Type*} [Field K] [CharZero K]
    (x₁ x₂ y₁ y₂ : K) (hx₁ : x₁ ≠ 0)
    (hprod : y₁ * y₂ = x₁ * x₂) (hsum : y₁ + y₂ = -3 * (x₁ + x₂))
    (hexact : y₁ = -3 * x₁) : x₂ = 0 := by
  subst hexact
  have h2 : y₂ = -3 * x₂ := by linear_combination hsum
  rw [h2] at hprod
  have h3 : (8 : K) * x₁ * x₂ = 0 := by linear_combination hprod
  have h8 : (8 : K) ≠ 0 := by norm_num
  rcases mul_eq_zero.mp h3 with h | h
  · rcases mul_eq_zero.mp h with h | h
    · exact absurd h h8
    · exact absurd h hx₁
  · exact h

end QOU.StandardModel.GeorgiJarlskogTextureExact
