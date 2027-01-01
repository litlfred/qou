import QOU.BraidsAndKnots.NeumannFrames.Transl
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.AxisStabilizer
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.NormalForm

/-!
# The stabilizer of a cusp consists of translations, up to sign

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 exists_transl_of_upper
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.SlTwoEntries QOU.HyperbolicVolume

attribute [local instance] mobiusAction

/-- **The stabilizer of a cusp.** If `g ∞` is the fixed point of a parabolic element of `Γ`, then every element of `Γ` that fixes `g ∞` is a
translation in the coordinates `g⁻¹`, up to sign. -/
theorem exists_transl_of_upper {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {g : SL2C} {b : ℂ} (hb : b ≠ 0) (hg : g * transl b * g⁻¹ ∈ Γ) {γ : SL2C}
    (hγ : γ ∈ Γ) (h10 : (g⁻¹ * γ * g) 1 0 = 0) : ∃ σ : ℂ, SameFrame (γ * g) (g * transl σ) := by
  by_cases h1 : γ = 1
  · exact ⟨0, Or.inl (by rw [h1, transl_zero, one_mul, mul_one])⟩
  rcases ideal_normal_form hfree (H := g⁻¹) hγ h1 (by rwa [inv_inv]) with ⟨σ, -, e⟩ | ⟨n, n1, n0, γ', hγ', a1, a2, a3⟩
  · refine ⟨σ, ?_⟩
    have := e.mul_right g
    rwa [inv_inv, inv_mul_cancel_right] at this
  · exfalso
    have n2 : n 1 1 = 1 := by have := sl_det n; rwa [n1, n0, mul_zero, sub_zero, one_mul] at this
    obtain ⟨t0, t1, t2, t3⟩ := transl_entries b
    obtain ⟨i0, i1, i2, i3⟩ := inv_entries n
    have e : n * g⁻¹ * (g * transl b * g⁻¹) * (n * g⁻¹)⁻¹ = n * transl b * n⁻¹ := by group
    have h2 := diag_of_upper h (H := n * g⁻¹) hγ' hg a1 a2 a3 (by
      rw [e, mul_entry, mul_entry, mul_entry, t0, t1, t2, t3, i0, i2, n1, n2]; ring)
    rw [e, mul_entry, mul_entry, mul_entry, t0, t1, t2, t3, i1, i3, n0] at h2
    exact hb (by linear_combination h2)

end QOU.HyperbolicVolume.Neumann
