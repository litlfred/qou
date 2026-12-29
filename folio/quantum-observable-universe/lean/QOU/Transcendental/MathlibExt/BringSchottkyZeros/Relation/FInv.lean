import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Relation.ThInv

/-!
# The relation under the generators of `Γ₀(5)`: `F_inv`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `F_inv`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

theorem F_inv {y x : ℂ} (hy : y ≠ 0) (hx : x ≠ 0) (i : Fin 3) :
    F i (-1 / y) (-1 / x) = y ^ 24 * x ^ 8 * F (Equiv.swap 0 1 i) y x := by
  obtain ⟨w, hw, a1, a2, a3⟩ := th_inv hy
  obtain ⟨v, hv, b1, b2, b3⟩ := th_inv hx
  rw [F, a1, a2, a3, b1, b2, b3, rels_smul, rels_inv, F]
  refine congrArg (· * _) ?_
  rw [show (w ^ 3 * v) ^ 16 = ((w ^ 2) ^ 4) ^ 6 * ((v ^ 2) ^ 4) ^ 2 by ring, hw, hv]
  simp only [mul_pow, neg_pow I, I_pow_four]; ring

end

end MathlibExt.BringSchottkyZeros
