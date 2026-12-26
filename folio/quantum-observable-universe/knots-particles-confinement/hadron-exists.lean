import QOU.Core.Basic
import QOU.Confinement.HadronDisplay
import QOU.BraidsAndKnots.GenBraid.PrimeKnots
import BraidKnotOctonion.Topology.PL.ClosureLinkingNumber


/-!
# QOU.Hadron.exists — existence of hadrons

A crossing-stable hadron exists: two left-handed trefoils (prime knots) linked by the negative Hopf
link form a non-split link, with linking number `-1`, and have crossing energy `-2 q⁻¹ < 0`
(`QOU.HadronExists.hadron_exists_stable`). Non-split is `QOU.MathlibExt.PL.IsSplitLink`: not
Δ-equivalent to a link whose components fall into two nonempty groups on the two sides of a plane.
`Hadron.exists` records only that the `Hadron` type is inhabited.

LaTeX: `\label{prop:hadron-exists}`

## References

- [leitner2026] §4-braids-and-knots/hadron-exists
- [atiyah1990] Geometry and Physics of Knots
-/

namespace QOU

/-- The `Hadron` type is inhabited (two trefoils at `θ = φ = 0`). This carries no
    energy content; the witness with negative crossing energy is
    `QOU.HadronExists.hadron_exists_stable` below. -/
-- Ref: [atiyah1990] Geometry and Physics of Knots
theorem Hadron.exists : Nonempty Hadron :=
  ⟨{ theta := 0
     phi := 0
     constituents := [QOU.KnotTheory.trefoil, QOU.KnotTheory.trefoil]
     constituents_nonempty := by simp }⟩

end QOU

/-!
## A hadron with negative crossing energy

`def:crossing-energy` assigns to a composite with linking braid word `β` the sum over the
crossings of `β` of `q` (positive crossing) and `-q⁻¹` (negative crossing). Ring-first, the
inverse is a second parameter `qi` with `q * qi = 1` where it is needed; the energy itself is a
polynomial in `q` and `qi` over any commutative ring. A composite whose linking word has only
negative crossings has energy `-(c · qi)`, `c` the crossing count; once `q` is realised as a
positive element of an ordered ring, `qi` is positive too and the energy is negative. The
witness links two left-handed trefoils `σ₁⁻³` (prime knots: they have genus one, and every knot of
genus one is prime, `QOU.MathlibExt.PL.GeomBraid.trefoil_prime`) by the negative Hopf link `σ₁⁻²` (written
`σ_0⁻²` with zero-based generator index). The constituents' own words are all-negative too, so
their crossing energies are negative as well.

The link is non-split. The closure of the linking word `σ₁⁻²` has linking number `-1`
(`GeomBraid.linkNumL_closure_negHopf`), and so does the composite itself, realised as the closure
of `σ₁⁻³ σ₂⁻² σ₃⁻³` in `B₄`, each trefoil on its own pair of strands and the clasp `σ₂⁻²` between
them (`GeomBraid.linkNumL_closure_hadronWord`). A link of two components with nonzero linking
number is not split (`not_isSplitLink_of_linkNumL_ne_zero`).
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

/-- A hadron composite `𝔥 = [K_1, …, K_n]_p ⊕ 𝓛`: base point and constituent knots (`Hadron`)
together with the braid word of the linking `𝓛`. -/
structure LinkedHadron where
  /-- Base point and constituents. -/
  hadron : Hadron
  /-- Braid word of the linking. -/
  linking : BraidWord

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

/-- The left-handed trefoil `3₁*`, the closed braid `σ_0⁻³` in `B_2` (mirror of `trefoil`). -/
def leftTrefoil : BraidWord where
  name := "3_1*"
  strands := 2
  letters := [⟨0, .negative⟩, ⟨0, .negative⟩, ⟨0, .negative⟩]
  components := 1

/-- Two left-handed trefoils at the base point `(0, 0)`, linked by the negative Hopf link. -/
noncomputable def hopfHadron : LinkedHadron where
  hadron :=
    { theta := 0
      phi := 0
      constituents := [leftTrefoil, leftTrefoil]
      constituents_nonempty := by simp }
  linking := negHopf

/-- The closure in `ℝ³` of a braid word on two strands. -/
noncomputable def closureOnTwo (β : BraidWord) : MathlibExt.PL.PolygonalLink ℝ (Fin 3 → ℝ) :=
  GeomBraid.closureLink (GeomBraid.toBraidWord (β.letters.map fun l => ((0 : Fin 1), decide (l.sign = .positive))))

/-- **The left-handed trefoil is a prime knot.** -/
theorem leftTrefoil_prime : MathlibExt.PL.IsPrimeKnot (closureOnTwo leftTrefoil) := GeomBraid.trefoil_prime.2

