import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Relation.ThAddFive

/-!
# The relation under the generators of `Γ₀(5)`: `F_shift`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `F_shift`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

theorem F_shift (y x : ℂ) (i : Fin 3) : F i (y + 5) (x + 1) = F (Equiv.swap 1 2 i) y x ∧
    F i (y + 1) (x + 5) = F (Equiv.swap 1 2 i) y x := by
  have hz := zeta_pow
  simp only [F, (th_add_five _).1, (th_add_five _).2.1, (th_add_five _).2.2, (theta_add_one _).1,
    (theta_add_one _).2.1, (theta_add_one _).2.2]
  generalize cexp (π * I / 4) = z at *
  constructor
  · exact rels_shift (by linear_combination (z ^ 12 - z ^ 8 + z ^ 4 - 1) * hz)
      (by linear_combination z ^ 6 * hz)
      (by linear_combination (z ^ 16 - z ^ 12 + z ^ 8 - z ^ 4 + 1) * hz) _ _ _ _ _ _ _
  · exact rels_shift (by linear_combination (z ^ 4 - 1) * hz) (by linear_combination z ^ 2 * hz)
      hz _ _ _ _ _ _ _

end

end MathlibExt.BringSchottkyZeros
