/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLMaps
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Topology.Order.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# PL maps are locally conical (issue #8902, stage 2: general position)

The general-position argument for PL ambient isotopies works one point at a time: near any point
`p`, a PL map agrees with its value at `p` plus a positively homogeneous map. So the local picture
at a point is the same at every small scale, and only finitely many local pictures occur.

## What is a THEOREM here

* `exists_ray_mem_polyhedron` — if `p` lies in `{x | ∀ j, φ j x ≤ r j}`, there is `δ > 0` such
  that every ray from `p` whose direction `u` (with `‖u‖ ≤ 1`) satisfies `φ j u ≤ 0` for the
  constraints active at `p` stays in the polyhedron for times in `[0, δ]`.
* `IsPL.exists_conical` — for a PL map `f` and a point `p` there are `δ > 0` and a map `C` with
  `C (c • v) = c • C v` for `c ≥ 0`, such that `f (p + v) = f p + C v` whenever `‖v‖ ≤ δ`.

## What is NOT proved here

* The general-position statement for PL isotopies, and the gluing at event times.
-/

namespace QOU.MathlibExt.PL

open Set Filter Topology

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

/-- **Rays stay in a polyhedron for a uniform time.** If `p` satisfies every constraint, rays from
`p` whose direction obeys the constraints active at `p` stay inside for times in `[0, δ]`, with one
`δ` for every direction of norm at most `1`. -/
theorem exists_ray_mem_polyhedron [FiniteDimensional ℝ E] {κ : Type} [Fintype κ]
    (φ : κ → E →ₗ[ℝ] ℝ) (r : κ → ℝ)
    (p : E) (hp : ∀ j, φ j p ≤ r j) :
    ∃ δ > 0, ∀ u : E, ‖u‖ ≤ 1 → (∀ j, φ j p = r j → φ j u ≤ 0) →
      ∀ s ∈ Icc (0 : ℝ) δ, ∀ j, φ j (p + s • u) ≤ r j := by
  let φc : κ → E →L[ℝ] ℝ := fun j => LinearMap.toContinuousLinearMap (φ j)
  have hφc : ∀ j x, φc j x = φ j x := fun _ _ => rfl
  have hj : ∀ j, ∀ᶠ δ in 𝓝[>] (0 : ℝ), φ j p < r j → δ * ‖φc j‖ ≤ r j - φ j p := by
    intro j
    by_cases h : φ j p < r j
    · have ht : Tendsto (fun δ : ℝ => δ * ‖φc j‖) (𝓝 0) (𝓝 0) := by
        have := (tendsto_id : Tendsto (fun δ : ℝ => δ) (𝓝 0) (𝓝 0)).mul_const ‖φc j‖
        simpa only [zero_mul, id_eq] using this
      have hev := (ht.eventually (gt_mem_nhds (sub_pos.mpr h)))
      exact (hev.filter_mono nhdsWithin_le_nhds).mono fun δ hδ _ => hδ.le
    · exact Eventually.of_forall fun δ h' => absurd h' h
  obtain ⟨δ, hδ, hδpos⟩ :=
    ((eventually_all.mpr hj).and self_mem_nhdsWithin).exists
  refine ⟨δ, hδpos, fun u hu hact s hs j => ?_⟩
  rw [map_add, map_smul, smul_eq_mul]
  by_cases ha : φ j p = r j
  · have := mul_nonpos_of_nonneg_of_nonpos hs.1 (hact j ha)
    linarith
  · have hlt : φ j p < r j := lt_of_le_of_ne (hp j) ha
    have h1 : φ j u ≤ ‖φc j‖ := by
      rw [← hφc]
      calc φc j u ≤ |φc j u| := le_abs_self _
        _ = ‖φc j u‖ := (Real.norm_eq_abs _).symm
        _ ≤ ‖φc j‖ * ‖u‖ := (φc j).le_opNorm u
        _ ≤ ‖φc j‖ * 1 := mul_le_mul_of_nonneg_left hu (norm_nonneg _)
        _ = ‖φc j‖ := mul_one _
    have h2 : s * φ j u ≤ δ * ‖φc j‖ :=
      calc s * φ j u ≤ s * ‖φc j‖ := mul_le_mul_of_nonneg_left h1 hs.1
        _ ≤ δ * ‖φc j‖ := mul_le_mul_of_nonneg_right hs.2 (norm_nonneg _)
    have h3 := hδ j hlt
    linarith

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
      eventually_all.mpr fun i => hno i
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

/-- **PL maps are locally conical.** Near any point `p`, a PL map is its value at `p` plus a
positively homogeneous map. -/
theorem IsPL.exists_conical [FiniteDimensional ℝ E] {f : E → F} (hf : IsPL ℝ f) (p : E) :
    ∃ δ > 0, ∃ C : E → F, (∀ c : ℝ, 0 ≤ c → ∀ v, C (c • v) = c • C v) ∧
      ∀ v : E, ‖v‖ ≤ δ → f (p + v) = f p + C v := by
  obtain ⟨δ, hδ, hray⟩ := hf.exists_ray_affine p
  -- along the ray through `u`, `f (p + s • u) - f p` is linear in `s ∈ [0, δ]`
  have hlin : ∀ u : E, ‖u‖ ≤ 1 → ∀ s ∈ Icc (0 : ℝ) δ,
      f (p + s • u) - f p = (s / δ) • (f (p + δ • u) - f p) := by
    intro u hu s hs
    obtain ⟨ℓ, hℓ⟩ := hray u hu
    rw [hℓ s hs, hℓ δ ⟨hδ.le, le_rfl⟩, add_sub_cancel_left, add_sub_cancel_left, smul_smul,
      div_mul_cancel₀ s hδ.ne']
  refine ⟨δ, hδ, fun v => (‖v‖ / δ) • (f (p + (δ / ‖v‖) • v) - f p), ?_, ?_⟩
  · intro c hc v
    dsimp only
    rcases hc.lt_or_eq with hc | rfl
    · rw [norm_smul, Real.norm_of_nonneg hc.le, smul_smul, smul_smul]
      congr 1
      · ring
      · rw [mul_comm c ‖v‖, ← div_div, div_mul_cancel₀ _ hc.ne']
    · simp
  · intro v hv
    rcases eq_or_ne v 0 with rfl | hv0
    · simp
    have hn : 0 < ‖v‖ := norm_pos_iff.mpr hv0
    set u : E := ‖v‖⁻¹ • v with hu_def
    have hu : ‖u‖ ≤ 1 := by
      rw [hu_def, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn.ne']
    have hvu : v = ‖v‖ • u := by rw [hu_def, smul_smul, mul_inv_cancel₀ hn.ne', one_smul]
    have hδu : (δ / ‖v‖) • v = δ • u := by
      rw [hu_def, smul_smul, div_eq_mul_inv]
    have key := hlin u hu ‖v‖ ⟨hn.le, hv⟩
    rw [← hvu] at key
    dsimp only
    rw [hδu, ← key]
    abel

end QOU.MathlibExt.PL
