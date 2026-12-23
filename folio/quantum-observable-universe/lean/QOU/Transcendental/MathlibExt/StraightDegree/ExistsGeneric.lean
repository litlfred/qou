import MathlibExt.StraightDegree.DegreeGerm
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.GroupTheory.CosetCover

/-!
# Generic points near a point

Archimedean step: T3 exists_generic

In a geometry that fills its hyperplane locally, every neighbourhood of a point `x` contains points off any
finite number of given hyperplanes. So there is a proper filter that is finer than the neighbourhoods
of `x` and generic.

**Why.** Finitely many proper subspaces do not cover `ℝᵈ⁺¹`, so some `w` with `φ w = 1` is off all the
hyperplanes. On the segment from `L x` to `w` each functional is affine and not zero at the end, so it
has at most one zero, and points of the segment close to `L x` are off all the hyperplanes.
-/

set_option autoImplicit false

namespace MathlibExt.StraightDegree

open Set Filter Topology

/-- **Generic filters exist at every point.** -/
theorem Geom.Full.exists_generic {d : ℕ} {Y : Type*} [TopologicalSpace Y] {g : Geom d Y} (hg : g.Full)
    (x : Y) : ∃ l : Filter Y, NeBot l ∧ Near l x ∧ g.Generic l := by
  let S : {ψ : Fin (d + 1) → ℝ // ψ ≠ 0} → Set Y := fun ψ => {y | g.L y ⬝ᵥ ψ.1 ≠ 0}
  refine ⟨𝓝 x ⊓ ⨅ ψ, 𝓟 (S ψ), ?_, fun U hU hx => mem_inf_of_left (hU.mem_nhds hx), fun ψ hψ =>
    mem_inf_of_right (mem_iInf_of_mem ⟨ψ, hψ⟩ (mem_principal_self _))⟩
  refine inf_neBot_iff.2 fun {U} hU {V} hV => ?_
  obtain ⟨t, ht⟩ := (hasBasis_iInf_principal_finite S).mem_iff.1 hV
  obtain ⟨htf, htV⟩ := ht
  obtain ⟨W, hW, hxW, hWr⟩ := hg x
  rw [g.ind.nhds_eq_comap, mem_comap] at hU
  obtain ⟨T, hT, hTU⟩ := hU
  -- a point of the hyperplane off all the given hyperplanes
  obtain ⟨w, hw1, hwt⟩ : ∃ w : Fin (d + 1) → ℝ, g.φ w = 1 ∧ ∀ ψ ∈ t, w ⬝ᵥ ψ.1 ≠ 0 := by
    haveI := htf.to_subtype
    let K : Option t → Submodule ℝ (Fin (d + 1) → ℝ) := fun o =>
      o.elim (LinearMap.ker g.φ) fun ψ => LinearMap.ker (Fintype.linearCombination ℝ ψ.1.1)
    have hK : ∀ (ψ : t) (w : Fin (d + 1) → ℝ), w ∈ K (some ψ) ↔ w ⬝ᵥ ψ.1.1 = 0 := fun ψ w => by
      simp only [K, Option.elim, LinearMap.mem_ker, Fintype.linearCombination_apply, dotProduct,
        smul_eq_mul, mul_comm]
    have hne : ⋃ o, (K o : Set (Fin (d + 1) → ℝ)) ≠ univ := by
      intro h
      obtain ⟨o, htop⟩ := Subspace.exists_eq_top_of_iUnion_eq_univ h
      rcases o with _ | ψ
      · have : g.L x ∈ K none := htop ▸ Submodule.mem_top
        exact one_ne_zero ((g.φ_L x).symm.trans this)
      · refine ψ.1.2 (funext fun i => ?_)
        have : Pi.single i 1 ∈ K (some ψ) := htop ▸ Submodule.mem_top
        rw [hK] at this
        simpa using this
    obtain ⟨w, hw⟩ := (ne_univ_iff_exists_notMem _).1 hne
    simp only [mem_iUnion, not_exists] at hw
    have h0 : g.φ w ≠ 0 := hw none
    refine ⟨(g.φ w)⁻¹ • w, by rw [map_smul, smul_eq_mul, inv_mul_cancel₀ h0], fun ψ hψ h => ?_⟩
    rw [smul_dotProduct, smul_eq_mul] at h
    exact hw (some ⟨ψ, hψ⟩) ((hK _ _).2 ((mul_eq_zero.1 h).resolve_left (inv_ne_zero h0)))
  -- go from `L x` a little way towards it
  let f : ℝ → Fin (d + 1) → ℝ := fun s => g.L x + s • (w - g.L x)
  have hf : Continuous f := by fun_prop
  have hf0 : f 0 = g.L x := by simp [f]
  have h1 : ∀ᶠ s in 𝓝[≠] (0 : ℝ), f s ∈ W ∩ T := (hf.continuousAt.eventually
    (by rw [hf0]; exact inter_mem (hW.mem_nhds hxW) hT)).filter_mono nhdsWithin_le_nhds
  have h2 : ∀ᶠ s in 𝓝[≠] (0 : ℝ), ∀ ψ ∈ t, f s ⬝ᵥ ψ.1 ≠ 0 := by
    refine (eventually_all_finite htf).2 fun ψ hψ => ?_
    have e : ∀ s, f s ⬝ᵥ ψ.1 = g.L x ⬝ᵥ ψ.1 + s * (w ⬝ᵥ ψ.1 - g.L x ⬝ᵥ ψ.1) := fun s => by
      simp only [f, add_dotProduct, smul_dotProduct, sub_dotProduct, smul_eq_mul]
    by_cases ha : g.L x ⬝ᵥ ψ.1 = 0
    · filter_upwards [self_mem_nhdsWithin] with s hs h
      rw [e, ha, zero_add, sub_zero] at h
      exact (mul_eq_zero.1 h).elim hs (hwt ψ hψ)
    · have hc : Continuous fun s => f s ⬝ᵥ ψ.1 := by simp only [e]; fun_prop
      exact (hc.continuousAt.eventually_ne (by rw [hf0]; exact ha)).filter_mono nhdsWithin_le_nhds
  obtain ⟨s, ⟨hsW, hsT⟩, hst⟩ := (h1.and h2).exists
  obtain ⟨y, hy⟩ := hWr _ hsW (by simp [f, hw1, g.φ_L])
  refine ⟨y, hTU (by rw [mem_preimage, hy]; exact hsT), htV ?_⟩
  exact mem_iInter₂.2 fun ψ hψ => by show g.L y ⬝ᵥ ψ.1 ≠ 0; rw [hy]; exact hst ψ hψ

end MathlibExt.StraightDegree
