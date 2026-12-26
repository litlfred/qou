import QOU.Transcendental.HyperbolicVolume.Cocycle.VolBadSet

set_option autoImplicit false

/-!
# The straight volume cocycle: `sum_faces_indicator`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cocycle`.

Archimedean step: T3 `sum_faces_indicator`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

/-- **The pointwise cocycle identity**: off the null bad sets, the signed count of the faces of
a 4-simplex whose geodesic simplex contains `p` is zero. -/
theorem sum_faces_indicator (v : Fin 5 → H3) (p : H3)
    (hp : ∀ i j, i ≠ j → p ∉ badSet (liftH ∘ v) i j) :
    ∑ j : Fin 5, ((-1 : ℝ) ^ (j : ℕ) * ((SignType.sign (det4 (liftH ∘ (v ∘ j.succAbove))) :
      SignType) : ℝ)) * (geodSimplex (Sum.inl ∘ (v ∘ j.succAbove))).indicator 1 p = 0 := by
  set X := liftH ∘ v with hX
  by_cases hall : ∀ j : Fin 5, det4 (X ∘ j.succAbove) = 0
  · refine Finset.sum_eq_zero fun j _ => ?_
    have : det4 (liftH ∘ (v ∘ j.succAbove)) = 0 := hall j
    rw [this, sign_zero]; simp
  push_neg at hall
  obtain ⟨j0, hD0⟩ := hall
  set l : Fin 5 → ℝ := fun j => (-1 : ℝ) ^ (j : ℕ) * det4 (X ∘ j.succAbove) with hl
  have hrel : ∑ k, l k • X k = 0 := plucker X
  obtain ⟨c, hc⟩ := exists_coords_of_det4_ne_zero hD0 (liftH p)
  set m : Fin 5 → ℝ := Fin.insertNth j0 0 c with hmdef
  have hm : ∑ k, m k • X k = liftH p := by
    rw [Fin.sum_univ_succAbove _ j0]
    simp only [m, Fin.insertNth_apply_same, zero_smul, zero_add, Fin.insertNth_apply_succAbove]
    exact hc
  have hsum : ∑ k, l k = 0 := by
    have := congrArg (fun Y : ℝ × ℂ × ℝ => Y.2.2) hrel
    simpa [Prod.snd_sum, X, liftH_c] using this
  have hl0 : l j0 ≠ 0 := mul_ne_zero (pow_ne_zero _ (by norm_num)) hD0
  obtain ⟨hpos, hneg⟩ := exists_pos_neg hsum hl0
  have hgen : Generic m l := generic_of_real fun i j hij t hi hj =>
    hp i j hij ⟨fun k => m k + t * l k, hi, hj, (sum_add_mul_smul X hm hrel t).symm⟩
  -- membership in a face's geodesic simplex is `OnFacet`
  have hmemF : ∀ j, p ∈ geodSimplex (Sum.inl ∘ (v ∘ j.succAbove)) ↔ OnFacet m l j := by
    intro j
    rw [onFacet_iff_real]
    constructor
    · rintro ⟨μ, hμ, hpμ⟩
      set ν : Fin 5 → ℝ := Fin.insertNth j 0 μ with hνdef
      have hν : ∑ k, ν k • X k = liftH p := by
        rw [Fin.sum_univ_succAbove _ j]
        simp only [ν, Fin.insertNth_apply_same, zero_smul, zero_add, Fin.insertNth_apply_succAbove]
        rw [hpμ]; rfl
      set s := (ν j0 - m j0) / l j0
      have hρ : ∑ k, (ν k - m k - s * l k) • X k = 0 := by
        simp only [sub_smul, Finset.sum_sub_distrib, mul_smul, ← Finset.smul_sum, hν, hm, hrel,
          smul_zero, sub_self]
      have hρ0 : ν j0 - m j0 - s * l j0 = 0 := by
        simp only [s]; rw [div_mul_cancel₀ _ hl0]; ring
      have hz := relation_eq_zero hD0 hρ hρ0
      have hνk : ∀ k, ν k = m k + s * l k := fun k => by
        have := congr_fun hz k; simp only [Pi.zero_apply] at this; linarith
      refine ⟨s, ?_, fun k => ?_⟩
      · rw [← hνk]; simp [ν]
      · rw [← hνk]
        by_cases hk : k = j
        · rw [hk]; simp [ν]
        · obtain ⟨a, rfl⟩ := Fin.exists_succAbove_eq hk
          simp only [ν, Fin.insertNth_apply_succAbove]; exact hμ a
    · rintro ⟨t, ht0, htpos⟩
      have hν := sum_add_mul_smul X hm hrel t
      refine ⟨fun a => m (j.succAbove a) + t * l (j.succAbove a), fun a => htpos _, ?_⟩
      rw [← hν, Fin.sum_univ_succAbove _ j, ht0, zero_smul, zero_add]
      rfl
  have key := sum_sign_mul_onFacet hpos hneg hgen
    (fun j => (geodSimplex (Sum.inl ∘ (v ∘ j.succAbove))).indicator 1 p)
    (fun j hF => Set.indicator_of_mem ((hmemF j).2 hF) _)
    (fun j hF => Set.indicator_of_notMem (fun h => hF ((hmemF j).1 h)) _)
  rw [← key]
  refine Finset.sum_congr rfl fun j _ => ?_
  have hsg : ((SignType.sign (l j) : SignType) : ℝ)
      = (-1) ^ (j : ℕ) * ((SignType.sign (det4 (liftH ∘ (v ∘ j.succAbove))) : SignType) : ℝ) :=
    coe_sign_neg_one_pow_mul _ _
  rw [hsg]

end QOU.HyperbolicVolume
