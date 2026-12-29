import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.BddRel

/-!
# Families of forms: `bdd_F`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `bdd_F`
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

theorem bdd_F {r s : ℝ} (hr : 0 < r) (hs : 0 < s) (i : Fin 3) :
    (fun τ : ℂ => F i (r * τ) (s * τ)) =O[comap Complex.im atTop] fun _ => (1 : ℝ) := by
  obtain ⟨x, -, h3, h4, h2⟩ := tendsto_th
  have a3 := h3.comp (tendsto_scale hr)
  have a4 := h4.comp (tendsto_scale hr)
  have a2 := h2.comp (tendsto_scale hr)
  have b3 := h3.comp (tendsto_scale hs)
  have b4 := h4.comp (tendsto_scale hs)
  have b2 := h2.comp (tendsto_scale hs)
  fin_cases i
  · exact bdd_rel a3 a4 a2 b3 b4 b2
  · exact bdd_rel a3 a2 a4 b3 b2 b4
  · exact bdd_rel a2 a4 a3 b2 b4 b3

end

end MathlibExt.BringSchottkyZeros
