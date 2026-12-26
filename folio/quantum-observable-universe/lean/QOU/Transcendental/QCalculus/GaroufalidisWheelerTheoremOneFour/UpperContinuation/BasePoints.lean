/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.UpperContinuation.JVnAna

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `base_points`

Continuation of the state integral to all parameters, for `τ` in the upper half plane.

Archimedean step: T3 `base_points`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem base_points [Nonempty ι] (k : PlaneIdx ι) (hk : ¬ TruePole k) (x : StateParam ι) (hx : x ∈ UpperPart ι) :
    ∃ y, planeMap k y = planeConst k ∧ (∀ k', planeMap k' y = planeConst k' → k' = k) ∧ ExtendsAt residueSum (planeUnion planeMap planeConst) y ∧ ∀ t : ℂ, x + t • (y - x) ∈ UpperPart ι := by
  obtain ⟨x, τ⟩ := x
  have hτ : 0 < τ.im := hx
  obtain ⟨d, y, hR, hy⟩ := exists_reg hτ hk
  obtain ⟨f, hf⟩ := not_tr_planeForm hk
  obtain ⟨w, hw⟩ : ∃ w, linForm (.inl f) w = 1 := by
    obtain ⟨w, hw⟩ := DFunLike.ne_iff.1 (linForm_ne (.inl f : LinForm ι))
    exact ⟨(linForm (.inl f) w)⁻¹ • w, by rw [map_smul, smul_eq_mul, inv_mul_cancel₀ (by simpa using hw)]⟩
  obtain ⟨v', hv'⟩ := exists_dir (Finset.univ.erase (.inl f : LinForm ι)) (φ := fun f' => linForm f' - (linForm f' w) • linForm (.inl f)) fun f' hf' h0 => by
    obtain ⟨u, h1, h2⟩ := indep f f' (Finset.ne_of_mem_erase hf')
    have := DFunLike.congr_fun h0 u
    simp only [ContinuousLinearMap.sub_apply, ContinuousLinearMap.smul_apply, h1, smul_zero, sub_zero] at this
    exact h2 this
  set v := v' - (linForm (.inl f) v') • w
  have hv0 : linForm (.inl f) v = 0 := by simp [v, hw]
  have hv1 : ∀ f', f' ≠ .inl f → linForm f' v ≠ 0 := fun f' hf' => by
    have := hv' f' (Finset.mem_erase.2 ⟨hf', Finset.mem_univ _⟩)
    convert this using 1
    simp only [v, map_sub, map_smul, smul_eq_mul, ContinuousLinearMap.sub_apply, ContinuousLinearMap.smul_apply]; ring
  have h0 : ContinuousAt (fun t : ℂ => ((y + t • v, τ) : StateParam ι)) 0 := by fun_prop
  have h1 := h0.tendsto
  simp only [zero_smul, add_zero] at h1
  have h2 : ∀ᶠ t : ℂ in 𝓝[≠] 0, ∀ k', planeMap k' ((y + t • v, τ) : StateParam ι) = planeConst k' → k' = k := by
    filter_upwards [(h1.eventually (arr.loc _ (show ((y, τ) : StateParam ι) ∈ UpperPart ι from hτ))).filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with t ht ht0 k' hk'
    have h3 := ht k' hk'
    by_contra hne
    have hff : planeForm k' ≠ .inl f := fun h => hne (same_planeForm (p := (y, τ)) hτ.ne' h3 hy (h.trans hf.symm))
    rw [planeMap_eq_iff] at hk'
    simp only [map_add, map_smul, smul_eq_mul] at hk'
    rw [(planeMap_eq_iff k' (y, τ)).1 h3, add_eq_left] at hk'
    exact mul_ne_zero ht0 (hv1 _ hff) hk'
  obtain ⟨t, h3, h4⟩ := (h2.and ((h1.eventually hR.eventually_p).filter_mono nhdsWithin_le_nhds)).exists
  refine ⟨(y + t • v, τ), ?_, h3, ⟨_, JVn_ana h4, ext_of_reg h4⟩, fun s => ?_⟩
  · rw [planeMap_eq_iff] at hy ⊢
    simp only [map_add, map_smul, smul_eq_mul]; rw [hf] at hy ⊢; rw [hv0, mul_zero, add_zero]; exact hy
  · simpa [UpperPart] using hτ

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
