import QOU.Transcendental.HyperbolicVolume.Cocycle.SumSVolFaces
import QOU.Transcendental.HyperbolicVolume.MaxVolume.VolIdealTetLe

set_option autoImplicit false

/-!
# The signed volume of ideal tetrahedra is a cocycle

`iVol v` is the volume of the ideal tetrahedron with vertices `v₀, …, v₃` in `ℂ ∪ {∞}`, with the sign
of the orientation of the four null vectors. The alternating sum over the faces of five ideal points
is zero. The proof is that of `sum_sVol_faces` for points of `H³`; what changes is the positive
functional that shows that a linear relation between the vectors has coefficients of both signs.

Archimedean step: T3 `sum_iVol_faces`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **The signed volume** of the ideal tetrahedron with vertices `v₀, …, v₃`. -/
noncomputable def iVol (v : Fin 4 → Option ℂ) : ℝ :=
  ((SignType.sign (det4 (liftB ∘ v)) : SignType) : ℝ) * (H3.vol (idealTet v)).toReal

/-- **The cocycle identity for ideal vertices.** -/
theorem sum_iVol_faces (v : Fin 5 → Option ℂ) :
    ∑ j : Fin 5, (-1 : ℝ) ^ (j : ℕ) * iVol (v ∘ j.succAbove) = 0 := by
  set X := liftB ∘ v with hX
  -- the cones are measurable
  have hmeas : ∀ w : Fin 4 → Option ℂ, MeasurableSet (idealTet w) := by
    intro w
    have h1 : idealTet w = liftH ⁻¹' ⋃ n : ℕ,
        (fun μ : Fin 4 → ℝ => ∑ i, μ i • liftB (w i)) '' Icc 0 (fun _ => (n : ℝ)) := by
      ext p; simp only [idealTet, mem_setOf_eq, mem_preimage, mem_iUnion, mem_image]
      constructor
      · rintro ⟨μ, hμ, h⟩
        obtain ⟨n, hn⟩ := exists_nat_ge (∑ i, μ i)
        exact ⟨n, μ, ⟨fun i => hμ i, fun i =>
          (Finset.single_le_sum (fun j _ => hμ j) (Finset.mem_univ i)).trans hn⟩, h.symm⟩
      · rintro ⟨n, μ, hμ, h⟩; exact ⟨μ, hμ.1, h.symm⟩
    rw [h1]
    exact measurable_liftH (MeasurableSet.iUnion fun n =>
      ((isCompact_Icc).image (by fun_prop)).isClosed.measurableSet)
  have hfin : ∀ w : Fin 4 → Option ℂ, H3.vol (idealTet w) ≠ ⊤ :=
    fun w => ((vol_idealTet_le w).trans_lt ENNReal.ofReal_lt_top).ne
  have hae : ∀ᵐ p ∂H3.vol, ∀ i j, i ≠ j → p ∉ badSet X i j := by
    rw [ae_all_iff]; intro i; rw [ae_all_iff]; intro j
    by_cases hij : i = j
    · exact Filter.Eventually.of_forall fun p h => absurd hij h
    · filter_upwards [compl_mem_ae_iff.2 (vol_badSet X hij)] with p hp _ using hp
  -- the pointwise identity
  have hpt : ∀ p : H3, (∀ i j, i ≠ j → p ∉ badSet X i j) →
      ∑ j : Fin 5, ((-1 : ℝ) ^ (j : ℕ) * ((SignType.sign (det4 (liftB ∘ (v ∘ j.succAbove))) :
        SignType) : ℝ)) * (idealTet (v ∘ j.succAbove)).indicator 1 p = 0 := by
    intro p hp
    by_cases hall : ∀ j : Fin 5, det4 (X ∘ j.succAbove) = 0
    · refine Finset.sum_eq_zero fun j _ => ?_
      have : det4 (liftB ∘ (v ∘ j.succAbove)) = 0 := hall j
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
    -- the trace of a null vector is positive
    have hs : ∀ k, 0 < lin ![1, 0, 0, 1] (X k) := by
      intro k
      simp only [X, Function.comp]
      cases v k with
      | none => simp [lin, liftB]
      | some z => simp [lin, liftB]; positivity
    have hsum : ∑ k, l k * lin ![1, 0, 0, 1] (X k) = 0 := by
      rw [← lin_fsum, hrel, lin_zero]
    have hl0 : l j0 ≠ 0 := mul_ne_zero (pow_ne_zero _ (by norm_num)) hD0
    obtain ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ := exists_pos_neg hsum (mul_ne_zero hl0 (hs j0).ne')
    have hpos : ∃ i, 0 < l i := ⟨a, (pos_iff_pos_of_mul_pos ha).2 (hs a)⟩
    have hneg : ∃ i, l i < 0 := ⟨b, by
      by_contra h
      exact absurd hb (not_lt.2 (mul_nonneg (not_lt.1 h) (hs b).le))⟩
    have hgen : Generic m l := generic_of_real fun i j hij t hi hj =>
      hp i j hij ⟨fun k => m k + t * l k, hi, hj, (sum_add_mul_smul X hm hrel t).symm⟩
    have hmemF : ∀ j, p ∈ idealTet (v ∘ j.succAbove) ↔ OnFacet m l j := by
      intro j
      rw [onFacet_iff_real]
      constructor
      · rintro ⟨μ, hμ, hpμ⟩
        set ν : Fin 5 → ℝ := Fin.insertNth j 0 μ with hνdef
        have hν : ∑ k, ν k • X k = liftH p := by
          rw [Fin.sum_univ_succAbove _ j]
          simp only [ν, Fin.insertNth_apply_same, zero_smul, zero_add,
            Fin.insertNth_apply_succAbove]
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
      (fun j => (idealTet (v ∘ j.succAbove)).indicator 1 p)
      (fun j hF => Set.indicator_of_mem ((hmemF j).2 hF) _)
      (fun j hF => Set.indicator_of_notMem (fun h => hF ((hmemF j).1 h)) _)
    rw [← key]
    refine Finset.sum_congr rfl fun j _ => ?_
    have hsg : ((SignType.sign (l j) : SignType) : ℝ)
        = (-1) ^ (j : ℕ) * ((SignType.sign (det4 (liftB ∘ (v ∘ j.succAbove))) : SignType) : ℝ) :=
      coe_sign_neg_one_pow_mul _ _
    rw [hsg]
  calc ∑ j : Fin 5, (-1 : ℝ) ^ (j : ℕ) * iVol (v ∘ j.succAbove)
      = ∑ j : Fin 5, ∫ p, ((-1 : ℝ) ^ (j : ℕ) * ((SignType.sign (det4 (liftB ∘ (v ∘ j.succAbove))) :
          SignType) : ℝ)) * (idealTet (v ∘ j.succAbove)).indicator 1 p ∂H3.vol := by
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [integral_const_mul, integral_indicator_one (hmeas _), iVol, Measure.real]; ring
    _ = ∫ p, ∑ j : Fin 5, ((-1 : ℝ) ^ (j : ℕ) * ((SignType.sign (det4 (liftB ∘ (v ∘ j.succAbove))) :
          SignType) : ℝ)) * (idealTet (v ∘ j.succAbove)).indicator 1 p ∂H3.vol :=
        (integral_finset_sum _ fun j _ => ((integrable_indicator_iff (hmeas _)).2
          (integrableOn_const (hfin _))).const_mul _).symm
    _ = 0 := integral_eq_zero_of_ae (hae.mono fun p hp => hpt p hp)

end QOU.HyperbolicVolume
