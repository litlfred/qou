/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.ProjectiveZeros.ExistsChart
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Topology.Connected.Clopen

set_option autoImplicit false

/-!
# Connected projective curves: `isConnected_of_function`

Archimedean step: T3 `isConnected_of_function`
-/

open MvPolynomial Topology ContDiff

namespace ProjectiveZeros

/-- **A criterion for a smooth projective curve to be connected.** Suppose that a function `f` on the curve is holomorphic outside one
point `x₁`, and that it takes each value finitely often. Then the curve is connected.

*Proof.* Let `s` be open, closed and nonempty without `x₁`. It is compact, so `|f|` has a maximum on `s`. By the maximum principle `f` is
constant near this point, and it takes the value infinitely often. ∎ -/
theorem isConnected_of_function {m : ℕ} {P : Fin m → MvPolynomial (Fin (m + 2)) ℂ} (hP : ∀ j, ∃ d, (P j).IsHomogeneous d)
    (hs : ∀ v : Fin (m + 2) → ℂ, v ≠ 0 → (∀ j, eval v (P j) = 0) → Module.finrank ℂ (tangent P v) ≤ 2) (x₁ : zeros (Set.range P))
    (f : zeros (Set.range P) → ℂ) (hf : ∀ x, x ≠ x₁ → ∀ l, x.1 l l ≠ 0 → ∃ R : (Fin (m + 2) → ℂ) → ℂ, AnalyticAt ℂ R (aff l x) ∧
      ∀ᶠ y in 𝓝 x, f y = R (aff l y)) (hfin : ∀ c, (f ⁻¹' {c}).Finite) : IsConnected (zeros (Set.range P)) := by
  have hI : ∀ p ∈ Set.range P, ∃ d, p.IsHomogeneous d := Set.forall_mem_range.2 hP
  haveI : CompactSpace (zeros (Set.range P)) := isCompact_iff_compactSpace.1 (isCompact_zeros hI)
  have key : ∀ s : Set (zeros (Set.range P)), IsClopen s → x₁ ∉ s → s = ∅ := by
    intro s hs1 hx1
    by_contra hne
    have hne' : ∀ x ∈ s, x ≠ x₁ := fun x hx h => hx1 (h ▸ hx)
    have hcont : ContinuousOn f s := fun x hx => by
      obtain ⟨l, hl⟩ := exists_ne_zero x
      obtain ⟨R, hR, h1⟩ := hf x (hne' x hx) l hl
      have h2 : ContinuousAt (aff l) x := (continuousOn_aff l).continuousAt ((isOpen_coord l).mem_nhds hl)
      exact ((ContinuousAt.comp (f := aff l) hR.continuousAt h2).congr (h1.mono fun y hy => hy.symm)).continuousWithinAt
    obtain ⟨p, hp, hmax⟩ := hs1.1.isCompact.exists_isMaxOn (Set.nonempty_iff_ne_empty.2 hne) hcont.norm
    obtain ⟨l, i, e, g, hpe, he, hg, -⟩ := exists_chart hP hs p
    obtain ⟨R, hR, h1⟩ := hf p (hne' p hp) l (he p hpe).1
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
    have h4 := Complex.eventually_eq_of_isLocalMax_norm (f := fun z => f (e.symm z)) (c := e p)
      (h3.eventually_analyticAt.mono fun z hz => hz.differentiableAt) (by
        filter_upwards [hsymm.eventually (hs1.2.mem_nhds hp)] with z h5
        simp only [Function.comp_apply, e.left_inv hpe]
        exact hmax h5)
    have h5 := infinite_of_mem_nhds _ (Filter.inter_mem h4 (e.open_target.mem_nhds hz))
    refine (Set.Infinite.image (f := e.symm) (fun z hz w hw h => ?_) h5) ((hfin (f (e.symm (e p)))).subset ?_)
    · exact e.symm.injOn hz.2 hw.2 h
    · rintro _ ⟨z, h6, rfl⟩
      exact h6.1
  refine isConnected_iff_connectedSpace.2 { toPreconnectedSpace := preconnectedSpace_iff_clopen.2 fun s hs1 => ?_, toNonempty := ⟨x₁⟩ }
  by_cases h : x₁ ∈ s
  · exact .inr (Set.compl_empty_iff.1 (key sᶜ hs1.compl fun h' => h' h))
  · exact .inl (key s hs1 h)

end ProjectiveZeros
