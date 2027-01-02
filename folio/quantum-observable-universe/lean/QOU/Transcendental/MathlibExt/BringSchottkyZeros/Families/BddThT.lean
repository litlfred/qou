import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.ThTSubFive

/-!
# Families of forms: `bdd_thT`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `bdd_thT`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics Equiv
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {k l : ℕ} {c d e c' d' e' : ℂ} {G H : Fin 3 → ℂ → ℂ}

theorem bdd_thT {r : ℝ} (hr : 0 < r) :
    (fun τ : ℂ => thT (r * τ)) =O[comap Complex.im atTop] fun _ => (1 : ℝ) := by
  obtain ⟨x, -, h3, h4, h2⟩ := tendsto_th
  exact ((((h3.comp (tendsto_scale hr)).mul (h4.comp (tendsto_scale hr))).mul
    (h2.comp (tendsto_scale hr))).pow 2).isBigO_one ℝ

end

end MathlibExt.BringSchottkyZeros
