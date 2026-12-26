import QOU.Transcendental.QCalculus.ExtendedBloch.DilogPOfSlit

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `continuous_dilogP`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- `Li₂` is continuous on the split plane, so the values on `(1,∞)` are the limits from the
two sides. -/
theorem continuous_dilogP : Continuous dilogP := by
  have cz : Continuous SplitPlane.z := continuous_fst.comp continuous_subtype_val
  have cl : Continuous SplitPlane.logz :=
    (continuous_fst.comp continuous_snd).comp continuous_subtype_val
  have cl1 : Continuous SplitPlane.log1z :=
    (continuous_snd.comp continuous_snd).comp continuous_subtype_val
  refine continuous_iff_continuousAt.mpr fun w => ?_
  by_cases h : w.z ∈ notCut
  · have ho : ∀ᶠ w' in 𝓝 w, w'.z ∈ notCut := by
      have h1 : ∀ᶠ w' in 𝓝 w, 1 - w'.z ∈ slitPlane :=
        (continuous_const.sub cz).continuousAt.eventually_mem
          (isOpen_slitPlane.mem_nhds (one_sub_mem_slitPlane_iff.mpr h))
      exact h1.mono fun w' hw => one_sub_mem_slitPlane_iff.mp hw
    refine ContinuousAt.congr (f := fun w' => cLiTwoExt w'.z) ?_
      (ho.mono fun w' hw => by simp [dilogP, hw])
    exact ContinuousAt.comp (f := SplitPlane.z)
      (hasDerivAt_cLiTwoExt' h w.z_ne_zero).continuousAt cz.continuousAt
  · have hs := w.slit_or.resolve_left h
    have ho : ∀ᶠ w' in 𝓝 w, w'.z ∈ slitPlane :=
      cz.continuousAt.eventually_mem (isOpen_slitPlane.mem_nhds hs)
    refine ContinuousAt.congr
      (f := fun w' => (Real.pi : ℂ) ^ 2 / 6 - w'.logz * w'.log1z - cLiTwoExt (1 - w'.z)) ?_
      (ho.mono fun w' hw => (dilogP_of_slit hw).symm)
    have h1 : 1 - w.z ∈ notCut := one_sub_mem_slitPlane_iff.mp (by simpa using hs)
    refine (continuousAt_const.sub (cl.mul cl1).continuousAt).sub ?_
    exact ContinuousAt.comp (f := fun w' : SplitPlane => 1 - w'.z)
      (hasDerivAt_cLiTwoExt' h1 w.one_sub_z_ne_zero).continuousAt
      (continuous_const.sub cz).continuousAt

end ExtendedBloch
