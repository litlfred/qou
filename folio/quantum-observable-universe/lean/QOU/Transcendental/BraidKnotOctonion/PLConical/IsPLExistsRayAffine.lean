import QOU.Transcendental.BraidKnotOctonion.PLConical
import BraidKnotOctonion.PLMaps
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Topology.Order.Basic

/-!
# `PLConical`, step 2 of 3: `IsPL.exists_ray_affine`

Split from `QOU.Transcendental.BraidKnotOctonion.PLConical` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 IsPL.exists_ray_affine
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Filter Topology
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]


/-- A PL map is affine along every short ray from a point: there is `δ > 0` such that for every
direction `u` with `‖u‖ ≤ 1` some linear map `ℓ` gives `f (p + s • u) = f p + s • ℓ u` for all
`s ∈ [0, δ]`. -/
theorem IsPL.exists_ray_affine [FiniteDimensional ℝ E] {f : E → F} (hf : IsPL ℝ f) (p : E) :
    ∃ δ > 0, ∀ u : E, ‖u‖ ≤ 1 → ∃ ℓ : E →ₗ[ℝ] F,
      ∀ s ∈ Icc (0 : ℝ) δ, f (p + s • u) = f p + s • ℓ u := by
  obtain ⟨ι, _, K, A, hK, hKu, hfA⟩ := hf
  choose κ inst ψ ρ hKeq using hK
  -- a uniform ray time for every piece containing `p`
  have hδi : ∀ i, ∀ᶠ δ in 𝓝[>] (0 : ℝ), p ∈ K i → ∀ u : E, ‖u‖ ≤ 1 →
      (∀ j, ψ i j p = ρ i j → ψ i j u ≤ 0) → ∀ s ∈ Icc (0 : ℝ) δ, p + s • u ∈ K i := by
    intro i
    haveI := inst i
    by_cases hpi : p ∈ K i
    · have hp' : ∀ j, ψ i j p ≤ ρ i j := by
        have := hpi; rw [hKeq i] at this; exact this
      obtain ⟨δ₀, hδ₀, hray⟩ := exists_ray_mem_polyhedron (ψ i) (ρ i) p hp'
      have hev : ∀ᶠ δ in 𝓝[>] (0 : ℝ), δ ≤ δ₀ :=
        (eventually_le_nhds hδ₀).filter_mono nhdsWithin_le_nhds
      refine hev.mono fun δ hδ _ u hu hact s hs => ?_
      rw [hKeq i]
      exact hray u hu hact s ⟨hs.1, hs.2.trans hδ⟩
    · exact Eventually.of_forall fun δ h => absurd h hpi
  obtain ⟨δ, hδ, hδpos⟩ := ((eventually_all.mpr hδi).and self_mem_nhdsWithin).exists
  refine ⟨δ, hδpos, fun u hu => ?_⟩
  -- some piece contains points `p + s • u` for arbitrarily small `s > 0`
  have hfreq : ∃ i, ∃ᶠ s in 𝓝[>] (0 : ℝ), p + s • u ∈ K i := by
    by_contra hno
    push_neg at hno
    have hall : ∀ᶠ s in 𝓝[>] (0 : ℝ), ∀ i, p + s • u ∉ K i :=
      eventually_all.mpr fun i => (not_frequently.mp (hno i))
    obtain ⟨s, hs⟩ := hall.exists
    have hmem : p + s • u ∈ ⋃ i, K i := hKu ▸ mem_univ _
    obtain ⟨i, hi⟩ := mem_iUnion.mp hmem
    exact hs i hi
  obtain ⟨i, hi⟩ := hfreq
  haveI := inst i
  -- `p` lies in that piece (it is closed)
  have htend : Tendsto (fun s : ℝ => p + s • u) (𝓝[>] 0) (𝓝 p) := by
    have : Tendsto (fun s : ℝ => p + s • u) (𝓝 0) (𝓝 (p + (0 : ℝ) • u)) :=
      ((continuous_const.add (continuous_id.smul continuous_const)).tendsto 0)
    rw [zero_smul, add_zero] at this
    exact this.mono_left nhdsWithin_le_nhds
  have hpK : p ∈ K i := by
    have hcl : IsClosed (K i) := by
      rw [hKeq i]; simp only [setOf_forall]
      exact isClosed_iInter fun j =>
        isClosed_le (LinearMap.continuous_of_finiteDimensional (ψ i j)) continuous_const
    exact hcl.mem_of_frequently_of_tendsto hi htend
  -- the direction obeys the constraints active at `p`
  have hact : ∀ j, ψ i j p = ρ i j → ψ i j u ≤ 0 := by
    intro j hj
    obtain ⟨s, hsK, hspos⟩ := (hi.and_eventually self_mem_nhdsWithin).exists
    have hsK' := hsK
    rw [hKeq i] at hsK'
    have h1 := hsK' j
    rw [map_add, map_smul, smul_eq_mul, hj] at h1
    have h2 : s * ψ i j u ≤ 0 := by linarith
    exact nonpos_of_mul_nonpos_right h2 (by simpa using hspos)
  refine ⟨(A i).linear, fun s hs => ?_⟩
  have hmem := hδ i hpK u hu hact s hs
  rw [hfA i hmem, hfA i hpK, affine_apply_eq ℝ (A i) (p + s • u), affine_apply_eq ℝ (A i) p, map_add,
    map_smul]
  abel


end QOU.MathlibExt.PL
