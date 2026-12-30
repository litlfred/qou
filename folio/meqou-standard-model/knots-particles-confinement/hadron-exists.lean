import QOU.Core.Basic
import QOU.Confinement.HadronDisplay
import QOU.BraidsAndKnots.GenBraid.MirrorWord
import QOU.BraidsAndKnots.GenBraid.GenusFormula
import BraidKnotOctonion.Topology.PL.ClosureLinkingNumber


/-!
# QOU.Hadron.exists — existence of hadrons

A crossing-stable hadron exists: the closure of the pure word `σ_0⁻²` in `B_2`, the negative Hopf
link, whose two components are unknots. It is non-split, with linking number `-1`, and has crossing
energy `-2 q⁻¹ < 0` (`QOU.HadronExists.hadron_exists_stable`). Non-split is
`QOU.MathlibExt.PL.IsSplitLink`: not Δ-equivalent to a link whose components fall into two
nonempty groups on the two sides of a plane. `Hadron.exists` records only that the `Hadron` type
is inhabited.

LaTeX: `\label{prop:hadron-exists}`

## References

- [leitner2026] §4-braids-and-knots/hadron-exists
- [atiyah1990] Geometry and Physics of Knots
-/

namespace QOU

/-- The `Hadron` type is inhabited (the meson word `σ_0²` at `θ = φ = 0`). This carries no
    energy content; the witness with negative crossing energy is
    `QOU.HadronExists.hadron_exists_stable` below. -/
-- Ref: [atiyah1990] Geometry and Physics of Knots
theorem Hadron.exists : Nonempty Hadron :=
  ⟨{ theta := 0
     phi := 0
     word := QOU.KnotTheory.hopfLink
     word_pure := QOU.KnotTheory.hopfLink_isPure
     word_inRange := by decide
     strands_ge_two := by decide }⟩

end QOU

/-!
## A hadron with negative crossing energy

`def:crossing-energy` assigns to a composite with braid word `β` the sum over the crossings of `β`
of `q` (positive crossing) and `-q⁻¹` (negative crossing). Ring-first, the inverse is a second
parameter `qi` with `q * qi = 1` where it is needed; the energy itself is a polynomial in `q` and
`qi` over any commutative ring. A word with only negative crossings has energy `-(c · qi)`, `c` the
crossing count; once `q` is realised as a positive element of an ordered ring, `qi` is positive too
and the energy is negative. The witness is the negative Hopf link `σ_0⁻²` in `B_2`. Each crossing
exchanges the two strands, so after two crossings every strand is back in place: the word is pure,
and its closure has two components, each an unknot.

The link is non-split: the closure of `σ_0⁻²` has linking number `-1`
(`GeomBraid.linkNumL_closure_negHopf`), and a link of two components with nonzero linking number is
not split (`not_isSplitLink_of_linkNumL_ne_zero`).
-/

namespace QOU.HadronExists

open QOU.KnotTheory QOU.MathlibExt.PL

/-- The crossing weight of a letter: `q` for `σ_i`, `-qi` for `σ_i⁻¹`. -/
def letterEnergy {R : Type*} [CommRing R] (q qi : R) (l : BraidLetter) : R :=
  match l.sign with
  | .positive => q
  | .negative => -qi

/-- **Crossing energy** of a braid word, `Σ_{crossings} (q or -q⁻¹)` (`def:crossing-energy`). -/
def crossingEnergy {R : Type*} [CommRing R] (q qi : R) (β : BraidWord) : R :=
  (β.letters.map (letterEnergy q qi)).sum

/-- An all-negative word has crossing energy `-(c · qi)`, `c` its crossing count. -/
theorem crossingEnergy_of_all_negative {R : Type*} [CommRing R] (q qi : R) (β : BraidWord)
    (h : ∀ l ∈ β.letters, l.sign = .negative) :
    crossingEnergy q qi β = -((β.crossingCount : R) * qi) := by
  unfold crossingEnergy BraidWord.crossingCount
  obtain ⟨_, _, ls, _⟩ := β
  simp only at h ⊢
  induction ls with
  | nil => simp
  | cons l ls ih =>
    have hl : l.sign = .negative := h l (List.mem_cons_self ..)
    have ih' := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    simp only [List.map_cons, List.sum_cons, List.length_cons, ih', letterEnergy, hl,
      Nat.cast_add, Nat.cast_one]
    ring

