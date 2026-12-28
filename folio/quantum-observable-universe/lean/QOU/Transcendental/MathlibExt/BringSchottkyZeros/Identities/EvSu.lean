import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Identities.EvSth

/-!
# Identities between forms: `ev_su`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `ev_su`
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

/-- The squares of the products, as convergent series. -/
def su : convS := (sth5 0 0 * sth5 0 1 * sth5 1 0) ^ 2
/-- The square of the product at `τ`, as a convergent series. -/
def sv : convS := (sth 0 0 * sth 0 1 * sth 1 0) ^ 2

theorem ev_su {τ : ℂ} (h : 0 < τ.im) : ev' τ h su = thT (5 * τ) ∧ ev' τ h sv = thT τ := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := ev_sth h
  simp only [su, sv, map_pow, map_mul, h1, h2, h3, h4, h5, h6, thT, and_self]

end

end MathlibExt.BringSchottkyZeros
