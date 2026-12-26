import QOU.Transcendental.BraidsAndKnots.BraidVolume.Values

/-!
# A volume term does not contribute to the Hopf binding

Suppose that a quantity `m` attached to links is `volume · c + s`, with a constant `c` and any function
`s` of the link. The Hopf link is the closure of `σ₀²`, a braid
on two strands, so its volume is zero and `m` equals `s` there. The same holds for each `(2, k)` torus
link.

Archimedean step: T3 hopf_binding

LaTeX label: `lem:nucleon-borromean-topology`
-/

set_option autoImplicit false

noncomputable section

namespace QOU.LinkCarrier

/-- **The volume term vanishes on the closure of each two-strand braid**, in particular on the Hopf
link, the closure of `σ₀²`. The quantity has values in any real vector space. -/
theorem hopf_binding {M : Type*} [AddCommGroup M] [Module ℝ M] (c : M) {m s : BraidClosure → M}
    (hm : ∀ L, m L = volume L • c + s L) (β : Braid 1) :
    volume (close ⟨1, β⟩) = 0 ∧ m (close ⟨1, β⟩) = s (close ⟨1, β⟩) := by
  have h : volume (close ⟨1, β⟩) = 0 := volume_values.2.2.1 β
  exact ⟨h, by rw [hm, h, zero_smul, zero_add]⟩

end QOU.LinkCarrier
