import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.DiffRel

/-!
# Families of forms: `bdd_rel`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `bdd_rel`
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

theorem bdd_rel {s t : ℂ} {L : Filter ℂ} {A B C a b c : ℂ → ℂ} {x1 x2 x3 x4 x5 x6 : ℂ}
    (h1 : Tendsto A L (𝓝 x1)) (h2 : Tendsto B L (𝓝 x2)) (h3 : Tendsto C L (𝓝 x3))
    (h4 : Tendsto a L (𝓝 x4)) (h5 : Tendsto b L (𝓝 x5)) (h6 : Tendsto c L (𝓝 x6)) :
    (fun τ => rel s t (A τ) (B τ) (C τ) (a τ) (b τ) (c τ)) =O[L] fun _ => (1 : ℝ) := by
  have hc : Continuous fun p : ℂ × ℂ × ℂ × ℂ × ℂ × ℂ =>
      rel s t p.1 p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2.1 p.2.2.2.2.2 := by
    unfold rel core
    fun_prop
  exact ((hc.tendsto (x1, x2, x3, x4, x5, x6)).comp (h1.prodMk_nhds (h2.prodMk_nhds
    (h3.prodMk_nhds (h4.prodMk_nhds (h5.prodMk_nhds h6)))))).isBigO_one ℝ

end

end MathlibExt.BringSchottkyZeros
