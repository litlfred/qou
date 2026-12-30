import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.TendstoTh

/-!
# Families of forms: `tendsto_scale`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `tendsto_scale`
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

theorem tendsto_scale {a : ℝ} (ha : 0 < a) :
    Tendsto (fun τ : ℂ => a * τ) (comap Complex.im atTop) (comap Complex.im atTop) :=
  tendsto_comap_iff.2 (by
    simpa [Function.comp_def] using
      (tendsto_comap (f := Complex.im) (x := atTop)).const_mul_atTop ha)

end

end MathlibExt.BringSchottkyZeros
