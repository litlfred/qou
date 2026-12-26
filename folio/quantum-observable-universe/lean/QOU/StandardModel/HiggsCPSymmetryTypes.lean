import Mathlib.Data.List.Basic
import Mathlib.Data.Int.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic
import Mathlib.GroupTheory.FreeGroup.Reduce

/-!
# Symmetry types of the electroweak carrier closures: the linking-number obstruction

N12 sub-problems O6/O7 (2026-12-18). Audit note:
`/mnt/project-files/n12-electroweak-attack-2026-12-18/attack-O6-O7-higgs-symmetry.md`.

Three operations act on a braid word `w` (letters `±(i+1)` for `σᵢ^{±1}`):

* `mirror w` reverses every crossing with the letters kept in order. Its closure is the mirror
  image of the closure of `w`, with component orientations kept. This is the word part of the
  corpus antiparticle (`def:antiparticle`: CP image = mirror word plus dual strand weights).
* `w.reverse` reads the word backwards. Its closure is the closure of `w` with every component
  reversed (the corpus calls this time reversal).
* both together.

The linking number of a two-component closure is half the signed count of the crossings between
the two components (Rolfsen §5.D). We compute twice it, `linkTwice`, on the word, by following the
strands, with a component label for each starting position as input. The label list is checked to
be consistent with the closure (`closes`).

Proved here (ring-free ℤ arithmetic, no `sorry`, no axioms):

* `linkTwice_mirror`: the mirror negates the linking sum, for every word and labelling.
* `torus_linkTwice`: the two-strand word `σ₀ⁿ` has linking sum `n`; so for `n ≥ 1` the mirror
  changes it (`torus_mirror_changes_linkSum`), while the reversed word is the same word
  (`torus_reverse_eq`).
* concrete values for the electron `σ₀σ₁σ₀` (linking sum `2`), the Hopf link `σ₀²`, `T(2,4)`,
  `T(2,6)`, `T(2,8)`, and the belted word `σ₀²σ₁²σ₀σ₂⁻¹σ₁⁻³σ₂⁻¹` (linking sum `0`, so the
  obstruction is silent there).

