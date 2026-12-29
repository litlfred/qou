import QOU.Transcendental.QCalculus.ExtendedBloch.BranchLift

/-!
# The Rogers dilogarithm on the cover of `ℂ ∖ {0,1}`, in logarithmic coordinates: `exists_local`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- **Local structure.** Near every point of the cover the coordinates `a`, `b` are analytic
functions of `z` and the Rogers dilogarithm is the class of an analytic function `r`, with
`a' = 1/z`, `b' = 1/(1−z)` and `r' = ½ (b/z − a/(1−z))`. -/
theorem exists_local {z₀ a₀ b₀ : ℂ} (h : IsLift (z₀, a₀, b₀)) :
    ∃ a b r : ℂ → ℂ, a z₀ = a₀ ∧ b z₀ = b₀ ∧ ∀ᶠ z in 𝓝 z₀,
      HasDerivAt a z⁻¹ z ∧ HasDerivAt b (1 - z)⁻¹ z ∧
      HasDerivAt r ((b z * z⁻¹ - a z * (1 - z)⁻¹) / 2) z ∧
      IsLift (z, a z, b z) ∧ rog (z, a z, b z) = cls (r z) := by
  obtain ⟨h0, h1, ⟨p, hp⟩, q, hq⟩ := h
  simp only at h0 h1 hp hq
  have h1' : 1 - z₀ ≠ 0 := sub_ne_zero.mpr (Ne.symm h1)
  have hsub : ContinuousAt (fun z : ℂ => 1 - z) z₀ :=
    (continuous_const.sub continuous_id).continuousAt
  have e0 : ∀ᶠ z in 𝓝 z₀, z ≠ 0 := isOpen_ne.mem_nhds h0
  have e1 : ∀ᶠ z in 𝓝 z₀, z ≠ 1 := isOpen_ne.mem_nhds h1
  have near : ∀ {u : ℂ}, u ≠ 0 → ∀ᶠ z in 𝓝 u, z / u ∈ slitPlane := fun {u} h => by
    have hc : ContinuousAt (fun z : ℂ => z / u) u := (continuous_id.div_const u).continuousAt
    refine hc.eventually_mem (isOpen_slitPlane.mem_nhds ?_)
    simp [div_self h]
  have e2 := near h0
  have e3 : ∀ᶠ z in 𝓝 z₀, (1 - z) / (1 - z₀) ∈ slitPlane :=
    hsub.eventually (near h1')
  have hinner : ∀ z : ℂ, HasDerivAt (fun w : ℂ => 1 - w) (-1) z := fun z => by
    simpa using (hasDerivAt_const z (1 : ℂ)).fun_sub (hasDerivAt_id' z)
  have hq' : -b₀ = log (1 - z₀) + (-q : ℤ) * (Real.pi * I) := by
    rw [hq]; push_cast; ring
  -- the coordinates
  have hlift : ∀ z : ℂ, z ≠ 0 → z ≠ 1 →
      IsLift (z, log (z / z₀) + a₀, -(log ((1 - z) / (1 - z₀)) + -b₀)) := by
    intro z hz hz1
    obtain ⟨n, hn⟩ := branch_lift h0 hz hp
    obtain ⟨m, hm⟩ := branch_lift h1' (sub_ne_zero.mpr (Ne.symm hz1)) hq'
    refine ⟨hz, hz1, ⟨n, hn⟩, -m, ?_⟩
    simp only
    rw [hm]
    push_cast
    ring
  have hda : ∀ z : ℂ, z / z₀ ∈ slitPlane → ∀ c : ℂ,
      HasDerivAt (fun w => log (w / z₀) + c) z⁻¹ z := fun z hz c => hasDerivAt_branch h0 hz
  have hdv : ∀ z : ℂ, (1 - z) / (1 - z₀) ∈ slitPlane → ∀ c : ℂ,
      HasDerivAt (fun w => log ((1 - w) / (1 - z₀)) + c) (-(1 - z)⁻¹) z := fun z hz c => by
    have := (hasDerivAt_branch (c := c) h1' hz).comp z (hinner z)
    simpa [Function.comp_def] using this
  by_cases hc : z₀ ∈ notCut
  · have e4 : ∀ᶠ z in 𝓝 z₀, z ∈ notCut := by
      have : ∀ᶠ z in 𝓝 z₀, 1 - z ∈ slitPlane :=
        hsub.eventually_mem (isOpen_slitPlane.mem_nhds (one_sub_mem_slitPlane_iff.mpr hc))
      exact this.mono fun z hz => one_sub_mem_slitPlane_iff.mp hz
    refine ⟨fun z => log (z / z₀) + a₀, fun z => -(log ((1 - z) / (1 - z₀)) + -b₀),
      fun z => cLiTwoExt z + ((log (z / z₀) + a₀) * log (1 - z)
        + -(log ((1 - z) / (1 - z₀)) + -b₀) * (log (z / z₀) + log z₀)
        + (log (z / z₀) + log z₀) * log (1 - z)) / 2 - (Real.pi : ℂ) ^ 2 / 6, ?_, ?_, ?_⟩
    · simp [div_self h0]
    · simp [div_self h1']
    filter_upwards [e0, e1, e2, e3, e4] with z hz0 hz1 hz2 hz3 hz4
    have hz1' : 1 - z ≠ 0 := sub_ne_zero.mpr (Ne.symm hz1)
    have hb : HasDerivAt (fun z => -(log ((1 - z) / (1 - z₀)) + -b₀)) (1 - z)⁻¹ z := by
      have hn := (hdv z hz3 (-b₀)).neg
      rw [neg_neg] at hn
      exact hn
    have hlog : HasDerivAt (fun w : ℂ => log (1 - w)) (-((1 - z)⁻¹)) z := by
      simpa [Function.comp_def] using
        (hasDerivAt_log (one_sub_mem_slitPlane_iff.mpr hz4)).comp z (hinner z)
    refine ⟨hda z hz2 _, hb, ?_, hlift z hz0 hz1, ?_⟩
    · have hli := hasDerivAt_cLiTwoExt' hz4 hz0
      have := (hli.add (((((hda z hz2 a₀).mul hlog).add (hb.mul (hda z hz2 (log z₀)))).add
        ((hda z hz2 (log z₀)).mul hlog)).div_const 2)).sub_const ((Real.pi : ℂ) ^ 2 / 6)
      refine this.congr_deriv ?_
      field_simp
      ring
    · refine rog_of_notCut (hlift z hz0 hz1) hz4 ?_
      rw [exp_branch h0 hz0, exp_log h0, div_mul_cancel₀ _ h0]
  · have hre : z₀.im = 0 ∧ 1 ≤ z₀.re := by
      rw [mem_notCut_iff] at hc
      push_neg at hc
      exact hc
    have hs0 : z₀ ∈ slitPlane := Or.inl (by linarith [hre.2])
    have hre' : 1 < z₀.re := by
      refine lt_of_le_of_ne hre.2 fun h => h1 ?_
      exact Complex.ext h.symm hre.1
    have e4 : ∀ᶠ z in 𝓝 z₀, z ∈ slitPlane := isOpen_slitPlane.mem_nhds hs0
    have e5 : ∀ᶠ z in 𝓝 z₀, 1 - z ∈ notCut :=
      e4.mono fun z hz => one_sub_mem_slitPlane_iff.mp (by simpa using hz)
    refine ⟨fun z => log (z / z₀) + a₀, fun z => -(log ((1 - z) / (1 - z₀)) + -b₀),
      fun z => -cLiTwoExt (1 - z) + ((log (z / z₀) + a₀) * (log ((1 - z) / (1 - z₀)) + log (1 - z₀))
        + -(log ((1 - z) / (1 - z₀)) + -b₀) * log z
        - log z * (log ((1 - z) / (1 - z₀)) + log (1 - z₀))) / 2, ?_, ?_, ?_⟩
    · simp [div_self h0]
    · simp [div_self h1']
    filter_upwards [e0, e1, e2, e3, e4, e5] with z hz0 hz1 hz2 hz3 hz4 hz5
    have hz1' : 1 - z ≠ 0 := sub_ne_zero.mpr (Ne.symm hz1)
    have hb : HasDerivAt (fun z => -(log ((1 - z) / (1 - z₀)) + -b₀)) (1 - z)⁻¹ z := by
      have hn := (hdv z hz3 (-b₀)).neg
      rw [neg_neg] at hn
      exact hn
    have hlog : HasDerivAt log z⁻¹ z := hasDerivAt_log hz4
    refine ⟨hda z hz2 _, hb, ?_, hlift z hz0 hz1, ?_⟩
    · have hli : HasDerivAt (fun w => cLiTwoExt (1 - w)) (log z / (1 - z)) z := by
        have := (hasDerivAt_cLiTwoExt' hz5 hz1').comp z (hinner z)
        simpa [Function.comp_def] using this
      have := hli.neg.add ((((hda z hz2 a₀).mul (hdv z hz3 (log (1 - z₀)))).add
        (hb.mul hlog)).sub (hlog.mul (hdv z hz3 (log (1 - z₀)))) |>.div_const 2)
      refine this.congr_deriv ?_
      field_simp
      ring
    · refine rog_of_slit (hlift z hz0 hz1) hz4 ?_
      rw [exp_branch h1' hz1', exp_log h1', div_mul_cancel₀ _ h1']

end ExtendedBloch
