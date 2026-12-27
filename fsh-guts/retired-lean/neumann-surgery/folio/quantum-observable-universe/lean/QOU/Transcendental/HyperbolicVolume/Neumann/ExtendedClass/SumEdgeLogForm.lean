import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.CuspPeriod.FilledCusp
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ParityOfBranches
import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.SumEdgeLogFormOfDep

/-!
# The class of a surgery in the extended Bloch group, step 7 of 9: `LabelData.sum_edgeLog_form`

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.ComplexVolumeRogers`.

Archimedean step: T3 LabelData.sum_edgeLog_form
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The Dehn invariant of the logarithms of the labels vanishes.** At every cusp, complete or filled, the logarithms of the two curves are integral
multiples of one number, so an alternating form is `0` on them. -/
theorem LabelData.sum_edgeLog_form (E : LabelData h Γ z) {ι : Type*} [Fintype ι] {l m : ι → (linkSides h).Curve} (hB : Sides.IsSymplecticBasis ℤ l m)
    {lam : ι → ℂ} (hf : ∀ j, IsFilling ((m j).eval (linkCochain (logParam z))) ((l j).eval (linkCochain (logParam z))) (lam j)) {A : Type*}
    [AddCommGroup A] (B : ℂ →+ ℂ →+ A) (hB0 : ∀ v, B v v = 0) : ∑ i, B (E.L.edgeLog (i, 0)) (E.L.edgeLog (i, 1)) = 0 := by
  have hdep : ∀ j, ∃ (ω : ℂ) (a b : ℤ), (l j).eval (linkCochain E.L.edgeLog) = a * ω ∧ (m j).eval (linkCochain E.L.edgeLog) = b * ω := fun j => by
    have hzero : ∀ C : (linkSides h).Curve, C.eval (linkCochain (logParam z)) = 0 →
        ∃ a : ℤ, C.eval (linkCochain E.L.edgeLog) = a * (2 * Real.pi * I) := fun C hC => by
      obtain ⟨k, hk⟩ := exp_eq_exp_iff_exists_int.1 (E.exp_eval C)
      exact ⟨k, by rw [hk, hC, zero_add]⟩
    have h0 : (m j).eval (linkCochain (logParam z)) = 0 → (l j).eval (linkCochain (logParam z)) = 0 →
        ∃ (ω : ℂ) (a b : ℤ), (l j).eval (linkCochain E.L.edgeLog) = a * ω ∧ (m j).eval (linkCochain E.L.edgeLog) = b * ω := fun hm hl => by
      obtain ⟨a, ha⟩ := hzero _ hl
      obtain ⟨b, hb⟩ := hzero _ hm
      exact ⟨_, a, b, ha, hb⟩
    obtain ⟨h1 | ⟨p, q, r, s, hdet, hpq, hrs⟩, h2 | h2⟩ := hf j
    · exact h0 h1.1 h1.2.1
    · exact h0 h1.1 h1.2.1
    · exact h0 h2.1 h2.2.1
    obtain ⟨h4, -⟩ := E.filled_cusp (by rw [hB.self]; decide) hpq hrs h2
    have hd : (p * s - q * r : ℂ) = 1 := by exact_mod_cast hdet
    refine ⟨s * (l j).eval (linkCochain E.L.edgeLog) + r * (m j).eval (linkCochain E.L.edgeLog), p, -q, ?_, ?_⟩
    · linear_combination -(l j).eval (linkCochain E.L.edgeLog) * hd - r * h4
    · push_cast
      linear_combination -(m j).eval (linkCochain E.L.edgeLog) * hd + s * h4
  exact E.sum_edgeLog_form_of_dep hB hdep B hB0

end QOU.HyperbolicVolume.Neumann
