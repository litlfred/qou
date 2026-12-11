import HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure
import QOU.BraidsAndKnots.KnotTheory
import Mathlib.Data.Fin.Basic
import Mathlib.Data.List.Basic

/-!
# QOU.KnotTheory.Brunnian — Unconditional Brunnian Property of the Borromean Rings

The defining property of a Brunnian link is that the link itself is nontrivial while every proper
sub-link is the trivial unlink (**Tier 1 Brunnianity**; see `QOU.Mass.BrunnianTierDisambiguation`
for the four-tier disambiguation table across the corpus). For the Borromean rings `𝓑₃`
(`borromeanRings` in `QOU.KnotTheory`), removing any one of the three closed components leaves
the trivial two-component unlink `U₂`, whereas `𝓑₃` itself is not equivalent to `U₃`.

## Unconditional Discharge (`prop:brunnian-property-of-borromean`)

`HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure` supplies:
1. `ClosedBraidEquiv` — the Reidemeister (R2, R3, far commutation) + Markov (cyclic conjugation
   and positive/negative stabilization) equivalence relation across all strand counts;
2. `jonesClosedBraid_eq_of_equiv` — soundness of `ClosedBraidEquiv` over every `[CommRing R]` via
   the spin-`1/2` Temperley–Lieb / Kauffman–Jones quantum trace;
3. `forgetStrand` — Artin's pure-braid component deletion tracking the moving column of strand
   `c : Fin 3` through `(σ₀ σ₁⁻¹)³`, yielding `σ₀ σ₀⁻¹` (`c = 0, 2`) and `σ₀⁻¹ σ₀` (`c = 1`),
   each equivalent in one Reidemeister II move to `unlinkClosedBraid 2`;
4. `borromeanClosedBraid_not_equiv_unlink3` — nontriviality of `𝓑₃` (`4 ≠ 14` in `ZMod 37`).

Note on column deletion vs component deletion: naive fixed-column filtering `deleteLetters` at
column `0` produces `(σ₀⁻¹)³` of writhe `-3` because strand `0` moves across columns
`0 → 1 → 2 → 1 → 0`; tracking the strand via `BraidWord.deleteStrandComponent` recovers the
true 2-component geometric sub-link `𝓑₃ \ K_i`.
-/

namespace QOU.KnotTheory.Brunnian

open QOU.KnotTheory
open HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure

/-- Naive fixed-column filtering on a list of braid letters (retained for API compatibility; see
    `BraidWord.deleteStrandComponent` for geometric pure-braid component deletion). -/
def deleteLetters (ℓ : List BraidLetter) (i : ℕ) : List BraidLetter :=
  ℓ.filterMap fun l =>
    if l.index = i ∨ l.index + 1 = i then
      none
    else if l.index > i then
      some ⟨l.index - 1, l.sign⟩
    else
      some l

/-- Naive fixed-column deletion on a `BraidWord` (see `BraidWord.deleteStrandComponent` for
    strand-tracked component deletion). -/
def BraidWord.deleteComponent (β : BraidWord) (i : ℕ) : BraidWord where
  name := β.name ++ "_col_minus_" ++ toString i
  strands := β.strands - 1
  letters := deleteLetters β.letters i
  components := if β.components > 0 then β.components - 1 else 0

/-- Converts a `CrossingSign` to `Bool` (`true` for `.positive`, `false` for `.negative`). -/
def crossingSignToBool : CrossingSign → Bool
  | .positive => true
  | .negative => false

/-- Converts `Bool` back to `CrossingSign`. -/
def crossingSignOfBool : Bool → CrossingSign
  | true => .positive
  | false => .negative

/-- Extracts in-range signed crossings `Fin n × Bool` from `List BraidLetter`. -/
def lettersToSigned (n : ℕ) : List BraidLetter → List (Fin n × Bool)
  | [] => []
  | l :: ls =>
      if h : l.index < n then
        (⟨l.index, h⟩, crossingSignToBool l.sign) :: lettersToSigned n ls
      else
        lettersToSigned n ls

/-- Converts signed crossings `List (Fin n × Bool)` back to `List BraidLetter`. -/
def signedToLetters {n : ℕ} : List (Fin n × Bool) → List BraidLetter
  | [] => []
  | c :: cs => ⟨c.1.val, crossingSignOfBool c.2⟩ :: signedToLetters cs

/-- Canonical `ClosedBraid` presentation associated to a `BraidWord`. -/
def toClosedBraid (β : BraidWord) : ClosedBraid where
  strands := β.strands
  word := lettersToSigned (β.strands - 1) β.letters

/-- Geometric pure-braid component deletion: tracks the strand starting at `c : Fin β.strands`
    through `β` via Artin's strand-forgetting map `forgetStrand`. -/
def BraidWord.deleteStrandComponent (β : BraidWord) (c : Fin β.strands) : BraidWord :=
  match hn : β.strands with
  | 0 => Fin.elim0 (Fin.cast hn c)
  | m + 1 =>
      let c' : Fin (m + 1) := Fin.cast hn c
      let subWord := forgetStrand c' (lettersToSigned m β.letters)
      { name := β.name ++ "_minus_strand_" ++ toString c'.val
        strands := m
        letters := signedToLetters subWord
        components := if β.components > 0 then β.components - 1 else 0 }

