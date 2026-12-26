import QOU.Transcendental.BraidsAndKnots.BraidVolume.WordMoves

/-!
# The simplicial volume of a braid is unchanged by the Markov moves

`braidVol` is the simplicial volume of the closure of a braid. Any word of the braid can be used
(`braidVol_markov`, first part). Rotating a word is conjugation (`linkVol_moves`), and joining a strand by one crossing is stabilisation, so all Markov moves keep the
volume (second part).

Archimedean step: T3 braidVol_markov
-/

set_option autoImplicit false

noncomputable section

namespace QOU.LinkCarrier

open MathlibExt.CrossingChains MathlibExt.LinkVolumeClass MathlibExt.LinkVolume MathlibExt.BraidBlocks
open GromovNorm (l1 l1_nonneg)

/-- The simplicial volume of the closure of a braid, computed from the reduced word of any element of
the free group over it. -/
def braidVol (a : AnyBraid) : ℝ :=
  Quotient.liftOn' a.2 (fun x => linkVol ⟨a.1, redWord x, valid_redWord x⟩) fun x y h =>
    linkVol_moves.1 _ _ _ _ _ (by rw [spell_redWord, spell_redWord]; exact Quotient.sound' h)

/-- **The volume of a braid is that of any of its words, and the Markov moves keep it.** -/
theorem braidVol_markov :
    (∀ (m : ℕ) (w : Word) (hw : Valid m w), braidVol ⟨m, spell m w⟩ = linkVol ⟨m, w, hw⟩) ∧
      ∀ a b, MarkovStep a b → braidVol a = braidVol b := by
  have hval : ∀ (m : ℕ) (w : Word) (hw : Valid m w),
      braidVol ⟨m, spell m w⟩ = linkVol ⟨m, w, hw⟩ := fun m w hw => by
    have : ∀ b, spell m w = b → braidVol ⟨m, b⟩ = linkVol ⟨m, w, hw⟩ := fun b h => by
      induction b using PresentedGroup.induction_on with
      | _ x => exact linkVol_moves.1 _ _ _ (valid_redWord x) hw (by rw [spell_redWord, h])
    exact this _ rfl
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
      hval _ _ (hv.append hu), linkVol_moves.2 _ _ _ hu hv]
  | stabPos m b => simpa using hstab m b true
  | stabNeg m b => simpa using hstab m b false

end QOU.LinkCarrier
