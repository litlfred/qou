/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ComponentType
import QOU.BraidsAndKnots.GenBraid.TorusLinkGenus

set_option autoImplicit false

/-!
# Embeddability closure: every generated knot has genus at most `N`

`torusTypes N` is the set of the types of the torus knots `T(p, q)`, for coprime `p ≥ 1` and `q`, with `(p - 1)(q - 1) ≤ 2 N`. It contains the unknot
`T(1, 0)`. `embeddability_closure`: a knot that is a component of a link built from these torus knots by linkings has Seifert
genus at most `N`. For `N = 4` this also holds for the figure-eight knot, the closure of `(σ₀ σ₁⁻¹)²`, and for `5₂`, the closure of
`σ₀³ σ₁ σ₀⁻¹ σ₁`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure
open QOU.LinkCarrier (pos torusWord)

/-- The type of the torus link `T(p, q)`, the closure of `(σ₀ ⋯ σ_{p-2})^q` on `p` strands, for `p ≥ 1`. -/
noncomputable def torusType (p q : ℕ) : LinkClass := braidLink (p - 1) (QOU.LinkCarrier.wordBraid (pos (torusWord (p - 1) q)))

/-- The type of the closure of a word on three strands. -/
noncomputable def threeType (w : List (Fin 2 × Bool)) : LinkClass := braidLink 2 (QOU.LinkCarrier.wordBraid w)

/-- The figure-eight knot. -/
def fourOne : List (Fin 2 × Bool) := [(0, true), (1, false), (0, true), (1, false)]

/-- The knot `5₂`. -/
def fiveTwo : List (Fin 2 × Bool) := [(0, true), (0, true), (0, true), (1, true), (0, false), (1, true)]

/-- The torus knots with `(p - 1)(q - 1) ≤ 2 N`, with the unknot. -/
def torusTypes (N : ℕ) : Set LinkClass :=
  {c | ∃ p q : ℕ, 1 ≤ p ∧ p.Coprime q ∧ (p - 1) * (q - 1) ≤ 2 * N ∧ c = torusType p q}

lemma torusType_card {p q : ℕ} (hp : 1 ≤ p) : LinkClass.card (torusType p q) = p.gcd q := by
  rw [torusType, card_torus, Nat.sub_add_cancel hp]

/-- **The genus of a torus knot** is at most `(p - 1)(q - 1) / 2`. -/
theorem genus_torusType_le {p q : ℕ} (hp : 1 ≤ p) (h : p.Coprime q) : LinkClass.genus (torusType p q) ≤ (p - 1) * (q - 1) / 2 := by
  rcases Nat.eq_zero_or_pos q with rfl | hq
  · -- the unknot
    obtain rfl : p = 1 := by simpa using h
    have e : torusType 1 0 = torusType 1 1 := rfl
    rw [e, torusType, braidLink_wordBraid, LinkClass.genus_mk]
    exact (seifertGenus_torus_le Nat.one_pos).trans (by simp)
  · rw [torusType, braidLink_wordBraid, LinkClass.genus_mk]
    refine (seifertGenus_torus_le hq).trans ?_
    rw [Nat.sub_add_cancel hp, h.gcd_eq_one, Nat.add_sub_cancel]

/-- The closure of a word with both generators on three strands, for a knot with `2 g + 2` letters. -/
lemma genus_threeType_le {w : List (Fin 2 × Bool)} {g : ℕ} (h0 : ∀ i : Fin 2, ∃ c ∈ toBraidWord w, c.gen = i)
    (hg : 2 * g + 3 + components (toBraidWord w) = w.length + 2) : LinkClass.genus (threeType w) ≤ g := by
  rw [threeType, braidLink_wordBraid, LinkClass.genus_mk]
  exact seifertGenus_closureLink_le _ (by norm_num) h0 (by rw [hg, toBraidWord, List.length_map])

theorem genus_fourOne_le : LinkClass.genus (threeType fourOne) ≤ 1 := genus_threeType_le (by decide) (by decide)

theorem genus_fiveTwo_le : LinkClass.genus (threeType fiveTwo) ≤ 2 := genus_threeType_le (by decide) (by decide)

/-- **A knot built by linkings from torus knots `T(p, q)` with `(p - 1)(q - 1) ≤ 2 N` has genus at most `N`.** -/
theorem genus_generated_le (N : ℕ) {L : PolygonalLink ℝ (Fin 3 → ℝ)} (h : Generated (torusTypes N) L) (i : Fin L.k) :
    L.compType i ∈ torusTypes N ∧ LinkClass.genus (L.compType i) ≤ N := by
  have h1 : L.compType i ∈ torusTypes N := h.compType_mem (fun L hL => by
    obtain ⟨p, q, hp, hc, -, e⟩ := hL
    rw [← LinkClass.card_mk L, e, torusType_card hp, hc.gcd_eq_one]) i
  refine ⟨h1, ?_⟩
  obtain ⟨p, q, hp, hc, hN, e⟩ := h1
  rw [e]
  have h2 := genus_torusType_le hp hc
  omega

/-- **Embeddability closure.** Let `K` be a component of a link built by linkings from the torus knots `T(p, q)` with
`(p - 1)(q - 1) ≤ 8` and the unknot, or one of the knots `4₁` and `5₂`. Then the Seifert genus of `K` is at most `4`. -/
theorem embeddability_closure (K : LinkClass) (hK : (∃ L, Generated (torusTypes 4) L ∧ ∃ i, K = L.compType i) ∨
    K = threeType fourOne ∨ K = threeType fiveTwo) : LinkClass.genus K ≤ 4 := by
  rcases hK with ⟨L, hL, i, rfl⟩ | rfl | rfl
  exacts [(genus_generated_le 4 hL i).2, genus_fourOne_le.trans (by norm_num), genus_fiveTwo_le.trans (by norm_num)]

end QOU.MathlibExt.PL.GeomBraid