/-- `lettersToSigned` left-inverts `signedToLetters`. -/
theorem signedToLetters_roundtrip {k : ℕ} (w : List (Fin k × Bool)) :
    lettersToSigned k (signedToLetters w) = w := by
  induction w with
  | nil => rfl
  | cons c cs ih =>
      rcases c with ⟨i, b⟩
      cases b <;>
        simp [signedToLetters, lettersToSigned, crossingSignOfBool, crossingSignToBool,
          i.isLt, ih]

/-- Concrete Reidemeister–Markov unlink predicate: `β` closes to the trivial
    `β.components`-component unlink `U_{β.components}` under `ClosedBraidEquiv`. -/
def isUnlink (β : BraidWord) : Prop :=
  ClosedBraidEquiv (toClosedBraid β) (unlinkClosedBraid β.components)

/-- `toClosedBraid borromeanRings` equals `borromeanClosedBraid`. -/
theorem toClosedBraid_borromeanRings :
    toClosedBraid borromeanRings = borromeanClosedBraid := rfl

/-- `toClosedBraid trefoil` equals `trefoilClosedBraid`. -/
theorem toClosedBraid_trefoil :
    toClosedBraid trefoil = trefoilClosedBraid := rfl

/-- `toClosedBraid hopfLink` equals `hopfClosedBraid`. -/
theorem toClosedBraid_hopfLink :
    toClosedBraid hopfLink = hopfClosedBraid := rfl

/-- `toClosedBraid unknot` equals `unlinkClosedBraid 1`. -/
theorem toClosedBraid_unknot :
    toClosedBraid unknot = unlinkClosedBraid 1 := rfl

/-- `unknot` satisfies `isUnlink`. -/
theorem unknot_isUnlink : isUnlink unknot :=
  ClosedBraidEquiv.refl (unlinkClosedBraid 1)

/-- `trefoil` is not the unknot (`31 ≠ 5` in `ZMod 37`). -/
theorem trefoil_not_isUnlink : ¬ isUnlink trefoil :=
  trefoilClosedBraid_not_equiv_unlink1

/-- `hopfLink` is not the 2-component unlink (`30 ≠ 25` in `ZMod 37`). -/
theorem hopfLink_not_isUnlink : ¬ isUnlink hopfLink :=
  hopfClosedBraid_not_equiv_unlink2

/-- `borromeanRings` is not the 3-component unlink (`4 ≠ 14` in `ZMod 37`). -/
theorem borromeanRings_not_isUnlink : ¬ isUnlink borromeanRings :=
  borromeanClosedBraid_not_equiv_unlink3

/-- Explicit verification that naive fixed-column deletion at `0` produces `(σ₀⁻¹)³` of writhe `-3`,
    demonstrating why strand tracking (`BraidWord.deleteStrandComponent`) is required. -/
theorem naive_deleteComponent_borromean_zero_writhe :
    (BraidWord.deleteComponent borromeanRings 0).writhe = -3 := by decide

/-- **Unconditional Brunnian Property of the Borromean Rings (`prop:brunnian-property-of-borromean`):**
    Deleting any of the three closed strand components `i : Fin 3` of `borromeanRings` produces a
    two-component sub-link Reidemeister–Markov equivalent to the trivial two-component unlink `U₂`.

    -- Ref: [kawauchi1996] Survey of Knot Theory §1.5
    -- Ref: [leitner2026] prop:brunnian-property-of-borromean -/
theorem borromean_brunnian :
    ∀ i : Fin 3, isUnlink (BraidWord.deleteStrandComponent borromeanRings i) := by
  intro i
  unfold isUnlink
  have hclosed :
      toClosedBraid (BraidWord.deleteStrandComponent borromeanRings i) =
        (⟨2, forgetStrand i borromeanSignedWord⟩ : ClosedBraid) := by
    fin_cases i <;> rfl
  have hcomp : (BraidWord.deleteStrandComponent borromeanRings i).components = 2 := by
    fin_cases i <;> rfl
  rw [hclosed, hcomp]
  exact borromean_sublink_equiv_unlink2 i

/-- Decategorified corollary used by `rem:borromean-topological-confinement`: removing any single
    component of `borromeanRings` leaves the trivial two-component unlink, while `borromeanRings`
    itself is nontrivial. -/
theorem no_isolated_quark_in_borromean_baryon :
    (∀ i : Fin 3, isUnlink (BraidWord.deleteStrandComponent borromeanRings i)) ∧
      ¬ isUnlink borromeanRings :=
  ⟨borromean_brunnian, borromeanRings_not_isUnlink⟩

end QOU.KnotTheory.Brunnian

namespace QOU.BraidsAndKnots.Brunnian

/-- Module-path alias for `QOU.KnotTheory.Brunnian.borromean_brunnian`. -/
theorem borromean_brunnian :
    ∀ i : Fin 3,
      QOU.KnotTheory.Brunnian.isUnlink
        (QOU.KnotTheory.Brunnian.BraidWord.deleteStrandComponent
          QOU.KnotTheory.borromeanRings i) :=
  QOU.KnotTheory.Brunnian.borromean_brunnian

end QOU.BraidsAndKnots.Brunnian
