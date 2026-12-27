import BraidKnotOctonion.Topology.ClosedBraidGroup.Presentations
import HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure
import QOU.Core.BorromeanComplement.BraidIsotopy
import QOU.Core.PolygonMoves.Sound

/-!
# The edges of the closed braid `(σ₀ σ₁⁻¹)³`

The polygonal closure of the braid `(σ₀ σ₁⁻¹)³`, multiplied by `12`, is the union of the edges in the list `braidEdges`.

Archimedean step: T3 `smul_mem_carrier_braidEdges`
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

open Set QOU.Core.PolygonMoves QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid BraidKnotOctonion.ClosedBraidPlane
open QOU.BraidKnot QOU.Knot.BraidClosure HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure

/-- The word of the closed braid, as a list of crossings. -/
abbrev braidWord : BraidWord 3 := borromeanSignedWord.map ofLetter

/-- **The polygonal closure of `(σ₀ σ₁⁻¹)³`**, multiplied by `12`, is the union of the edges in the list. -/
theorem smul_mem_carrier_braidEdges (x : Fin 3 → ℝ) :
    (12 : ℝ) • x ∈ carrier ℝ braidEdges ↔ x ∈ (closureLink braidWord).carrier := by
  have hlen : passLen braidWord = 17 := rfl
  have hstrand : ∀ (s : Fin 7) (p : Fin 3), prefixPerm braidWord s p = strand s p := by decide
  have hzeta : ∀ (s : Fin 6) (q : Fin 3), zeta braidWord s q = crossingHeight s q := by
    intro s q
    fin_cases s <;> fin_cases q <;> simp [zeta, braidWord, borromeanSignedWord, ofLetter, crossingHeight, loIdx, hiIdx]
  have key : ∀ (p : Fin 3) (k : ℕ), k < 17 → ∀ u : ℝ, (12 : ℝ) • GeomBraid.pt braidWord p k u =
      PolygonMoves.pt ℝ (braidPoint p k) + u • (PolygonMoves.pt ℝ (braidPoint p (k + 1)) - PolygonMoves.pt ℝ (braidPoint p k)) := by
    intro p k hk u
    have hw : 2 * braidWord.length = 12 := rfl
    by_cases h12 : k < 12
    · obtain ⟨s, b, hb, rfl⟩ : ∃ s b, b < 2 ∧ k = 2 * s + b := ⟨k / 2, k % 2, Nat.mod_lt _ two_pos, by omega⟩
      have hs : s < 6 := by omega
      have e1 : (2 * s + b) / 2 = s := by omega
      have e2 : (2 * s + b) % 2 = b := by omega
      rw [pt_strip _ (hw ▸ h12), e1, e2]
      have hq : prefixPerm braidWord s p = strand s p := hstrand ⟨s, by omega⟩ p
      have hq' : prefixPerm braidWord (s + 1) p = strand (s + 1) p := hstrand ⟨s + 1, by omega⟩ p
      have hq'' : lvl (if h : s < braidWord.length then crossingSwap (braidWord.get ⟨s, h⟩) (strand s p) else strand s p) =
          lvl (strand (s + 1) p) := by
        have := lvl_swap_eq braidWord (s := s) hs p
        rwa [hq, hq'] at this
      have hz : zeta braidWord s (strand s p) = _ := hzeta ⟨s, hs⟩ (strand s p)
      have h0 : 2 * s < 12 := by omega
      have h1 : 2 * s + 1 < 12 := by omega
      have m0 : 2 * s % 2 = 0 := by omega
      have m1 : (2 * s + 1) % 2 ≠ 0 := by omega
      have d0 : 2 * s / 2 = s := by omega
      have d1 : (2 * s + 1) / 2 = s := by omega
      -- the vertices at the start, in the middle and at the end of the crossing
      have p0 : braidPoint p (2 * s) = ((6 * (2 * s : ℕ), -12 * ((strand s p).1 + 1), 0) : Pt) := by
        unfold braidPoint; rw [if_pos h0, if_pos m0, d0]
      have p1 : braidPoint p (2 * s + 1) =
          ((6 * (2 * s + 1 : ℕ), -6 * ((strand s p).1 + (strand (s + 1) p).1 + 2), 12 * crossingHeight s (strand s p)) : Pt) := by
        unfold braidPoint; rw [if_pos h1, if_neg m1, d1]
      have p2 : braidPoint p (2 * s + 1 + 1) = ((6 * (2 * s + 2 : ℕ), -12 * ((strand (s + 1) p).1 + 1), 0) : Pt) := by
        by_cases h2 : 2 * s + 1 + 1 < 12
        · unfold braidPoint; rw [if_pos h2, if_pos (by omega), show (2 * s + 1 + 1) / 2 = s + 1 by omega]
        · obtain rfl : s = 5 := by omega
          exact (by decide : ∀ p, braidPoint p (2 * 5 + 1 + 1) =
            ((6 * (2 * 5 + 2 : ℕ), -12 * ((strand (5 + 1) p).1 + 1), 0) : Pt)) p
      rw [hq, stripYZ, hq'', hz]
      interval_cases b
      · rw [if_pos rfl, add_zero, p0, p1]
        funext i
        fin_cases i <;> simp [PolygonMoves.pt, lvl] <;> ring
      · rw [if_neg one_ne_zero, p1, p2]
        funext i
        fin_cases i <;> simp [PolygonMoves.pt, lvl] <;> ring
    · obtain ⟨j, hj, rfl⟩ : ∃ j < 5, k = 12 + j := ⟨k - 12, by omega, by omega⟩
      rw [pt_arc _ (hw ▸ h12), show endPerm braidWord p = p from (by decide : ∀ p, endPerm braidWord p = p) p, hw, Nat.add_sub_cancel_left,
        show ((braidWord.length : ℕ) : ℝ) = 6 by norm_num [braidWord, borromeanSignedWord]]
      funext i
      interval_cases j <;> fin_cases i <;> simp [closureRect, braidPoint, PolygonMoves.pt, lvl] <;> ring
  have hmem : ∀ e : Edge, e ∈ braidEdges ↔ ∃ p : Fin 3, ∃ k < 17, (braidPoint p k, braidPoint p (k + 1)) = e := by
    intro e
    simp only [braidEdges, List.mem_flatMap, List.mem_finRange, true_and, List.mem_map, List.mem_range]
  rw [mem_closureLink_carrier, hlen]
  constructor
  · rintro ⟨e, he, hx⟩
    obtain ⟨p, k, hk, rfl⟩ := (hmem e).1 he
    obtain ⟨u, h0, h1, h⟩ := mem_segment_iff.1 hx
    refine ⟨p, k, hk, u, ⟨h0, h1⟩, ?_⟩
    exact smul_right_injective _ (by norm_num : (12 : ℝ) ≠ 0) (h.symm.trans (key p k hk u).symm)
  · rintro ⟨p, k, hk, u, ⟨h0, h1⟩, rfl⟩
    exact ⟨_, (hmem _).2 ⟨p, k, hk, rfl⟩, mem_segment_iff.2 ⟨u, h0, h1, (key p k hk u).symm⟩⟩

end QOU.Core.BorromeanComplement
