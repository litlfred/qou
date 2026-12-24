import QOU.Transcendental.MassTheory.IdealGluingQuotient.VecHomeo

/-!
# The space of an ideal gluing: `vol_preimage_vecHomeo`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.

Archimedean step: T3 `vol_preimage_vecHomeo`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics QOU.Core.QuaternionPoincare QOU.Core.DevelopedTets QOU.Core.GeodesicHermitianMobius
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.IdealPoincareGlobalStep QOU.Core.UnitSphereInversion

namespace QOU.HyperbolicVolume

/-- The volume `dz dt / t³` of `H³` on `ℂ × ℝ` is at most the volume `dx dy dz / z³` on `ℝ³`, for a set that may leave the
half-space. -/
theorem vol_preimage_vecHomeo {A : Set (Fin 3 → ℝ)} (hA : MeasurableSet A) :
    H3.vol ((fun p => (vecHomeo p).1) ⁻¹' A) ≤ hypVolume A := by
  let m : (Fin 3 → ℝ) → ℂ × ℝ := fun p => (⟨p 0, p 1⟩, p 2)
  have hm : MeasurePreserving m volume (volume.prod volume) := by
    have h1 : MeasurePreserving (Prod.map Complex.measurableEquivRealProd.symm (id : ℝ → ℝ))
        ((volume : Measure (ℝ × ℝ)).prod volume) (volume.prod volume) :=
      (Complex.volume_preserving_equiv_real_prod.symm _).prod (MeasurePreserving.id _)
    exact h1.comp (Measure.measurePreserving_swap.comp measurePreserving_splitEquiv)
  let n : ℂ × ℝ → Fin 3 → ℝ := fun x => ![x.1.re, x.1.im, x.2]
  have hn : Measurable n := by
    refine measurable_pi_lambda _ fun i => ?_
    fin_cases i
    · exact Complex.measurable_re.comp measurable_fst
    · exact Complex.measurable_im.comp measurable_fst
    · exact measurable_snd
  have hnm : ∀ p, n (m p) = p := fun p => funext fun i => by fin_cases i <;> rfl
  have hB : MeasurableSet (n ⁻¹' A) := hn hA
  have hmA : m ⁻¹' (n ⁻¹' A) = A := by ext p; simp only [mem_preimage, hnm]
  have h1 : H3.vol ((fun p => (vecHomeo p).1) ⁻¹' A) ≤ H3.coordVol (n ⁻¹' A) := by
    rw [H3.vol, H3.isOpenEmbedding_coords.measurableEmbedding.comap_apply]
    refine measure_mono ?_
    rintro _ ⟨p, hp, rfl⟩
    exact hp
  refine h1.trans (le_of_eq ?_)
  rw [H3.coordVol, withDensity_apply _ hB, hypVolume, withDensity_apply _ hA,
    ← hm.setLIntegral_comp_preimage hB (by fun_prop), hmA]
  refine lintegral_congr fun p => ?_
  simp only [m, hypDensity, one_div]

end QOU.HyperbolicVolume