What is cited, not formalised: the linking number is an invariant of oriented-link isotopy
(Rolfsen §5.D), so a link whose mirror has a different linking number is not isotopic to its mirror
(P fails), nor to its reversed mirror (CP fails, since reversing both components keeps `lk`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.HiggsCPSymmetryTypes

/-- Swap the entries at positions `i` and `i+1` of a label list (no-op out of range). -/
def swapAt : ℕ → List ℕ → List ℕ
  | 0, a :: b :: l => b :: a :: l
  | i + 1, a :: l => a :: swapAt i l
  | _, l => l

/-- Labels at positions `i`, `i+1` (default `0`). -/
def labelPair : ℕ → List ℕ → ℕ × ℕ
  | 0, a :: b :: _ => (a, b)
  | i + 1, _ :: l => labelPair i l
  | _, _ => (0, 0)

/-- Sign of a letter. -/
def sgn (a : ℤ) : ℤ := if 0 < a then 1 else -1

/-- Twice the linking number: the signed count of crossings between strands of different labels,
following the labels through the word. -/
def linkTwice : List ℤ → List ℕ → ℤ
  | [], _ => 0
  | a :: w, lab =>
      let i := a.natAbs - 1
      let p := labelPair i lab
      (if p.1 ≠ p.2 then sgn a else 0) + linkTwice w (swapAt i lab)

/-- Labels after the whole word. -/
def finalLabels : List ℤ → List ℕ → List ℕ
  | [], lab => lab
  | a :: w, lab => finalLabels w (swapAt (a.natAbs - 1) lab)

/-- The labelling is consistent with the closure: the labels return to their start. -/
def closes (w : List ℤ) (lab : List ℕ) : Prop := finalLabels w lab = lab

instance (w : List ℤ) (lab : List ℕ) : Decidable (closes w lab) := by
  unfold closes; infer_instance

/-- Mirror: reverse every crossing, letters kept in order. -/
def mirror (w : List ℤ) : List ℤ := w.map (fun a => -a)

theorem sgn_neg (a : ℤ) (ha : a ≠ 0) : sgn (-a) = -sgn a := by
  unfold sgn
  rcases lt_trichotomy a 0 with h | h | h
  · rw [if_pos (by omega), if_neg (by omega)]; norm_num
  · exact absurd h ha
  · rw [if_neg (by omega), if_pos h]

/-- **The mirror negates the linking sum** (letters are nonzero). -/
theorem linkTwice_mirror (w : List ℤ) (hw : ∀ a ∈ w, a ≠ 0) (lab : List ℕ) :
    linkTwice (mirror w) lab = - linkTwice w lab := by
  induction w generalizing lab with
  | nil => simp [mirror, linkTwice]
  | cons a w ih =>
    have ha : a ≠ 0 := hw a (by simp)
    have hw' : ∀ b ∈ w, b ≠ 0 := fun b hb => hw b (by simp [hb])
    simp only [mirror, List.map_cons, linkTwice, Int.natAbs_neg] at ih ⊢
    rw [ih hw', sgn_neg a ha]
    split_ifs <;> ring

/-- The mirror keeps the strand permutation, so it keeps the closure labelling. -/
theorem finalLabels_mirror (w : List ℤ) (lab : List ℕ) :
    finalLabels (mirror w) lab = finalLabels w lab := by
  induction w generalizing lab with
  | nil => rfl
  | cons a w ih => simp only [mirror, List.map_cons, finalLabels, Int.natAbs_neg] at ih ⊢; exact ih _

/-- The two-strand torus word `σ₀ⁿ`. -/
def torus (n : ℕ) : List ℤ := List.replicate n 1

theorem torus_reverse_eq (n : ℕ) : (torus n).reverse = torus n := by
  simp [torus, List.reverse_replicate]

/-- **`σ₀ⁿ` has linking sum `n`** for any two distinct labels on its two strands. -/
theorem torus_linkTwice (n : ℕ) : ∀ a b : ℕ, a ≠ b → linkTwice (torus n) [a, b] = n := by
  induction n with
  | zero => intro a b _; simp [torus, linkTwice]
  | succ n ih =>
    intro a b hab
    have := ih b a (Ne.symm hab)
    simp only [torus, List.replicate_succ] at this ⊢
    simp [linkTwice, labelPair, swapAt, sgn, hab, this]
    ring

theorem torus_nonzero (n : ℕ) : ∀ a ∈ torus n, a ≠ 0 := by
  intro a ha; simp [torus, List.mem_replicate] at ha; omega

/-- **P and CP obstruction for `T(2,n)`, `n ≥ 1`.** The mirror word has linking sum `-n ≠ n`. The
reversed mirror is the mirror of the same word (`torus_reverse_eq`), so it fails the same way. -/
theorem torus_mirror_changes_linkSum (n : ℕ) (hn : 1 ≤ n) :
    linkTwice (mirror (torus n)) [0, 1] ≠ linkTwice (torus n) [0, 1] ∧
    linkTwice (mirror (torus n).reverse) [0, 1] ≠ linkTwice (torus n) [0, 1] := by
  rw [torus_reverse_eq, linkTwice_mirror _ (torus_nonzero n), torus_linkTwice n 0 1 (by decide)]
  constructor <;> omega

/-- The closure of `σ₀ⁿ` has two components exactly when `n` is even: labels `[0,1]` close. -/
theorem torus_even_closes (k : ℕ) : closes (torus (2 * k)) [0, 1] := by
  unfold closes
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [show 2 * (k + 1) = 2 * k + 2 by ring]
    have h : ∀ m (lab : List ℕ), finalLabels (torus (m + 2)) lab
        = finalLabels (torus m) (swapAt 0 (swapAt 0 lab)) := by
      intro m lab
      simp only [torus, List.replicate_succ']
      induction m generalizing lab <;> simp_all [List.replicate_succ, finalLabels]
    rw [h]; simpa [swapAt] using ih

/-! ## Concrete carriers -/

/-- Electron `σ₀σ₁σ₀ ∈ B₃` (Hopf-link closure): strands `{0,2}` and `{1}`. -/
def electron : List ℤ := [1, 2, 1]
/-- The belted word `σ₀²σ₁²σ₀σ₂⁻¹σ₁⁻³σ₂⁻¹ ∈ B₄`: strands `{0,1,3}` (knot) and `{2}` (loop). -/
def belted : List ℤ := [1, 1, 2, 2, 1, -3, -2, -2, -2, -3]

theorem carrier_closures :
    closes electron [0, 1, 0] ∧ closes belted [0, 0, 1, 0] ∧
    closes (torus 2) [0, 1] ∧ closes (torus 4) [0, 1] ∧
    closes (torus 6) [0, 1] ∧ closes (torus 8) [0, 1] := by
  decide

/-- Linking sums: electron/Hopf `2` (lk 1), `T(2,4)` `4`, `T(2,6)` `6`, `T(2,8)` `8`, belted `0`. -/
theorem carrier_linkSums :
    linkTwice electron [0, 1, 0] = 2 ∧ linkTwice (torus 2) [0, 1] = 2 ∧
    linkTwice (torus 4) [0, 1] = 4 ∧ linkTwice (torus 6) [0, 1] = 6 ∧
    linkTwice (torus 8) [0, 1] = 8 ∧ linkTwice belted [0, 0, 1, 0] = 0 := by
  decide

/-- The electron is not mirror-invariant by the linking sum; the belted word is not obstructed. -/
theorem electron_mirror_obstructed_belted_not :
    linkTwice (mirror electron) [0, 1, 0] ≠ linkTwice electron [0, 1, 0] ∧
    linkTwice (mirror belted) [0, 0, 1, 0] = linkTwice belted [0, 0, 1, 0] := by
  decide

/-- Writhe (exponent sum): a conjugacy invariant of braid words. -/
def writhe (w : List ℤ) : ℤ := (w.map sgn).sum

/-- `σ₀^{2k}` is not conjugate to its mirror in `B₂` (writhe `2k` against `-2k`), for `k ≥ 1`. -/
theorem torus_writhe (n : ℕ) : writhe (torus n) = n ∧ writhe (mirror (torus n)) = -n := by
  simp [writhe, torus, mirror, sgn, List.map_replicate, List.sum_replicate]

/-! ## The belted word is conjugate to its mirror in `B₄` (Artin representation)

Artin's representation `B_n → Aut(F_n)`, `σᵢ : xᵢ ↦ xᵢ xᵢ₊₁ xᵢ⁻¹, xᵢ₊₁ ↦ xᵢ`, is faithful
(Artin's theorem, proved as `artinRep_injective`). We compute the images of the generators under the
automorphism of a word and check, in the free group, that `c β c⁻¹` and `mirror β` act the same,
for `c = σ₀σ₁σ₂σ₁⁻¹σ₀⁻²` (found by exhaustive search,
`computations/probes/higgs_belted_symmetry_certificate.py`). By faithfulness the two braids are
equal (`BraidWordEquality.belted_isConj_mirror`), so the belted word is conjugate to its mirror, and its closure is mirror-invariant
(the corpus "a word conjugate to its mirror keeps its class"). The same check gives `4₁`:
`(σ₀σ₁⁻¹)²` is conjugate to its mirror by `σ₀σ₁`.
-/

/-- Apply `σ_g^{±1}` (letter `g`) to a tuple of generator images, right-composing. -/
def artinStep {n : ℕ} (g : ℤ) (img : Fin n → FreeGroup (Fin n)) : Fin n → FreeGroup (Fin n) :=
  fun k =>
    let i := g.natAbs - 1
    if k.val = i then
      (if 0 < g then img k * img ⟨(k.val + 1) % n, Nat.mod_lt _ k.pos⟩ * (img k)⁻¹
       else img ⟨(k.val + 1) % n, Nat.mod_lt _ k.pos⟩)
    else if k.val = i + 1 then
      (if 0 < g then img ⟨i % n, Nat.mod_lt _ k.pos⟩
       else (img k)⁻¹ * img ⟨i % n, Nat.mod_lt _ k.pos⟩ * img k)
    else img k

/-- Generator images of the automorphism of a word. -/
def artin {n : ℕ} (w : List ℤ) : Fin n → FreeGroup (Fin n) :=
  w.foldl (fun img g => artinStep g img) FreeGroup.of

/-- Inverse word. -/
def invWord (w : List ℤ) : List ℤ := (w.map (fun a => -a)).reverse

def beltedConj : List ℤ := [1, 2, 3, -2, -1, -1]

set_option maxRecDepth 200000 in
/-- **The belted word and its mirror have the same Artin automorphism after conjugation.** -/
theorem belted_conj_mirror_artin :
    ∀ k : Fin 4, (artin (beltedConj ++ belted ++ invWord beltedConj) : Fin 4 → _) k
      = (artin (mirror belted) : Fin 4 → _) k := by
  intro k
  apply FreeGroup.toWord_injective
  revert k
  decide

/-- `4₁`: `(σ₀σ₁)(σ₀σ₁⁻¹)²(σ₀σ₁)⁻¹` has the Artin automorphism of the mirror word. -/
theorem fig8_conj_mirror_artin :
    ∀ k : Fin 3, (artin ([1, 2] ++ [1, -2, 1, -2] ++ invWord [1, 2]) : Fin 3 → _) k
      = (artin (mirror [1, -2, 1, -2]) : Fin 3 → _) k := by
  intro k
  apply FreeGroup.toWord_injective
  revert k
  decide

end QOU.StandardModel.HiggsCPSymmetryTypes
