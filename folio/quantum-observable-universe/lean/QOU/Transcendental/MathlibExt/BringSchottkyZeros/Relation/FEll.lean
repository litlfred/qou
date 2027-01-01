import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Relation.ThEllTwo

/-!
# The relation under the generators of `Γ₀(5)`: `F_ell`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `F_ell`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

theorem F_ell {τ : ℂ} (h : 0 < τ.im) (i : Fin 3) :
    F i ((-2 * (5 * τ) - 5) / (5 * τ + 2)) ((-2 * τ - 1) / (5 * τ + 2)) =
      (5 * τ + 2) ^ 32 * F (Equiv.swap 0 1 i) (5 * τ) τ ∧
    F i ((-2 * τ - 1) / (5 * τ + 2)) ((-2 * (5 * τ) - 5) / (5 * τ + 2)) =
      (5 * τ + 2) ^ 32 * F (Equiv.swap 0 1 i) τ (5 * τ) := by
  obtain ⟨w, hw, a1, a2, a3⟩ := th_ell h
  obtain ⟨v, hv, b1, b2, b3⟩ := th_ell' (τ := 5 * τ) (by simpa using h)
  constructor
  · rw [F, a1, a2, a3, b1, b2, b3, rels_smul, rels_ell I_sq, F]
    refine congrArg (· * _) ?_
    rw [show (v ^ 3 * w) ^ 16 = ((v ^ 2) ^ 4) ^ 6 * ((w ^ 2) ^ 4) ^ 2 by ring, hw, hv]
    simp only [mul_pow, neg_pow I, I_pow_four]; ring
  · rw [F, a1, a2, a3, b1, b2, b3, rels_smul, rels_ell I_sq, F]
    refine congrArg (· * _) ?_
    rw [show (w ^ 3 * v) ^ 16 = ((w ^ 2) ^ 4) ^ 6 * ((v ^ 2) ^ 4) ^ 2 by ring, hw, hv]
    simp only [mul_pow, neg_pow I, I_pow_four]; ring

end

end MathlibExt.BringSchottkyZeros
