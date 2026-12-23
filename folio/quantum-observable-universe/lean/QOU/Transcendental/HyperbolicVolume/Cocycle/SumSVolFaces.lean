import QOU.Transcendental.HyperbolicVolume.Cocycle.SumFacesIndicator
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The straight volume cocycle: `sum_sVol_faces`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cocycle`.

Archimedean step: T3 `sum_sVol_faces`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

/-- **The cocycle identity**: the alternating sum of the signed volumes of the faces of any
five points of `H³` is zero. -/
theorem sum_sVol_faces (v : Fin 5 → H3) :
    ∑ j : Fin 5, (-1 : ℝ) ^ (j : ℕ) * sVol (v ∘ j.succAbove) = 0 := by
  have hmeas := fun j : Fin 5 => measurableSet_geodSimplex (v ∘ j.succAbove)
  have hint : ∀ j : Fin 5, Integrable
      ((geodSimplex (Sum.inl ∘ (v ∘ j.succAbove))).indicator (1 : H3 → ℝ)) H3.vol :=
    fun j => (integrable_indicator_iff (hmeas j)).2
      (integrableOn_const (vol_geodSimplex_lt_top _).ne)
  have hae : ∀ᵐ p ∂H3.vol, ∀ i j, i ≠ j → p ∉ badSet (liftH ∘ v) i j := by
    rw [ae_all_iff]; intro i; rw [ae_all_iff]; intro j
    by_cases hij : i = j
    · exact Filter.Eventually.of_forall fun p h => absurd hij h
    · filter_upwards [compl_mem_ae_iff.2 (vol_badSet (liftH ∘ v) hij)] with p hp _ using hp
  calc ∑ j : Fin 5, (-1 : ℝ) ^ (j : ℕ) * sVol (v ∘ j.succAbove)
      = ∑ j : Fin 5, ∫ p, ((-1 : ℝ) ^ (j : ℕ) * ((SignType.sign (det4 (liftH ∘ (v ∘ j.succAbove))) :
          SignType) : ℝ)) * (geodSimplex (Sum.inl ∘ (v ∘ j.succAbove))).indicator 1 p ∂H3.vol := by
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [integral_const_mul, integral_indicator_one (hmeas j), sVol, Measure.real]; ring
    _ = ∫ p, ∑ j : Fin 5, ((-1 : ℝ) ^ (j : ℕ) * ((SignType.sign (det4 (liftH ∘ (v ∘ j.succAbove))) :
          SignType) : ℝ)) * (geodSimplex (Sum.inl ∘ (v ∘ j.succAbove))).indicator 1 p ∂H3.vol :=
        (integral_finset_sum _ fun j _ => (hint j).const_mul _).symm
    _ = 0 := integral_eq_zero_of_ae (hae.mono fun p hp => sum_faces_indicator v p hp)

end QOU.HyperbolicVolume
