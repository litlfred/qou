import QOU.Transcendental.MathlibExt.KhesinClosed.FlatPotential.HasFDerivAtDefect

/-!
# The flat angle has the weak derivative of a potential: `cylinder_null`

One step towards `Fubini's`; see `FlatPotential.lean`.

Archimedean step: T2 cylinder_null
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Matrix
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {η : ℝ → R3}

/-- The direction of the `i`-th axis. -/
def ax (i : Fin 3) : R3 := Pi.single i 1

/-- The union of the lines with a given direction through a curve is a null set. -/
lemma cylinder_null {γ : ℝ → R3} {S C : Set ℝ} (hC : C.Countable)
    (hd : ∀ s ∈ S \ C, DifferentiableAt ℝ γ s) (v : R3) :
    volume {m | ∃ s ∈ S, ∃ l : ℝ, m = γ s + l • v} = 0 := by
  have h1 : volume ((fun z : ℂ => γ z.re + z.im • v) '' {z | z.re ∈ S \ C}) = 0 := by
    refine volume_plane fun z hz => DifferentiableAt.differentiableWithinAt ?_
    have h2 : DifferentiableAt ℝ (fun z : ℂ => γ z.re) z :=
      (hd _ hz).comp z Complex.reCLM.differentiableAt
    exact h2.add (Complex.imCLM.differentiableAt.smul (differentiableAt_const v))
  have h3 : ∀ s, volume ((fun z : ℂ => γ s + z.im • v) '' univ) = 0 := fun s => by
    refine volume_plane fun z _ => DifferentiableAt.differentiableWithinAt ?_
    exact (differentiableAt_const _).add
      (Complex.imCLM.differentiableAt.smul (differentiableAt_const v))
  have h4 := (measure_biUnion_null_iff hC).2 fun s _ => h3 s
  refine measure_mono_null ?_ (measure_union_null h1 h4)
  rintro m ⟨s, hs, l, rfl⟩
  by_cases hsC : s ∈ C
  · exact Or.inr (mem_iUnion₂.2 ⟨s, hsC, ⟨⟨0, l⟩, mem_univ _, rfl⟩⟩)
  · exact Or.inl ⟨⟨s, l⟩, ⟨hs, hsC⟩, rfl⟩

end

end MathlibExt.KhesinClosed
