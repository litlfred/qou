/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.LinkTypes
import BraidKnotOctonion.Topology.PL.Skein.ReadTriple

set_option autoImplicit false

/-!
# A skein triple in space is a skein triple of closed braids

Three polygonal links in `ℝ³` that differ at one crossing are, up to isotopy, the closures of `w σᵢ`,
`w σᵢ⁻¹` and `w` for one braid word `w` and one `i` (`SkeinTriple.exists_word`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology AngRead Sec QOU.LinkCarrier QOU.BraidKnot GeomBraid

variable {P N O : PolygonalLink ℝ (Fin 3 → ℝ)} {n M : ℕ} {σ : Equiv.Perm (Fin (n + 1))} {d : ℕ → ℝ × ℝ}
  {D : Fin (n + 1) → ℕ → ℝ × ℝ}

/-- **A closed braid that reads a word is the closure of the word.** -/
theorem Reads.class_eq {L : PolygonalLink ℝ (Fin 3 → ℝ)} {l : List (Fin n × Bool)} (hL : L.IsBraided)
    (h : Reads L l) : (⟦L⟧ : LinkClass) = closureClass (close (wordBraid l)) := by
  obtain ⟨⟨m, g⟩, hg⟩ := alexanderTheorem_linkTypes
    ⟨⟦L⟧, by rw [LinkClass.card_mk]; exact k_pos_of_nonempty h.nonempty⟩
  have hg : braidLink m g = ⟦L⟧ := congrArg Subtype.val hg
  obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective g
  rw [← FreeGroup.mk_toWord (x := g)] at hg
  have hg' := hg
  rw [braidLink_mk] at hg
  have e : DeltaEquiv _ _ := Quotient.exact hg
  obtain ⟨A, e', hA, r⟩ := exists_reads_closureLink (toBraidWord g.toWord)
  rw [toLetter_toBraidWord] at r
  have e2 : ClosedBraidEquiv ⟨A, hA⟩ ⟨L, hL⟩ := closedBraidEquiv_iff_deltaEquiv.2
    (.trans _ _ _ (.symm _ _ e') e)
  have k := e2.close_eq isotopyInvariant A L _ _ _ _ ⟨hA, hA, .refl _⟩ ⟨hL, hL, .refl _⟩ r.nonempty r h
  rw [← k, closureClass_close]
  exact hg'.symm

/-- **The link of data is the closure of their class.** -/
theorem AngData.class_eq (A : AngData M σ d D) {β : BraidClosure} (h : LocClass M σ D β) :
    (⟦A.link⟧ : LinkClass) = closureClass β := by
  obtain ⟨ε, hε, H⟩ := h
  obtain ⟨ε', hε', H'⟩ := Metric.eventually_nhds_iff.1 (A.eventually_angData.and A.eventually_good)
  obtain ⟨x, hx, hG⟩ := exists_general (σ := σ) A.three (AngData.coords M D) (lt_min hε hε')
  obtain ⟨A₁, -, g₁⟩ := H' ((dist_pi_lt_iff hε').2 fun v => by
    rw [Real.dist_eq]; exact (hx v).trans_le (min_le_right _ _))
  have c₁ := H x (fun v => (hx v).trans_le (min_le_left _ _)) hG
  obtain ⟨N, hN, hP⟩ := exists_part_generic hG
  have c₂ : ClassIs M σ (dataOf x) (close (wordBraid (AngRead.word (M * N) σ (partDat M N σ (dataOf x))))) :=
    ⟨N, _, cutOK_uniform hN, by convert hP using 1; all_goals rfl, rfl⟩
  rw [c₁.unique c₂]
  obtain ⟨A₂, g₂⟩ := A₁.parts hN
  rw [← Reads.class_eq A₂.braided (A₂.reads hP)]
  exact Quotient.sound (.trans _ _ _ (g₁ A₁).deltaEquiv g₂.deltaEquiv)

/-- **Every skein triple of links in space is a skein triple of closed braids.** -/
theorem SkeinTriple.exists_word (h : SkeinTriple P N O) :
    ∃ (n : ℕ) (w : List (Fin n × Bool)) (i : Fin n),
      (⟦P⟧ : LinkClass) = closureClass (close (wordBraid (w ++ [(i, true)]))) ∧
      (⟦N⟧ : LinkClass) = closureClass (close (wordBraid (w ++ [(i, false)]))) ∧
      (⟦O⟧ : LinkClass) = closureClass (close (wordBraid w)) := by
  obtain ⟨S, a, b, c, e, m, μ, κ, ν, h⟩ := h
  obtain ⟨S₁, a, b, c, e, m, μ, ν, P₁, N₁, O₁, h₁, st, hS, p₁, n₁, o₁⟩ := h.exists_position
  obtain ⟨S₂, P₂, N₂, O₂, h₂, hS₂, p₂, n₂, o₂⟩ := h₁.exists_closed st hS
  have H : Held m (pt a b μ) (pt c e κ) S₂ a b c e μ κ ν P₂ N₂ O₂ := ⟨h₂, st, isBraided_iff.2 (by
    rw [h₂.pass]
    rintro f (rfl | rfl | hf)
    · exact st.ab
    · exact st.cd
    · exact hS₂ f hf), rfl, rfl⟩
  obtain ⟨n, M, σ, d, D, s, t, S₃, a, b, c, e, μ, κ, P₃, N₃, O₃, T, p₃, n₃, o₃⟩ := H.exists_tied
  obtain ⟨D, S₄, P₄, N₄, O₄, T, hi, p₄, n₄, o₄⟩ := T.exists_spread
  obtain ⟨M, d, D, S₅, a, b, c, e, μ, κ, P₅, N₅, O₅, T, hT, p₅, n₅, o₅⟩ := T.exists_thin hi
  obtain ⟨x, l, i, -, -, -, cP, cN, cO⟩ := T.exists_words hT one_pos
  obtain ⟨B, n₆⟩ := T.other
  obtain ⟨C, o₆⟩ := T.smooth
  have p₆ := (T.sub.good T.held.braided).deltaEquiv
  have q : ∀ {A B : PolygonalLink ℝ (Fin 3 → ℝ)}, DeltaEquiv A B → (⟦A⟧ : LinkClass) = ⟦B⟧ :=
    fun h => Quotient.sound h
  refine ⟨n, midWord M σ (dataOf x) l, i, ?_, ?_, ?_⟩
  · rw [q p₁, q p₂, q p₃, q p₄, q p₅, q p₆, T.ang.class_eq cP]
  · rw [q n₁, q n₂, q n₃, q n₄, q n₅, q n₆, B.class_eq cN]
  · rw [q o₁, q o₂, q o₃, q o₄, q o₅, q o₆, C.class_eq cO]

end QOU.MathlibExt.PL
