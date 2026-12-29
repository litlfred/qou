import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Final.Norm3Eq

/-!
# The zeros of the Schottky relation on Bring's half-plane

Riera and Rodríguez restrict the Schottky relation of genus 4 to the period matrices `τP` that have
the symmetries of Bring's curve (Theorem 3). It is an algebraic equation in the theta constants
of one variable at `5τ` and `τ` (`prodP_formula`), and it is not trivial (`schottky_ne`). This file
proves that it has one zero modulo `Γ₀(5)`: `schottky_zeros`. At this zero
`j(τ₀) = -5 · 29³ / 2⁵` and `j(5τ₀) = -25/2`, which are the values of Theorem 2 of the source for
the period of the curve, in the order of H. W. Braden and T. P. Northover, *Bring's curve: its
period matrix and the vector of Riemann constants*, §4.2.

## The proof

* The relation without square roots, `F 0 (5τ) τ`, and two versions of it are permuted by the
  generators of `Γ₀(5)` (`isFam_F`).
* Put `u = (θ₂ θ₃ θ₄)²(5τ)`, `v = (θ₂ θ₃ θ₄)²(τ)` and `E = θ₂⁸ + θ₃⁸ + θ₄⁸`. Then
  `E(τ) F = -512 u⁷ v² (v² + 250 u v + 3125 u²) (v + 10 u)` (`identity_one`),
  `32 E(τ)³ u v = (v² + 250 u v + 3125 u²)³` and
  `32 E(5τ)³ u v = (v² + 10 u v + 5 u²)³`.
  Both sides are forms for `Γ₀(5)`, so it is enough to compare finitely many coefficients
  (`BringSchottkyCoefficients`): a form of weight `2m` that vanishes at `∞` to an order larger than
  `m` is zero, because its norm to `SL₂(ℤ)` is a form of weight `12m` (`IsForm5.eq_zero`).
* So `F` vanishes if and only if `v + 10 u = 0`. There the last two identities give the
  two values of `j`, and conversely the two values force `v + 10 u = 0` (`F_zero_iff_jInv`).
* A zero exists: otherwise `u / (v + 10 u)` is a form of weight `0` that vanishes at `∞`
  (`one_zero`). Two zeros differ by an element of `Γ₀(5)`, because the two values of `j`
  determine `τ` up to `Γ₀(5)` (`BringPeriodUnique.period_unique`).

The square roots in the relation are arbitrary at each point.

Source: G. Riera and R. E. Rodríguez, *The period matrix of Bring's curve*, Pacific J. Math. 154
(1992), 179–200.

Archimedean step: T3 `schottky_zeros`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open BringSchottkyRelation MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
  MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- **Riera–Rodríguez, Theorem 3: the zeros of the Schottky relation on Bring's half-plane.** There
is a point `τ₀` with `j(τ₀) = -5 · 29³ / 2⁵` and `j(5τ₀) = -25/2`, such that the Schottky relation
holds at `τP`, for some choice of the square roots, if and only if `τ` lies in the orbit of `τ₀`
under `Γ₀(5)`. -/
theorem schottky_zeros : ∃ τ₀ : ℂ, 0 < τ₀.im ∧ jInv τ₀ = -5 * 29 ^ 3 / 2 ^ 5 ∧
    jInv (5 * τ₀) = -25 / 2 ∧ ∀ τ : ℂ, 0 < τ.im →
      ((∃ x y z : ℂ, x ^ 2 = prodP ![0, 0, 0, 0] 0 τ ∧ y ^ 2 = prodP ![0, 0, 0, 1] 0 τ ∧
        z ^ 2 = prodP ![0, 0, 0, 0] 1 τ ∧ x = y + z) ↔
      ∃ a b c d : ℤ, a * d - 5 * b * c = 1 ∧ τ * (5 * c * τ₀ + d) = a * τ₀ + b) := by
  obtain ⟨τ₀, h0, h1, h2, h3⟩ := one_zero 0
  refine ⟨τ₀, h0, h1, h2, fun τ h => ?_⟩
  have hn : ∀ a b c : ℂ, norm3 a b c = 0 ↔
      ∃ x y z : ℂ, x ^ 2 = a ∧ y ^ 2 = b ∧ z ^ 2 = c ∧ x = y + z := fun a b c => by
    constructor
    · intro h
      obtain ⟨y, rfl⟩ := IsAlgClosed.exists_pow_nat_eq b two_pos
      obtain ⟨z, rfl⟩ := IsAlgClosed.exists_pow_nat_eq c two_pos
      have h1 : (a - (y + z) ^ 2) * (a - (y - z) ^ 2) = 0 := by
        rw [norm3] at h; linear_combination h
      rcases mul_eq_zero.1 h1 with h2 | h2
      · exact ⟨y + z, y, z, (sub_eq_zero.1 h2).symm, rfl, rfl, rfl⟩
      · exact ⟨y - z, y, -z, (sub_eq_zero.1 h2).symm, rfl, neg_sq z, sub_eq_add_neg y z⟩
    · rintro ⟨x, y, z, rfl, rfl, rfl, rfl⟩
      rw [norm3]; ring
  rw [← h3 τ h, ← norm3_eq h, ← hn]
  simp

end

end MathlibExt.BringSchottkyZeros
