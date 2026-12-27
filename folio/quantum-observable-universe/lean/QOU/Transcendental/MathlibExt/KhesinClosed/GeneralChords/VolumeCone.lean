import QOU.Transcendental.MathlibExt.KhesinClosed.GeneralChords.VolumePlane

/-!
# Almost every chord from a point crosses a disc transversally: `volume_cone`

One step towards `critical`; see `GeneralChords.lean`.

Archimedean step: T2 volume_cone
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- The cone over a curve that is differentiable off a countable set is a null set. -/
lemma volume_cone (p : R3) {γ : ℝ → R3} {S C : Set ℝ} (hC : C.Countable)
    (hγ : ∀ s ∈ S \ C, DifferentiableAt ℝ γ s) :
    volume {m | ∃ s ∈ S, ∃ l : ℝ, m = p + l • (γ s - p)} = 0 := by
  have h1 : volume ((fun z : ℂ => p + z.im • (γ z.re - p)) '' {z | z.re ∈ S \ C}) = 0 := by
    refine volume_plane fun z hz => DifferentiableAt.differentiableWithinAt ?_
    have h2 : DifferentiableAt ℝ (fun z : ℂ => γ z.re) z :=
      (hγ _ hz).comp z Complex.reCLM.differentiableAt
    exact (differentiableAt_const p).add
      (Complex.imCLM.differentiableAt.smul (h2.sub (differentiableAt_const p)))
  have h3 : ∀ s, volume ((fun z : ℂ => p + z.im • (γ s - p)) '' univ) = 0 := fun s => by
    refine volume_plane fun z _ => DifferentiableAt.differentiableWithinAt ?_
    exact (differentiableAt_const p).add
      (Complex.imCLM.differentiableAt.smul (differentiableAt_const _))
  have h4 := (measure_biUnion_null_iff hC).2 fun s _ => h3 s
  refine measure_mono_null ?_ (measure_union_null h1 h4)
  rintro m ⟨s, hs, l, rfl⟩
  by_cases hsC : s ∈ C
  · exact Or.inr (mem_iUnion₂.2 ⟨s, hsC, ⟨⟨0, l⟩, mem_univ _, rfl⟩⟩)
  · exact Or.inl ⟨⟨s, l⟩, ⟨hs, hsC⟩, rfl⟩

end MathlibExt.KhesinClosed
