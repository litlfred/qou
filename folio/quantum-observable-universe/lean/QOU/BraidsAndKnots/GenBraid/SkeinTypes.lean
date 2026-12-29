/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.SkeinBackward
import QOU.BraidsAndKnots.ConnectedSum.Unknot

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The skein triples of link types are those of closed braids

* `SkeinTypes x y z`: the link types `x`, `y`, `z` have links that differ only at one crossing, positive in
  `x`, negative in `y`, smoothed in `z`.
* `skeinTypes_iff`: these are the triples `β σ_i γ`, `β σ_i⁻¹ γ`, `β γ` of closed braids.
* `unknotType`: the type of the unknot, the closure of the braid on one strand and a flat triangle.

The skein module of links in space is in `HeckeTemperleyLieb.LinkSkeinModule`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.LinkCarrier PolygonalLink

/-- The types of links with a component. -/
abbrev LinkType : Type := linkTypes.carrier

lemma braidClosureEquiv_val (c : BraidClosure) : (braidClosureEquiv c).1 = closureClass c := by
  induction c using Quot.ind with
  | mk a => rfl

/-- **Three link types that have links which differ only at one crossing.** -/
def SkeinTypes (x y z : LinkType) : Prop :=
  ∃ P N O : PolygonalLink ℝ (Fin 3 → ℝ), SkeinTriple P N O ∧ x.1 = ⟦P⟧ ∧ y.1 = ⟦N⟧ ∧ z.1 = ⟦O⟧

lemma close_swap {m : ℕ} (x y : Braid m) : close ⟨m, x * y⟩ = close ⟨m, y * x⟩ := by
  obtain ⟨u, rfl⟩ := QuotientGroup.mk_surjective x
  obtain ⟨v, rfl⟩ := QuotientGroup.mk_surjective y
  have := close_wordBraid_rotate u.toWord v.toWord
  unfold wordBraid at this
  rwa [← FreeGroup.mul_mk, ← FreeGroup.mul_mk, FreeGroup.mk_toWord, FreeGroup.mk_toWord,
    QuotientGroup.mk_mul, QuotientGroup.mk_mul] at this

lemma wordBraid_append {m : ℕ} (u v : List (Fin m × Bool)) :
    wordBraid (u ++ v) = ⟨m, (QuotientGroup.mk (FreeGroup.mk u) : Braid m) * QuotientGroup.mk (FreeGroup.mk v)⟩ := by
  unfold wordBraid; rw [← FreeGroup.mul_mk, QuotientGroup.mk_mul]

lemma mk_pos {m : ℕ} (i : Fin m) : (QuotientGroup.mk (FreeGroup.mk [(i, true)]) : Braid m) = σ i := rfl

lemma mk_neg {m : ℕ} (i : Fin m) : (QuotientGroup.mk (FreeGroup.mk [(i, false)]) : Braid m) = (σ i)⁻¹ := rfl

/-- **The skein triples of link types are those of closed braids.** -/
theorem skeinTypes_iff (x y z : LinkType) : SkeinTypes x y z ↔ ∃ (m : ℕ) (β γ : Braid m) (i : Fin m),
    x = braidClosureEquiv (close ⟨m, β * σ i * γ⟩) ∧ y = braidClosureEquiv (close ⟨m, β * (σ i)⁻¹ * γ⟩) ∧
      z = braidClosureEquiv (close ⟨m, β * γ⟩) := by
  constructor
  · rintro ⟨P, N, O, h, hx, hy, hz⟩
    obtain ⟨m, w, i, hP, hN, hO⟩ := h.exists_word
    refine ⟨m, QuotientGroup.mk (FreeGroup.mk w), 1, i, Subtype.ext ?_, Subtype.ext ?_, Subtype.ext ?_⟩
    · rw [hx, hP, braidClosureEquiv_val, wordBraid_append, mk_pos, mul_one]
    · rw [hy, hN, braidClosureEquiv_val, wordBraid_append, mk_neg, mul_one]
    · rw [hz, hO, braidClosureEquiv_val, mul_one]; rfl
  · rintro ⟨m, β, γ, i, rfl, rfl, rfl⟩
    obtain ⟨g, hg⟩ := QuotientGroup.mk_surjective (γ * β)
    obtain ⟨P, N, O, h, hP, hN, hO⟩ := SkeinTriple.of_word g.toWord i
    rw [wordBraid_append, FreeGroup.mk_toWord, hg] at hP hN
    refine ⟨P, N, O, h, ?_, ?_, ?_⟩
    · rw [hP, braidClosureEquiv_val, mk_pos, mul_assoc γ, close_swap γ]
    · rw [hN, braidClosureEquiv_val, mk_neg, mul_assoc γ, close_swap γ]
    · rw [hO, braidClosureEquiv_val, close_swap β, ← hg]
      unfold wordBraid; rw [FreeGroup.mk_toWord]

/-- The unknot in space. -/
noncomputable def unknotType : LinkType := braidClosureEquiv (close ⟨0, 1⟩)

/-- **It is the type of a flat polygon.** -/
theorem unknotType_val : unknotType.1 = ⟦QOU.MathlibExt.PL.unknot⟧ := by
  refine (?_ : _ = (⟦closureLink ([] : BraidWord 1)⟧ : LinkClass)).trans
    (Quotient.sound closureLink_one_deltaEquiv_unknot)
  exact braidLink_mk (m := 0) []

end QOU.MathlibExt.PL.GeomBraid
