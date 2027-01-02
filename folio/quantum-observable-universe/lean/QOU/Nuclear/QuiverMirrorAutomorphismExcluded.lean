import QOU.Nuclear.ChiralityGradedCount

set_option autoImplicit false

/-!
# QOU.QBeta.QuiverMirrorAutomorphismExcluded — M1 search-space pruning (D1, first rung)

Formalize-first for the `qou-q9ih` (Q,W) construction: before scanning quivers,
prune the implementation class. The target datum is the pair `(4, 3)` of Stokes
constants of `5₂`, read as a pair of DT counts that an involution `σ` exchanges. The
candidate implementations split into two classes:

* **count-invariant symmetries** — `σ` acts by a structure map that
  *preserves* the DT count: a quiver automorphism, the opposite-quiver duality
  `Q ↦ Q^op` (DT-invariant), or any DT-preserving equivalence of the sector
  category;
* **sector-moving actions** — `σ` moves the stability datum to a
  genuinely different ray (the M2 finding: distinct Borel rays in the abelian
  spectrum, `RouteCM3CategoryIdentification`).

**The swap is not the mirror image.** The numbers `4` and `3` are Stokes constants of two different pairs of
branches, and the mirror image of `5₂` exchanges neither. At `q = 0` it changes the sign of every Stokes constant
(`QCalculus.FiveTwoStokesQSeries.fiveTwo_mirror_stokes`). So the reading of
`σ` as the mirror image, from which this file started, is wrong for this pair. The theorems are about any count `Ω`
and any map `σ`, and they stay valid. They say nothing about the mirror image of `5₂`.

**The theorems below exclude the whole first class**: if the count `Ω` is
invariant under `σ`, every readable pair has equal
entries (bar-odd `0`), so the `(4, 3)` datum is unreachable — and
conversely the datum *forces* `Ω(σd) ≠ Ω(d)`, i.e. any faithful M1
construction must break count-invariance, which a quiver (anti)automorphism
cannot. The M1 search space is therefore **(quiver, potential, TWO stability
rays)** — never (quiver + automorphism). This extends
`Driver14CharacterVarietyDTMenu.no_scalar_matches_chirality_split_datum`
(no scalar *reading* works) one level up: no count-preserving *symmetry
implementation* works either.

Same species as `ChiralityGradedCount`: input-free statements about arbitrary
count functions — the knot numbers enter only through the existing literature
`def`s (`dtSplit52`), quoted in the exclusion corollary. Nothing here
constructs a (Q,W) or derives a DT integer (anti-laundering: the search
remains open; this only says where not to search).

## References

- [kontsevich-soibelman2008] https://doi.org/10.48550/arXiv.0811.2435 (DT counts; op-invariance)
- [leitner2026] docs/audits/2026-08-11-aomega-internal-derivation-attack-options.md (D1/M1);
  QOU/QBeta/ChiralityGradedCount.lean (the pair machinery);
  QOU/QBeta/RouteCM3CategoryIdentification.lean (distinct Borel rays, M2).
-/

namespace QOU.QBeta.QuiverMirrorAutomorphismExcluded

open QOU.QBeta.ChiralityGradedCount

universe u

variable {D : Type u}

/-- The pair read off a sector `d` under a map `σ`:
`(Ω d, Ω (σ d))` — "the count here, the count at the image sector". -/
def sectorPair (Ω : D → Int) (σ : D → D) (d : D) : Split :=
  (Ω d, Ω (σ d))

/-- For an involutive `σ`, moving the base sector by `σ` swaps the
pair. Here `ChiralityGradedCount.mirror` is the name of the swap of a pair. -/
theorem sectorPair_swap_of_involutive (Ω : D → Int) (σ : D → D)
    (hinv : ∀ e, σ (σ e) = e) (d : D) :
    sectorPair Ω σ (σ d) = ChiralityGradedCount.mirror (sectorPair Ω σ d) := by
  unfold sectorPair ChiralityGradedCount.mirror
  rw [hinv d]

/-- **The exclusion**: a count-invariant `σ` forces the two entries of every
readable pair to be equal — the bar-odd part vanishes identically. -/
theorem barOdd_zero_of_count_invariant (Ω : D → Int) (σ : D → D)
    (hσ : ∀ e, Ω (σ e) = Ω e) (d : D) :
    barOdd (sectorPair Ω σ d) = 0 := by
  unfold sectorPair barOdd
  rw [hσ d]
  omega

/-- A count-invariant implementation can never read a pair with different entries (`IsChiral`). -/
theorem not_chiral_of_count_invariant (Ω : D → Int) (σ : D → D)
    (hσ : ∀ e, Ω (σ e) = Ω e) (d : D) :
    ¬ IsChiral (sectorPair Ω σ d) := by
  intro hchi
  exact (chiral_iff_odd_ne_zero _).mp hchi
    (barOdd_zero_of_count_invariant Ω σ hσ d)

/-- **Corollary at the literature datum**: no count-invariant implementation
reaches the `5₂` pair `(4, 3)`, so quiver automorphisms and op-duality do not
exchange its entries. -/
theorem count_invariant_excludes_five_two (Ω : D → Int) (σ : D → D)
    (hσ : ∀ e, Ω (σ e) = Ω e) (d : D) :
    sectorPair Ω σ d ≠ dtSplit52 := by
  intro h
  have h0 := barOdd_zero_of_count_invariant Ω σ hσ d
  rw [h] at h0
  exact absurd h0 (by decide)

/-- **The positive direction**: reading the `(4, 3)` datum *forces* `σ` to change
the count — `Ω(σd) ≠ Ω(d)`. So a `σ` that exchanges the two entries moves the
sector and is no DT-preserving symmetry. -/
theorem five_two_forces_count_breaking (Ω : D → Int) (σ : D → D) (d : D)
    (h : sectorPair Ω σ d = dtSplit52) : Ω (σ d) ≠ Ω d := by
  unfold sectorPair dtSplit52 at h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp at h1 h2
  omega

end QOU.QBeta.QuiverMirrorAutomorphismExcluded
