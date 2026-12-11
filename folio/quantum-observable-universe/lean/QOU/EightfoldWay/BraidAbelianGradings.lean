import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Group.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.Order.Group.Int
import Mathlib.Tactic

/-!
# Additive gradings on braid words see only the writhe

Bean `qou-n6ls` (a third knot grading orthogonal to `(n, T₃)`). Any grading that is
additive under braid composition is a group homomorphism `φ : B_n → A` into an abelian
group. The braid relation `σᵢ σᵢ₊₁ σᵢ = σᵢ₊₁ σᵢ σᵢ₊₁` forces `φ σᵢ = φ σᵢ₊₁`, so every such
`φ` takes one value on all generators: it is a multiple of the writhe (exponent sum).

Consequence for the flavour Cartan: a third grading independent of strand number `n`,
the `V`-weight `T₃` and the writhe cannot be additive on the full braid group. It has to
live on a smaller group (for example the pure braid group, whose abelian gradings are the
pairwise linking numbers, rank `C(n, 2)`) or be non-additive.

Tier: proved (standard; abelianisation of `B_n` is `ℤ`, Artin 1925). Statement only uses
the braid relation, so it holds for any group with generators satisfying it.
-/

namespace QOU.EightfoldWay.BraidAbelianGradings

/-- In a commutative group, `x y x = y x y` forces `x = y`. -/
theorem eq_of_braid_comm {A : Type*} [CommGroup A] {x y : A} (h : x * y * x = y * x * y) :
    x = y := by
  have h' : x * (x * y) = y * (x * y) := by
    calc x * (x * y) = x * y * x := by rw [mul_comm x y, ← mul_assoc, mul_comm x y]
      _ = y * x * y := h
      _ = y * (x * y) := by rw [mul_assoc, mul_comm x y]
  exact mul_right_cancel h'

/-- **An abelian grading takes the same value on braid-adjacent generators.** -/
theorem hom_eq_of_braid {G A : Type*} [Group G] [CommGroup A] (φ : G →* A) {a b : G}
    (h : a * b * a = b * a * b) : φ a = φ b := by
  apply eq_of_braid_comm
  simpa only [map_mul] using congrArg φ h

/-- **All generators get one value.** For generators `σ : Fin (k+1) → G` with the braid
relation between neighbours, every abelian grading is constant on them. -/
theorem hom_const_on_generators {G A : Type*} [Group G] [CommGroup A] (φ : G →* A)
    {k : ℕ} (σ : Fin (k + 1) → G)
    (hbr : ∀ i : Fin k, σ i.castSucc * σ i.succ * σ i.castSucc
      = σ i.succ * σ i.castSucc * σ i.succ) :
    ∀ i, φ (σ i) = φ (σ 0) := by
  intro i
  induction i using Fin.induction with
  | zero => rfl
  | succ i ih => rw [← hom_eq_of_braid φ (hbr i), ih]

/-- **Additive gradings of braid words are multiples of the writhe.** For a word
`w : List (Fin (k+1) × Bool)` (generator index, sign) evaluated in `G`, an abelian grading
`φ` takes the value `φ(σ₀)^(writhe w)`. -/
def evalWord {G : Type*} [Group G] {k : ℕ} (σ : Fin (k + 1) → G) :
    List (Fin (k + 1) × Bool) → G
  | [] => 1
  | (i, true) :: w => σ i * evalWord σ w
  | (i, false) :: w => (σ i)⁻¹ * evalWord σ w

/-- Exponent sum of a braid word. -/
def writhe {k : ℕ} : List (Fin (k + 1) × Bool) → ℤ
  | [] => 0
  | (_, true) :: w => 1 + writhe w
  | (_, false) :: w => -1 + writhe w

theorem hom_eq_zpow_writhe {G A : Type*} [Group G] [CommGroup A] (φ : G →* A)
    {k : ℕ} (σ : Fin (k + 1) → G)
    (hbr : ∀ i : Fin k, σ i.castSucc * σ i.succ * σ i.castSucc
      = σ i.succ * σ i.castSucc * σ i.succ)
    (w : List (Fin (k + 1) × Bool)) :
    φ (evalWord σ w) = φ (σ 0) ^ writhe w := by
  induction w with
  | nil => simp [evalWord, writhe]
  | cons p w ih =>
    obtain ⟨i, b⟩ := p
    cases b <;>
      simp [evalWord, writhe, map_mul, map_inv, ih, hom_const_on_generators φ σ hbr i,
        zpow_add, zpow_neg, zpow_one]

/-- The number of pairwise linking numbers of `n` strands, `C(n, 2)`, equals `3` exactly at
`n = 3`: three strands carry a rank-3 lattice of additive pure-braid gradings. -/
theorem choose_two_eq_three_iff (n : ℕ) : n.choose 2 = 3 ↔ n = 3 := by
  constructor
  · intro h
    rcases Nat.lt_or_ge n 4 with hn | hn
    · interval_cases n <;> simp_all [Nat.choose]
    · have : (4 : ℕ).choose 2 ≤ n.choose 2 := Nat.choose_le_choose 2 hn
      simp [Nat.choose] at this; omega
  · rintro rfl; rfl

end QOU.EightfoldWay.BraidAbelianGradings
