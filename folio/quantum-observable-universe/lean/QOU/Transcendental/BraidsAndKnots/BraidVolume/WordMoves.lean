import QOU.BraidsAndKnots.BraidVolume.Words
import QOU.Transcendental.MathlibExt.LinkVolume

/-!
# The simplicial volume of a closed word depends on the conjugacy class of its braid

Words of the same braid have the same volume class, and rotating a word does not change it. Each
representative for one word gives a representative of at most the same norm for the other, in both
directions, so the infima are equal.

Archimedean step: T3 linkVol_moves
-/

set_option autoImplicit false

namespace QOU.LinkCarrier

open MathlibExt.CrossingChains MathlibExt.LinkVolumeClass MathlibExt.LinkVolume MathlibExt.BraidBlocks
open GromovNorm (l1 l1_nonneg)

/-- **Words of the same braid have the same volume, and so have `u v` and `v u`.** -/
theorem linkVol_moves :
    (∀ (m : ℕ) (w w' : Word) (hw : Valid m w) (hw' : Valid m w'), spell m w = spell m w' →
      linkVol ⟨m, w, hw⟩ = linkVol ⟨m, w', hw'⟩) ∧
    ∀ (m : ℕ) (u v : Word) (hu : Valid m u) (hv : Valid m v),
      linkVol ⟨m, u ++ v, hu.append hv⟩ = linkVol ⟨m, v ++ u, hv.append hu⟩ := by
  have le : ∀ B B' : Block,
      (∀ c : MathlibExt.OrbitChains.C ℝ (mer B'.N B'.w).Pts 4, IsRep B'.N B'.w c →
        ∃ d : MathlibExt.OrbitChains.C ℝ (mer B.N B.w).Pts 4, IsRep B.N B.w d ∧ l1 d ≤ l1 c) →
      linkVol B ≤ linkVol B' := fun B B' h => by
    haveI : Nonempty {c : MathlibExt.OrbitChains.C ℝ (mer B'.N B'.w).Pts 4 // IsRep B'.N B'.w c} :=
      ⟨⟨volChain ℝ B'.N B'.w, by rw [IsRep, sub_self]; exact Submodule.zero_mem _⟩⟩
    refine le_ciInf fun c => ?_
    obtain ⟨d, hd, hl⟩ := h c.1 c.2
    exact (ciInf_le ⟨0, by rintro _ ⟨x, rfl⟩; exact l1_nonneg _⟩ ⟨d, hd⟩).trans hl
  have hsame : ∀ {m : ℕ} {w w' : Word} (hw : Valid m w) (hw' : Valid m w'),
      spell m w = spell m w' → linkVol ⟨m, w, hw⟩ = linkVol ⟨m, w', hw'⟩ := fun hw hw' h =>
    le_antisymm (le _ _ fun c hc => exists_rep_same hw' (same_of_spell_eq ℝ hw' hw h.symm) hc)
      (le _ _ fun c hc => exists_rep_same hw (same_of_spell_eq ℝ hw hw' h) hc)
  have hrot : ∀ {m : ℕ} {u v : Word} (hu : Valid m u) (hv : Valid m v),
      linkVol ⟨m, u ++ v, hu.append hv⟩ = linkVol ⟨m, v ++ u, hv.append hu⟩ := fun hu hv =>
    le_antisymm (le _ _ fun c hc => exists_rep_rotate hv hu hc)
      (le _ _ fun c hc => exists_rep_rotate hu hv hc)
  exact ⟨fun _ _ _ hw hw' h => hsame hw hw' h, fun _ _ _ hu hv => hrot hu hv⟩

end QOU.LinkCarrier
