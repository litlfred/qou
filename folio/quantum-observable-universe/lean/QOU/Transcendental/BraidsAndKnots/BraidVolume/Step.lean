import QOU.BraidsAndKnots.BraidVolume.Words
import QOU.Transcendental.MathlibExt.LinkVolume

/-!
# The simplicial volume of a braid is unchanged by the Markov moves

`braidVol` is the simplicial volume of the closure of a braid. Any word of the braid can be used
(`braidVol_markov`, first part), because words of the same braid have the same volume class. Rotating a
word is conjugation, and joining a strand by one crossing is stabilisation, so all Markov moves keep the
volume (second part).

Archimedean step: T3 braidVol_markov
-/

set_option autoImplicit false

noncomputable section

namespace QOU.LinkCarrier

open MathlibExt.CrossingChains MathlibExt.LinkVolumeClass MathlibExt.LinkVolume MathlibExt.BraidBlocks
open GromovNorm (l1 l1_nonneg)

/-- The simplicial volume of the closure of a braid. The infimum is over the words of the braid, which
all give the same number (`braidVol_markov`). -/
def braidVol (a : AnyBraid) : ℝ :=
  ⨅ w : {w : Word // Valid a.1 w ∧ spell a.1 w = a.2}, linkVol ⟨a.1, w.1, w.2.1⟩

/-- **The volume of a braid is that of any of its words, and the Markov moves keep it.** -/
theorem braidVol_markov :
    (∀ (m : ℕ) (w : Word) (hw : Valid m w), braidVol ⟨m, spell m w⟩ = linkVol ⟨m, w, hw⟩) ∧
      ∀ a b, MarkovStep a b → braidVol a = braidVol b := by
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
  have hval : ∀ (m : ℕ) (w : Word) (hw : Valid m w),
      braidVol ⟨m, spell m w⟩ = linkVol ⟨m, w, hw⟩ := fun m w hw => by
    haveI : Nonempty {w' : Word // Valid m w' ∧ spell m w' = spell m w} := ⟨⟨w, hw, rfl⟩⟩
    have : ∀ w' : {w' : Word // Valid m w' ∧ spell m w' = spell m w},
        linkVol ⟨m, w'.1, w'.2.1⟩ = linkVol ⟨m, w, hw⟩ := fun w' => hsame _ _ w'.2.2
    exact (iInf_congr this).trans ciInf_const
  have hstab : ∀ (m : ℕ) (b : Braid m) (ε : Bool),
      braidVol ⟨m + 1, stab m b * if ε then σlast m else (σlast m)⁻¹⟩ = braidVol ⟨m, b⟩ := by
    intro m b ε
    obtain ⟨w, hw, rfl⟩ := exists_spell b
    have hw1 : Valid (m + 1) (w ++ [(m, ε)]) := (Block.join ⟨m, w, hw⟩ ε strand).valid
    rw [← spell_last, ← spell_stab hw, ← spell_append, hval _ _ hw1, hval _ _ hw]
    have := linkVol_join.2 ⟨m, w, hw⟩ ε strand
    rw [linkVol_join.1, add_zero] at this
    exact this
  refine ⟨hval, fun a b h => ?_⟩
  cases h with
  | conj m g b =>
    obtain ⟨u, hu, rfl⟩ := exists_spell g
    obtain ⟨v, hv, hv'⟩ := exists_spell (b * (spell m u)⁻¹)
    have h1 : b = spell m v * spell m u := by rw [hv', inv_mul_cancel_right]
    rw [mul_assoc, ← hv', h1, ← spell_append, ← spell_append, hval _ _ (hu.append hv),
      hval _ _ (hv.append hu), hrot hu hv]
  | stabPos m b => simpa using hstab m b true
  | stabNeg m b => simpa using hstab m b false

end QOU.LinkCarrier
