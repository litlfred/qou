import QOU.Transcendental.MathlibExt.LinkVolume
import QOU.Core.LawvereCut

/-!
# The simplicial volume of a closed braid as a located cut

Archimedean step: T3 volCut_located_contains

The simplicial volume of the closure of `B` is presented by a Lawvere cut over any linearly ordered
commutative ring: a lower probe is a lower bound for the ℓ¹ norms of all representatives of the
volume class, and an upper probe is an upper bound for the norm of one of them. Over the reals the
cut is located and contains `linkVol B`.
-/

set_option autoImplicit false

namespace MathlibExt.LinkVolume

open MathlibExt.LinkVolumeClass MathlibExt.BraidBlocks QOU.Core.LawvereCut
open GromovNorm (l1 l1_nonneg)

/-- The cut of a closed braid: lower probes bound every representative from below, upper probes
bound some representative from above. -/
def volCut (R : Type) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (B : Block) : Cut R where
  lower a := ∀ c : OrbitChains.C R (mer B.N B.w).Pts 4, IsRep B.N B.w c → a ≤ l1 c
  upper u := ∃ c : OrbitChains.C R (mer B.N B.w).Pts 4, IsRep B.N B.w c ∧ l1 c ≤ u
  lower_down _ _ h ha c hc := h.trans (ha c hc)
  upper_up _ _ h := fun ⟨c, hc, hu⟩ => ⟨c, hc, hu.trans h⟩
  ev _ _ ha := fun ⟨c, hc, hu⟩ => (ha c hc).trans hu

/-- **The simplicial volume is the point of its cut.** -/
theorem volCut_located_contains (B : Block) :
    (volCut ℝ B).Located ∧ (volCut ℝ B).Contains (linkVol B) := by
  have hb : BddBelow (Set.range
      fun c : {c : OrbitChains.C ℝ (mer B.N B.w).Pts 4 // IsRep B.N B.w c} => l1 c.1) :=
    ⟨0, by rintro _ ⟨c, rfl⟩; exact l1_nonneg _⟩
  haveI : Nonempty {c : OrbitChains.C ℝ (mer B.N B.w).Pts 4 // IsRep B.N B.w c} :=
    ⟨⟨volChain ℝ B.N B.w, by rw [IsRep, sub_self]; exact Submodule.zero_mem _⟩⟩
  have hlow : ∀ c, IsRep B.N B.w c → linkVol B ≤ l1 c := fun c hc => ciInf_le hb ⟨c, hc⟩
  refine ⟨fun ε hε => ?_, fun a ha => le_ciInf fun c => ha c.1 c.2, fun u ⟨c, hc, hu⟩ =>
    (hlow c hc).trans hu⟩
  obtain ⟨c, hc⟩ := exists_lt_of_ciInf_lt (lt_add_of_pos_right (linkVol B) hε)
  exact ⟨linkVol B, l1 c.1, hlow, ⟨c.1, c.2, le_rfl⟩, by linarith⟩

end MathlibExt.LinkVolume
