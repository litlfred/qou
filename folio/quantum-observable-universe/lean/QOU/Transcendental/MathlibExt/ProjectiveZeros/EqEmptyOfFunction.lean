/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.ProjectiveZeros.ExistsChart
import Mathlib.Analysis.Complex.AbsMax

set_option autoImplicit false

/-!
# Projective curves: `eq_empty_of_function`


Archimedean step: T3 `eq_empty_of_function`
-/

open MvPolynomial Topology ContDiff

namespace ProjectiveZeros

/-- **A holomorphic function with finite fibres.** Let `s` be an open and closed part of a smooth projective curve. If a function `f` is
holomorphic on `s` and takes each value finitely often there, then `s` is empty. -/
theorem eq_empty_of_function {m : ℕ} {P : Fin m → MvPolynomial (Fin (m + 2)) ℂ} (hP : ∀ j, ∃ d, (P j).IsHomogeneous d)
    (hs : ∀ v : Fin (m + 2) → ℂ, v ≠ 0 → (∀ j, eval v (P j) = 0) → Module.finrank ℂ (tangent P v) ≤ 2) {s : Set (zeros (Set.range P))}
    (hs1 : IsClopen s) (f : zeros (Set.range P) → ℂ) (hf : ∀ x ∈ s, ∀ l, x.1 l l ≠ 0 → ∃ R : (Fin (m + 2) → ℂ) → ℂ,
      AnalyticAt ℂ R (aff l x) ∧ ∀ᶠ y in 𝓝 x, f y = R (aff l y)) (hfin : ∀ c, (s ∩ f ⁻¹' {c}).Finite) : s = ∅ := by
  have hI : ∀ p ∈ Set.range P, ∃ d, p.IsHomogeneous d := Set.forall_mem_range.2 hP
  haveI : CompactSpace (zeros (Set.range P)) := isCompact_iff_compactSpace.1 (isCompact_zeros hI)
  by_contra hne
  have hcont : ContinuousOn f s := fun x hx => by
    obtain ⟨l, hl⟩ := exists_ne_zero x
    obtain ⟨R, hR, h1⟩ := hf x hx l hl
    have h2 : ContinuousAt (aff l) x := (continuousOn_aff l).continuousAt ((isOpen_coord l).mem_nhds hl)
    exact ((ContinuousAt.comp (f := aff l) hR.continuousAt h2).congr (h1.mono fun y hy => hy.symm)).continuousWithinAt
  obtain ⟨p, hp, hmax⟩ := hs1.1.isCompact.exists_isMaxOn (Set.nonempty_iff_ne_empty.2 hne) hcont.norm
  obtain ⟨l, i, e, g, hpe, he, hg, -⟩ := exists_chart hP hs p
  obtain ⟨R, hR, h1⟩ := hf p hp l (he p hpe).1
  have hz := e.map_source hpe
  have hsymm : Filter.Tendsto e.symm (𝓝 (e p)) (𝓝 p) := by
    have := e.continuousAt_symm hz
    rwa [ContinuousAt, e.left_inv hpe] at this
  have h2 : ∀ᶠ z in 𝓝 (e p), f (e.symm z) = R (g z) := by
    filter_upwards [hsymm.eventually h1, e.open_target.mem_nhds hz] with z h3 h4
    have h5 := (he _ (e.map_target h4)).2.2
    rw [e.right_inv h4] at h5
    rw [h3, h5]
  have h3 : AnalyticAt ℂ (fun z => f (e.symm z)) (e p) := by
    refine AnalyticAt.congr ?_ (h2.mono fun z hz => hz.symm)
    have hg' := hg _ hz
    exact AnalyticAt.comp (g := R) (f := g) (by rw [(he p hpe).2.2]; exact hR) hg'
  have hsn : ∀ᶠ z in 𝓝 (e p), e.symm z ∈ s := hsymm.eventually (hs1.2.mem_nhds hp)
  have h4 := Complex.eventually_eq_of_isLocalMax_norm (f := fun z => f (e.symm z)) (c := e p)
    (h3.eventually_analyticAt.mono fun z hz => hz.differentiableAt) (by
      filter_upwards [hsn] with z h5
      simp only [Function.comp_apply, e.left_inv hpe]
      exact hmax h5)
  have h5 := infinite_of_mem_nhds _ (Filter.inter_mem (Filter.inter_mem h4 hsn) (e.open_target.mem_nhds hz))
  refine (Set.Infinite.image (f := e.symm) (fun z hz w hw h => ?_) h5) ((hfin (f (e.symm (e p)))).subset ?_)
  · exact e.symm.injOn hz.2 hw.2 h
  · rintro _ ⟨z, h6, rfl⟩
    exact ⟨h6.1.2, h6.1.1⟩

end ProjectiveZeros
