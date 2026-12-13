import Mathlib.GroupTheory.Perm.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import QOU.StandardModel.ThreeStrandPureBraidMilnor

set_option autoImplicit false

/-!
# Named choice N26 as a definition on conjugacy classes

Owner question, 2026-12-13: can N26 ("one strand per constituent; a hadron or lepton word is the
shortest pure braid with the prescribed pairwise linking whose closure is non-split") be restated
with particles as **non-split conjugacy classes of pure braids**, and the shortest word only a
writing convention? This file proves the pieces of that restatement that can be proved.

## Part A: one strand per constituent is forced by independent labels

Each strand of a word carries a label (the strand label `W ⊠ V` of the labelled mass), and the
Reshetikhin–Turaev invariant of a labelled closure colours each *component* by one object. On the
`q = 1` shadow of the Hecke algebra a braid acts on labellings `s : Fin n → L` through its
permutation `π`, and the diagonal entry of that action at `s` is `1` exactly when `s ∘ π = s`.

* `forall_fixed_iff`: when `L` has at least two labels, every labelling is fixed by `π` iff
  `π = 1`, i.e. iff the braid is pure.
* `trace_labelPerm`: the trace of the label permutation matrix counts the fixed labellings.
* `trace_eq_card_pow_iff`: that trace equals `|L| ^ n` (every one of the `|L|^n` constituent
  states survives) iff `π = 1`.

So with rank-two labels (named choice N46: `rank V = 2`), "the `n` constituents carry independent
labels" and "the word on `n` strands is pure" are the same statement. What this does *not* derive
is the strand count itself: a link whose braid index exceeds its number of components (the
Whitehead link: two unknotted components, braid index three) has no pure representative. So the
residue of N26 is "the particle link has braid index equal to its number of components".

## Part B: the shortest class is one class

The four pure, pairwise `lk = 0`, non-identity words of length six are the cubes of the four
neutral vertices (`ThreeStrandPureBraidMilnor.length_six_classification`). Here they are shown to
lie in **one** conjugacy class of `B₃`, by comparing Artin actions (faithful: Artin 1925; Birman
1974, ch. 1): conjugating by `Δ = σ₀σ₁σ₀` and by single letters carries each cube to each other.
So "the class of least word length" names one class, and which cube is written is a convention.
The selection by length is not empty: `V⁶` is also pure, pairwise `lk = 0` and non-split
(`μ̄(123) = 2`), a different class, excluded only by length. The selector is the conjugacy
invariant `ℓ_min(C) = min {|w| : w ∈ C}`, not the length of a written word.

Ref: [birman1974] J. S. Birman, *Braids, Links, and Mapping Class Groups* (1974), ch. 1 and §2.2
(Markov's theorem; conjugation is the first Markov move). [birman-ko-lee1998] J. S. Birman,
K. H. Ko and S. J. Lee, *A new approach to the word and conjugacy problems in the braid groups*,
Adv. Math. 139 (1998) 322. F. A. Garside, *The braid group and other groups*, Quart. J. Math. 20
(1969) 235 (solution of the conjugacy problem). E. A. Elrifai and H. R. Morton, *Algorithms for
positive braids*, Quart. J. Math. 45 (1994) 479 (super summit set). [milnor1954] J. Milnor, *Link
groups*, Ann. of Math. 59 (1954) 177.
-/

namespace QOU.StandardModel.PureBraidConjugacyClass

/-! ## Part A -/

section PartA

variable {n : ℕ} {L : Type*}

/-- With at least two labels, a permutation fixes every labelling iff it is the identity. -/
theorem forall_fixed_iff [Nontrivial L] (π : Equiv.Perm (Fin n)) :
    (∀ s : Fin n → L, s ∘ π = s) ↔ π = 1 := by
  constructor
  · intro h
    apply Equiv.ext
    intro i
    classical
    obtain ⟨a, b, hab⟩ := exists_pair_ne L
    by_contra hne
    let s : Fin n → L := fun k => if k = i then a else b
    have hs := congrFun (h s) (π.symm i)
    simp only [Function.comp_apply, Equiv.apply_symm_apply, s] at hs
    have hi : π.symm i ≠ i := by
      intro he
      apply hne
      have := congrArg π he
      rw [Equiv.apply_symm_apply] at this
      rw [Equiv.Perm.one_apply]
      exact this.symm
    simp [hi] at hs
    exact hab hs
  · rintro rfl s
    rfl

/-- The `q = 1` action of a braid with permutation `π` on labellings, as a matrix. -/
def labelPerm [DecidableEq L] (R : Type*) [Zero R] [One R] (π : Equiv.Perm (Fin n)) :
    Matrix (Fin n → L) (Fin n → L) R :=
  fun s t => if t = s ∘ π then 1 else 0

/-- Its trace counts the labellings fixed by `π`. -/
theorem trace_labelPerm [Fintype L] [DecidableEq L] (R : Type*) [AddCommMonoidWithOne R]
    (π : Equiv.Perm (Fin n)) :
    Matrix.trace (labelPerm (L := L) R π) =
      ((Finset.univ.filter (fun s : Fin n → L => s ∘ π = s)).card : R) := by
  classical
  simp only [Matrix.trace, Matrix.diag, labelPerm]
  rw [Finset.sum_ite, Finset.sum_const_zero, add_zero, Finset.sum_const, nsmul_one]
  congr 2
  ext s
  simp [eq_comm]

/-- Every one of the `|L|^n` constituent states survives the `q = 1` trace iff the braid is
pure. -/
theorem trace_eq_card_pow_iff [Fintype L] [DecidableEq L] [Nontrivial L]
    (π : Equiv.Perm (Fin n)) :
    Matrix.trace (labelPerm (L := L) ℤ π) = (Fintype.card L : ℤ) ^ n ↔ π = 1 := by
  classical
  rw [trace_labelPerm, ← forall_fixed_iff (L := L)]
  have hall : (Finset.univ : Finset (Fin n → L)).card = Fintype.card L ^ n := by
    simp
  constructor
  · intro h s
    have hcard : (Finset.univ.filter (fun s : Fin n → L => s ∘ π = s)).card =
        (Finset.univ : Finset (Fin n → L)).card := by
      rw [hall]; exact_mod_cast h
    have := Finset.filter_card_eq hcard s (Finset.mem_univ s)
    exact this
  · intro h
    rw [Finset.filter_true_of_mem (fun s _ => h s), hall]
    push_cast; rfl

/-- The electron word `σ₀σ₁σ₀` permutes strands `0 ↔ 2`: of its `2³ = 8` rank-two strand
labellings only `4 = 2²` survive (two components), so it is not one strand per constituent. -/
theorem electron_word_fixed_labellings :
    (Finset.univ.filter
      (fun s : Fin 3 → Fin 2 => s ∘ (Equiv.swap (0 : Fin 3) 2) = s)).card = 4 := by
  decide

end PartA

/-! ## Part B -/

section PartB

open QOU.StandardModel.ThreeStrandPureBraidMilnor
open QOU.StandardModel.StrandComponentLedger (Letter Word)

/-- Two braid words define the same braid iff they act equally on `x₀, x₁, x₂` (Artin's
representation is faithful). -/
def sameBraid (u w : Word) : Bool :=
  (List.range 3).all (fun j => red (act u j) == red (act w j))

/-- `g w g⁻¹` as a word. -/
def conjBy (g w : Word) : Word := g ++ w ++ finv g

/-- Garside's half twist `Δ = σ₀σ₁σ₀`. -/
def delta : Word := [(0, true), (1, true), (0, true)]

def v1 : Word := [(0, true), (1, false)]   -- σ₀σ₁⁻¹, the photon vertex
def v2 : Word := [(0, false), (1, true)]   -- σ₀⁻¹σ₁
def v3 : Word := [(1, true), (0, false)]   -- σ₁σ₀⁻¹
def v4 : Word := [(1, false), (0, true)]   -- σ₁⁻¹σ₀

/-- `Δ V³ Δ⁻¹ = (σ₁σ₀⁻¹)³`. -/
theorem conj_delta_v1_v3 : sameBraid (conjBy delta (cube v1)) (cube v3) = true := by
  decide +kernel

/-- Cyclic rotation: `σ₀⁻¹ (σ₁σ₀⁻¹)³ σ₀ = (σ₀⁻¹σ₁)³`. -/
theorem conj_v3_v2 : sameBraid (conjBy [(0, false)] (cube v3)) (cube v2) = true := by
  decide +kernel

/-- Cyclic rotation: `σ₁⁻¹ (σ₀σ₁⁻¹)³ σ₁ = (σ₁⁻¹σ₀)³`. -/
theorem conj_v1_v4 : sameBraid (conjBy [(1, false)] (cube v1)) (cube v4) = true := by
  decide +kernel

/-- Sanity: `sameBraid` separates the vertex cube from the identity. -/
theorem v1_cube_ne_one : sameBraid (cube v1) [] = false := by decide +kernel

/-- `V⁶` is pure with pairwise `lk = 0` and `μ̄(123) = 2 ≠ 0`, so non-split: a second class
meeting every condition of N26 except least length. -/
theorem v1_sixth_pure_nonsplit :
    pureLkZero (cube v1 ++ cube v1) = true ∧ mu123 (cube v1 ++ cube v1) = 2 := by
  decide +kernel

end PartB

end QOU.StandardModel.PureBraidConjugacyClass
