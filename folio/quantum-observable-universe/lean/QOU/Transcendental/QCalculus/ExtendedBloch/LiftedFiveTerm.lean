import QOU.Transcendental.QCalculus.ExtendedBloch.AltSumShiftOfInV

/-!
# The five-term relation over the upper half plane, and its lifts: `lifted_five_term`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- **The lifted five-term relation**, on every connected family of lifts through a base
point and all its translates by `V`. -/
theorem lifted_five_term {x y : ℂ} (h : FTplus x y) {T : Set (Fin 5 → ℂ × ℂ × ℂ)}
    (hT : IsPreconnected T) (hO : ∀ W ∈ T, OverFT W) (h₀ : zeroLift x y ∈ T)
    {p q : Fin 5 → ℤ} (hv : InV p q) {W : Fin 5 → ℂ × ℂ × ℂ} (hW : W ∈ T) :
    altSum (shift p q W) = 0 := by
  have hc : Continuous (shift p q) := by
    unfold shift shiftPt
    fun_prop
  have hT' : IsPreconnected (shift p q '' T) := hT.image _ hc.continuousOn
  have hO' : ∀ W ∈ shift p q '' T, OverFT W := by
    rintro _ ⟨W, hW, rfl⟩
    exact overFT_shift (hO W hW) p q
  have := propagate hT' hO' ⟨_, h₀, rfl⟩ (defect_shift (zeroLift_base h).1 hv) ⟨W, hW, rfl⟩
  rw [this.2, altSum_shift_of_inV h hv]

end ExtendedBloch
