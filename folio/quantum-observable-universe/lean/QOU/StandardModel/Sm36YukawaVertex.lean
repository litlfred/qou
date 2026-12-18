import QOU.StandardModel.StandardModelCompletenessAndObstructions
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.NoncommRing

/-!
# SM-36 rows 24-27: the Yukawa vertex as a Conditional word

Issue #14066. The four Yukawa rows (`yukawaSinglet pR rR`) are given an operator only
**conditionally**: the class `YukawaSandwichReading` carries the Y3 sandwich word
`Π_L(s₀) · s₁⁸ · Π_R(s₀)` (Reading chosen by the owner in PR #14082; the Higgs leg `s₁⁸` is the
`T(2,8)` word of PR #14095) as a **premise** on Hecke data. No instance is supplied. Nothing is
measured and no particle identification is asserted.

Derived from the class alone (sorry-free): the chirality flip through the Higgs word is divisible
by `h`, i.e. every Yukawa row operator vanishes classically (`h = 0`).
The rows `higgsSym 0/2/4` (21-23) are not wired: PR #14095 fixes the leg word, not a map from the
degree to a word.
-/

namespace QOU.StandardModel.Sm36YukawaVertex

open QOU.StandardModel.StandardModelCompletenessAndObstructions

/-- Premise: Hecke generators with the quadratic relation, and the Yukawa vertex word. -/
class YukawaSandwichReading (S A : Type*) [CommRing S] [Ring A] [Algebra S A] where
  q : S
  qi : S
  s0 : A
  s1 : A
  inv : qi * q = 1
  rel0 : s0 * s0 = 1 + (q - qi) • s0
  rel1 : s1 * s1 = 1 + (q - qi) • s1
  /-- the vertex word of a Yukawa row `(pR, rR)` is the Y3 sandwich -/
  word : ℕ → ℕ → A
  word_eq : ∀ p r, word p r = (s0 + qi • (1 : A)) * s1 ^ 8 * (q • (1 : A) - s0)

variable {S A : Type*} [CommRing S] [Ring A] [Algebra S A]

theorem chiral_mul_zero (q qi : S) (s : A) (hq : qi * q = 1)
    (hs : s * s = 1 + (q - qi) • s) :
    (s + qi • (1 : A)) * (q • (1 : A) - s) = 0 := by
  have e1 : (s + qi • (1 : A)) * (q • (1 : A) - s)
      = q • s - s * s + (q * qi) • (1 : A) - qi • s := by
    simp only [add_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_add,
      smul_smul]
    abel
  rw [e1, hs, mul_comm q qi, hq, sub_smul, one_smul]
  abel

theorem pow_eight_sub_one (h : S) (s : A) (hs : s * s = 1 + h • s) :
    s ^ 8 - 1 = h • (s * (s ^ 6 + s ^ 4 + s ^ 2 + 1)) := by
  have hsq : s ^ 2 - 1 = h • s := by rw [sq, hs]; abel
  have : s ^ 8 - 1 = (s ^ 2 - 1) * (s ^ 6 + s ^ 4 + s ^ 2 + 1) := by noncomm_ring
  rw [this, hsq, smul_mul_assoc]

/-- Under the reading, every Yukawa word is `h = q - qi` times an algebra element. -/
theorem yukawa_word_divisible [R : YukawaSandwichReading S A] (p r : ℕ) :
    ∃ y : A, R.word p r = (R.q - R.qi) • y := by
  have hz := chiral_mul_zero R.q R.qi R.s0 R.inv R.rel0
  have h8 : R.s1 ^ 8 = 1 + (R.q - R.qi) • (R.s1 * (R.s1 ^ 6 + R.s1 ^ 4 + R.s1 ^ 2 + 1)) := by
    rw [← pow_eight_sub_one (R.q - R.qi) R.s1 R.rel1]; abel
  refine ⟨(R.s0 + R.qi • (1 : A)) * (R.s1 * (R.s1 ^ 6 + R.s1 ^ 4 + R.s1 ^ 2 + 1))
      * (R.q • (1 : A) - R.s0), ?_⟩
  rw [R.word_eq, h8, mul_add, mul_one, add_mul, hz, zero_add, mul_smul_comm, smul_mul_assoc]

/-- The operator of a table row: the Yukawa word on rows 24-27, nothing elsewhere. -/
def rowWord [R : YukawaSandwichReading S A] (c : QouOperatorClass) : Option A :=
  match operatorMultiIndex c with
  | .yukawaSinglet p r => some (R.word p r)
  | _ => none

theorem rowWord_yukawaUp [R : YukawaSandwichReading S A] :
    rowWord (S := S) (A := A) .yukawaUpQuark = some (R.word 2 0) := rfl

theorem rowWord_yukawaDown [R : YukawaSandwichReading S A] :
    rowWord (S := S) (A := A) .yukawaDownQuark = some (R.word 2 2) := rfl

theorem rowWord_yukawaLepton [R : YukawaSandwichReading S A] :
    rowWord (S := S) (A := A) .yukawaChargedLepton = some (R.word 0 2) := rfl

theorem rowWord_yukawaNuR [R : YukawaSandwichReading S A] :
    rowWord (S := S) (A := A) .yukawaAndMajoranaSeesawNuR = some (R.word 0 0) := rfl

end QOU.StandardModel.Sm36YukawaVertex