/-- The closure of the negative Hopf link has two components. -/
theorem closure_negHopf_card : (closureOnTwo negHopf).k = 2 := by
  have h := (GeomBraid.closureLink_mirror (GeomBraid.toBraidWord (LinkCarrier.pos (LinkCarrier.torusWord 1 (2 * 0 + 2))))).card_eq
  exact h.symm.trans (GeomBraid.seifertGenus_two_strand_even 0).1

/-- The closure of the linking word is the closure of `GeomBraid.negHopfWord`. -/
theorem closureOnTwo_negHopf : closureOnTwo negHopf = GeomBraid.closureLink GeomBraid.negHopfWord :=
  rfl

/-- **The closure of the linking word has linking number `-1`.** -/
theorem linkNumL_closureOnTwo_negHopf : linkNumL (closureOnTwo negHopf) = -1 := by
  rw [closureOnTwo_negHopf]; exact GeomBraid.linkNumL_closure_negHopf

/-- **The closure of the linking word is not split.** -/
theorem closureOnTwo_negHopf_not_split : ¬ IsSplitLink (closureOnTwo negHopf) := by
  rw [closureOnTwo_negHopf]; exact GeomBraid.closure_negHopf_not_split

/-- The crossing energy of the negative Hopf link is `-2 qi`, over any commutative ring. -/
theorem crossingEnergy_negHopf {R : Type*} [CommRing R] (q qi : R) :
    crossingEnergy q qi negHopf = -(2 * qi) := by
  simp only [crossingEnergy, negHopf, letterEnergy, List.map_cons, List.map_nil,
    List.sum_cons, List.sum_nil]
  ring

/-- **`prop:hadron-exists`.** In any ordered commutative ring in which the aether deformation parameter `q`
is positive with inverse `qi`, there is a crossing-stable hadron: two left-handed trefoils linked by
the negative Hopf link. The closure of the linking word has as many components as constituents,
linking number `-1`, and is not split; the composite itself, the closure of `σ₁⁻³ σ₂⁻² σ₃⁻³` in
`B₄`, has two components, linking number `-1`, and is not split. The crossing energy is
`-2 qi < 0`, and each constituent is a prime knot and has a word with negative crossing energy
(`-3 qi`). -/
theorem hadron_exists_stable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hqi : q * qi = 1) (hq : 0 < q) :
    ∃ H : LinkedHadron,
      H.linking.components = H.hadron.constituents.length ∧
      (closureOnTwo H.linking).k = H.hadron.constituents.length ∧
      linkNumL (closureOnTwo H.linking) = -1 ∧ ¬ IsSplitLink (closureOnTwo H.linking) ∧
      (GeomBraid.closureLink GeomBraid.hadronWord).k = H.hadron.constituents.length ∧
      linkNumL (GeomBraid.closureLink GeomBraid.hadronWord) = -1 ∧
      ¬ IsSplitLink (GeomBraid.closureLink GeomBraid.hadronWord) ∧
      crossingEnergy q qi H.linking = -(2 * qi) ∧
      crossingEnergy q qi H.linking < 0 ∧
      H.hadron.constituents = [leftTrefoil, leftTrefoil] ∧
      ∀ K ∈ H.hadron.constituents,
        crossingEnergy q qi K = -(3 * qi) ∧ crossingEnergy q qi K < 0 ∧ IsPrimeKnot (closureOnTwo K) := by
  have hK : crossingEnergy q qi leftTrefoil = -(3 * qi) := by
    simp only [crossingEnergy, leftTrefoil, letterEnergy, List.map_cons, List.map_nil,
      List.sum_cons, List.sum_nil]
    ring
  have hKneg : crossingEnergy q qi leftTrefoil < 0 := by
    apply crossingEnergy_neg_of_all_negative q qi hqi hq
    · intro l hl
      simp only [leftTrefoil, List.mem_cons, List.mem_nil_iff, or_false] at hl
      rcases hl with rfl | rfl | rfl <;> rfl
    · decide
  refine ⟨hopfHadron, rfl, closure_negHopf_card, linkNumL_closureOnTwo_negHopf,
    closureOnTwo_negHopf_not_split, GeomBraid.closureLink_hadronWord_k,
    GeomBraid.linkNumL_closure_hadronWord, GeomBraid.closure_hadronWord_not_split,
    crossingEnergy_negHopf q qi, ?_, rfl, ?_⟩
  · apply crossingEnergy_neg_of_all_negative q qi hqi hq
    · intro l hl
      simp only [hopfHadron, negHopf, List.mem_cons, List.mem_nil_iff, or_false] at hl
      rcases hl with rfl | rfl <;> rfl
    · decide
  · intro K hKmem
    simp only [hopfHadron, List.mem_cons, List.mem_nil_iff, or_false, or_self] at hKmem
    subst hKmem
    exact ⟨hK, hKneg, leftTrefoil_prime⟩

end QOU.HadronExists
