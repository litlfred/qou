import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.EvProdP

/-!
# Convergence of the theta constants: `schottky_ne`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `schottky_ne`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries BringSiegelFixedLine BringSchottkyRelation
  MathlibExt.BringSchottkyCoefficients
open MathlibExt.SingularModuli
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {f g : PowerSeries ℤ} {F G : ℂ → ℂ}

/-- **Riera–Rodríguez, Theorem 3, on the half-plane.** The theta constants of genus 4 at `τP` are
convergent series, and the rationalised Schottky relation between them is not identically zero. -/
theorem schottky_ne : ∃ τ : ℂ, 0 < τ.im ∧
    norm3 (prodP ![0, 0, 0, 0] 0 τ) (prodP ![0, 0, 0, 1] 0 τ) (prodP ![0, 0, 0, 0] 1 τ) ≠ 0 := by
  obtain ⟨F, hF, eF⟩ := ev_prodP ![0, 0, 0, 0] 0
  obtain ⟨G, hG, eG⟩ := ev_prodP ![0, 0, 0, 1] 0
  obtain ⟨H, hH, eH⟩ := ev_prodP ![0, 0, 0, 0] 1
  obtain ⟨z, h0, h1, hz⟩ := (hF.norm3 hG hH).exists_ne schottky_ne_zero
  obtain ⟨τ, hτ, rfl⟩ := par_surj (n := 4) (by norm_num) h0 h1
  exact ⟨τ, hτ, by rwa [eF, eG, eH]⟩

end

end MathlibExt.BringSchottkyZeros