/-- **Stability of all-negative composites.** In an ordered commutative ring with `0 < q` and
`q · qi = 1`, a word with at least one crossing, all of them negative, has negative crossing
energy. -/
theorem crossingEnergy_neg_of_all_negative {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi : R) (hqi : q * qi = 1) (hq : 0 < q) (β : BraidWord)
    (h : ∀ l ∈ β.letters, l.sign = .negative) (hc : 1 ≤ β.crossingCount) :
    crossingEnergy q qi β < 0 := by
  rw [crossingEnergy_of_all_negative q qi β h]
  have hqi_pos : 0 < qi := by
    by_contra hn
    push_neg at hn
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq.le hn
    rw [hqi] at this
    exact absurd this (by norm_num)
  have hc' : (0 : R) < (β.crossingCount : R) := by exact_mod_cast hc
  exact neg_neg_of_pos (mul_pos hc' hqi_pos)

/-- The negative Hopf link `σ_0⁻²` in `B_2`: two unknotted components. -/
def negHopf : BraidWord where
  name := "L2a1-"
  strands := 2
  letters := [⟨0, .negative⟩, ⟨0, .negative⟩]
  components := 2

/-- **The negative Hopf word is pure**: each of its two crossings exchanges the strands, so both
strands end where they start. -/
theorem negHopf_isPure : negHopf.IsPure := by decide

/-- The hadron of the negative Hopf word at the base point `(0, 0)`: two unknots. -/
noncomputable def hopfHadron : Hadron where
  theta := 0
  phi := 0
  word := negHopf
  word_pure := negHopf_isPure
  word_inRange := by decide
  strands_ge_two := by decide

/-- The closure in `ℝ³` of a braid word on two strands. -/
noncomputable def closureOnTwo (β : BraidWord) : MathlibExt.PL.PolygonalLink ℝ (Fin 3 → ℝ) :=
  GeomBraid.closureLink (GeomBraid.toBraidWord (β.letters.map fun l => ((0 : Fin 1), decide (l.sign = .positive))))

/-- The closure of the negative Hopf link has two components. -/
theorem closure_negHopf_card : (closureOnTwo negHopf).k = 2 := by
  have h := (GeomBraid.closureLink_mirror (GeomBraid.toBraidWord (LinkCarrier.pos (LinkCarrier.torusWord 1 (2 * 0 + 2))))).card_eq
  exact h.symm.trans (GeomBraid.seifertGenus_two_strand_even 0).1

/-- The closure of the hadron word is the closure of `GeomBraid.negHopfWord`. -/
theorem closureOnTwo_negHopf : closureOnTwo negHopf = GeomBraid.closureLink GeomBraid.negHopfWord :=
  rfl

/-- **The closure of the hadron word has linking number `-1`.** -/
theorem linkNumL_closureOnTwo_negHopf : linkNumL (closureOnTwo negHopf) = -1 := by
  rw [closureOnTwo_negHopf]; exact GeomBraid.linkNumL_closure_negHopf

/-- **The closure of the hadron word is not split.** -/
theorem closureOnTwo_negHopf_not_split : ¬ IsSplitLink (closureOnTwo negHopf) := by
  rw [closureOnTwo_negHopf]; exact GeomBraid.closure_negHopf_not_split

/-- The crossing energy of the negative Hopf link is `-2 qi`, over any commutative ring. -/
theorem crossingEnergy_negHopf {R : Type*} [CommRing R] (q qi : R) :
    crossingEnergy q qi negHopf = -(2 * qi) := by
  simp only [crossingEnergy, negHopf, letterEnergy, List.map_cons, List.map_nil,
    List.sum_cons, List.sum_nil]
  ring

/-- **`prop:hadron-exists`.** In any ordered commutative ring in which the aether deformation
parameter `q` is positive with inverse `qi`, there is a crossing-stable hadron: the closure of the
pure word `σ_0⁻²` in `B_2`, the negative Hopf link. Its word is pure, its constituents are two
unknots, and its closure has as many components as constituents, linking number `-1`, and is not
split. The crossing energy is `-2 qi < 0`. -/
theorem hadron_exists_stable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hqi : q * qi = 1) (hq : 0 < q) :
    ∃ H : Hadron,
      H.word = negHopf ∧ H.word.IsPure ∧
      H.constituents = [KnotTheory.unknot, KnotTheory.unknot] ∧
      H.word.components = H.constituents.length ∧
      (closureOnTwo H.word).k = H.constituents.length ∧
      linkNumL (closureOnTwo H.word) = -1 ∧ ¬ IsSplitLink (closureOnTwo H.word) ∧
      crossingEnergy q qi H.word = -(2 * qi) ∧
      crossingEnergy q qi H.word < 0 := by
  refine ⟨hopfHadron, rfl, negHopf_isPure, rfl, rfl, closure_negHopf_card,
    linkNumL_closureOnTwo_negHopf, closureOnTwo_negHopf_not_split, crossingEnergy_negHopf q qi, ?_⟩
  apply crossingEnergy_neg_of_all_negative q qi hqi hq
  · intro l hl
    simp only [hopfHadron, negHopf, List.mem_cons, List.mem_nil_iff, or_false] at hl
    rcases hl with rfl | rfl <;> rfl
  · decide

end QOU.HadronExists
