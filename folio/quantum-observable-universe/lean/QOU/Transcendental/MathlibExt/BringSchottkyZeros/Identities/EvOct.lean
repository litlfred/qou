import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Identities.EvSu

/-!
# Identities between forms: `ev_oct`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `ev_oct`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries Asymptotics Equiv BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
  MathlibExt.BringSchottkyPolynomial MathlibExt.BringSchottkyCoefficients
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {k : ℕ} {c d e : ℂ} {G : Fin 3 → ℂ → ℂ}

theorem ev_oct {τ : ℂ} (h : 0 < τ.im) : ev' τ h (oct3 (sth 0 0) (sth 0 1) (sth 1 0)) = thE τ ∧
    ev' τ h (oct3 (sth5 0 0) (sth5 0 1) (sth5 1 0)) = thE (5 * τ) := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := ev_sth h
  rw [map_oct3, map_oct3, h1, h2, h3, h4, h5, h6, oct3, oct3, thE, thE]
  constructor <;> ring

end

end MathlibExt.BringSchottkyZeros
