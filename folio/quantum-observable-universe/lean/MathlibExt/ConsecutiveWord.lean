import Mathlib.Algebra.Group.Commute.Hom
import Mathlib.Algebra.Group.Submonoid.Basic
import Mathlib.Algebra.Group.Nat.Defs
import Mathlib.Algebra.Group.Opposite
import Mathlib.Algebra.Group.Units.Basic

/-!
# Products of consecutive terms of a sequence in a monoid

For a sequence `s₀, s₁, …` in a monoid,

* `asc s a k = s_a s_{a+1} ⋯ s_{a+k-1}`,
* `desc s a k = s_{a+k-1} ⋯ s_{a+1} s_a`.

No relation between the `sᵢ` is assumed except where a statement names it, so the results hold for
generators of a braid group, of a Hecke algebra, for their inverses, and for transfer matrices.

The one step that uses the braid relation is `gen_mul_asc`: a letter moves through an ascending
word and its index drops by one, `s_{j+1} (s_a ⋯ s_{a+k-1}) = (s_a ⋯ s_{a+k-1}) s_j`. Split the
word at `s_j s_{j+1}`. The letter `s_{j+1}` commutes with everything before the pair, the braid
relation turns `s_{j+1} s_j s_{j+1}` into `s_j s_{j+1} s_j`, and the last `s_j` commutes with
everything after the pair. `desc_mul_gen` is the same statement in the opposite monoid.

Refs: [kassel2008] (braid groups).
-/

set_option autoImplicit false

namespace ConsecutiveWord

variable {M N : Type*} [Monoid M] [Monoid N]

/-- The ascending word `s_a s_{a+1} ⋯ s_{a+k-1}`. -/
def asc (s : ℕ → M) (a : ℕ) : ℕ → M
  | 0 => 1
  | k + 1 => asc s a k * s (a + k)

/-- The descending word `s_{a+k-1} ⋯ s_{a+1} s_a`. -/
def desc (s : ℕ → M) (a : ℕ) : ℕ → M
  | 0 => 1
  | k + 1 => s (a + k) * desc s a k

variable (s : ℕ → M) (a : ℕ)

@[simp] theorem asc_zero : asc s a 0 = 1 := rfl
@[simp] theorem desc_zero : desc s a 0 = 1 := rfl
theorem asc_succ (k : ℕ) : asc s a (k + 1) = asc s a k * s (a + k) := rfl
theorem desc_succ (k : ℕ) : desc s a (k + 1) = s (a + k) * desc s a k := rfl
theorem asc_zero_succ (k : ℕ) : asc s 0 (k + 1) = asc s 0 k * s k := by rw [asc, zero_add]
theorem desc_zero_succ (k : ℕ) : desc s 0 (k + 1) = s k * desc s 0 k := by rw [desc, zero_add]
@[simp] theorem asc_one : asc s a 1 = s a := one_mul _
@[simp] theorem desc_one : desc s a 1 = s a := mul_one _

/-- The descending word is the ascending word of the opposite monoid. -/
theorem op_desc : ∀ k, MulOpposite.op (desc s a k) = asc (fun i => MulOpposite.op (s i)) a k
  | 0 => rfl
  | k + 1 => by rw [desc, MulOpposite.op_mul, op_desc k, asc]

theorem asc_add (k : ℕ) : ∀ l, asc s a (k + l) = asc s a k * asc s (a + k) l
  | 0 => (mul_one _).symm
  | l + 1 => by rw [← add_assoc, asc, asc_add k l, asc, mul_assoc, add_assoc]

theorem desc_add (k : ℕ) : ∀ l, desc s a (k + l) = desc s (a + k) l * desc s a k
  | 0 => (one_mul _).symm
  | l + 1 => by rw [← add_assoc, desc, desc_add k l, desc, mul_assoc, add_assoc]

/-- Split off the first letter. -/
theorem asc_succ' (k : ℕ) : asc s a (k + 1) = s a * asc s (a + 1) k := by
  rw [add_comm k, asc_add, asc_one]

/-- Split off the last letter. -/
theorem desc_succ' (k : ℕ) : desc s a (k + 1) = desc s (a + 1) k * s a := by
  rw [add_comm k, desc_add, desc_one]

/-- A word of the shifted sequence is a word with a later start. -/
theorem asc_shift (c : ℕ) : ∀ k, asc (fun i => s (c + i)) a k = asc s (c + a) k
  | 0 => rfl
  | k + 1 => by rw [asc, asc, asc_shift c k, add_assoc]

theorem desc_shift (c : ℕ) : ∀ k, desc (fun i => s (c + i)) a k = desc s (c + a) k
  | 0 => rfl
  | k + 1 => by rw [desc, desc, desc_shift c k, add_assoc]

theorem map_asc {F : Type*} [FunLike F M N] [MonoidHomClass F M N] (f : F) :
    ∀ k, f (asc s a k) = asc (fun i => f (s i)) a k
  | 0 => map_one f
  | k + 1 => by rw [asc, map_mul, map_asc f k, asc]

theorem map_desc {F : Type*} [FunLike F M N] [MonoidHomClass F M N] (f : F) :
    ∀ k, f (desc s a k) = desc (fun i => f (s i)) a k
  | 0 => map_one f
  | k + 1 => by rw [desc, map_mul, map_desc f k, desc]

variable {s a}

theorem asc_congr {t : ℕ → M} : ∀ {k : ℕ}, (∀ i, a ≤ i → i < a + k → s i = t i) →
    asc s a k = asc t a k
  | 0, _ => rfl
  | k + 1, h => by
      rw [asc, asc, asc_congr fun i h₁ h₂ => h i h₁ (by omega), h (a + k) (by omega) (by omega)]

theorem desc_congr {t : ℕ → M} : ∀ {k : ℕ}, (∀ i, a ≤ i → i < a + k → s i = t i) →
    desc s a k = desc t a k
  | 0, _ => rfl
  | k + 1, h => by
      rw [desc, desc, desc_congr fun i h₁ h₂ => h i h₁ (by omega), h (a + k) (by omega) (by omega)]

/-- A word lies in every submonoid that contains its letters. -/
theorem asc_mem {S : Type*} [SetLike S M] [SubmonoidClass S M] {H : S} :
    ∀ {k : ℕ}, (∀ i, a ≤ i → i < a + k → s i ∈ H) → asc s a k ∈ H
  | 0, _ => one_mem H
  | k + 1, h => mul_mem (asc_mem fun i h₁ h₂ => h i h₁ (by omega)) (h _ (by omega) (by omega))

theorem desc_mem {S : Type*} [SetLike S M] [SubmonoidClass S M] {H : S} :
    ∀ {k : ℕ}, (∀ i, a ≤ i → i < a + k → s i ∈ H) → desc s a k ∈ H
  | 0, _ => one_mem H
  | k + 1, h => mul_mem (h _ (by omega) (by omega)) (desc_mem fun i h₁ h₂ => h i h₁ (by omega))

/-- A run `s_t s_{t-1} ⋯ s_{t-l+1}` that is read from its top letter down is the descending word
with the same letters. -/
theorem eq_desc_of_top {t : ℕ} {f : ℕ → M} (h₀ : f 0 = 1) (h : ∀ l, f (l + 1) = f l * s (t - l)) :
    ∀ l, l ≤ t + 1 → f l = desc s (t + 1 - l) l
  | 0, _ => h₀
  | l + 1, hl => by
      rw [h, eq_desc_of_top h₀ h l (by omega), desc_succ', show t + 1 - (l + 1) = t - l by omega,
        show t + 1 - l = t - l + 1 by omega]

/-- An element that commutes with every letter commutes with the word. -/
theorem commute_asc {x : M} : ∀ {k : ℕ}, (∀ i, a ≤ i → i < a + k → Commute x (s i)) →
    Commute x (asc s a k)
  | 0, _ => Commute.one_right x
  | _ + 1, h => (commute_asc fun i h₁ h₂ => h i h₁ (by omega)).mul_right (h _ (by omega) (by omega))

theorem commute_desc {x : M} : ∀ {k : ℕ}, (∀ i, a ≤ i → i < a + k → Commute x (s i)) →
    Commute x (desc s a k)
  | 0, _ => Commute.one_right x
  | _ + 1, h => (h _ (by omega) (by omega)).mul_right (commute_desc fun i h₁ h₂ => h i h₁ (by omega))

/-- The ascending word of left inverses is a left inverse of the descending word. -/
theorem asc_mul_desc {t : ℕ → M} : ∀ {k : ℕ}, (∀ i, a ≤ i → i < a + k → t i * s i = 1) →
    asc t a k * desc s a k = 1
  | 0, _ => one_mul 1
  | k + 1, h => by
      rw [asc, desc, mul_assoc, ← mul_assoc (t _), h _ (by omega) (by omega), one_mul,
        asc_mul_desc fun i h₁ h₂ => h i h₁ (by omega)]

/-- The descending word of left inverses is a left inverse of the ascending word. -/
theorem desc_mul_asc {t : ℕ → M} : ∀ {k : ℕ}, (∀ i, a ≤ i → i < a + k → t i * s i = 1) →
    desc t a k * asc s a k = 1 := by
  intro k
  induction k generalizing a with
  | zero => exact fun _ => one_mul 1
  | succ k ih =>
      intro h
      rw [desc_succ', asc_succ', mul_assoc, ← mul_assoc (t a), h a le_rfl (by omega), one_mul,
        ih fun i h₁ h₂ => h i (by omega) (by omega)]

/-- **A letter moves through an ascending word and its index drops by one**:
`s_{j+1} (s_a ⋯ s_{a+k-1}) = (s_a ⋯ s_{a+k-1}) s_j`. Only the relations between `s_j`, `s_{j+1}`
and the other letters of the word are used. -/
theorem gen_mul_asc {j k : ℕ} (haj : a ≤ j) (hjk : j + 2 ≤ a + k)
    (hbraid : s j * s (j + 1) * s j = s (j + 1) * s j * s (j + 1))
    (hlow : ∀ i, a ≤ i → i < j → Commute (s (j + 1)) (s i))
    (hhigh : ∀ i, j + 2 ≤ i → i < a + k → Commute (s j) (s i)) :
    s (j + 1) * asc s a k = asc s a k * s j := by
  obtain ⟨b, rfl⟩ := Nat.exists_eq_add_of_le haj
  obtain ⟨c, rfl⟩ : ∃ c, k = b + 2 + c := ⟨k - (b + 2), by omega⟩
  have h₁ : Commute (s (a + b + 1)) (asc s a b) := commute_asc hlow
  have h₂ : Commute (s (a + b)) (asc s (a + (b + 2)) c) :=
    commute_asc fun i hi hi' => hhigh i (by omega) (by omega)
  rw [asc_add, asc, asc, ← add_assoc a b 1]
  calc s (a + b + 1) * (asc s a b * s (a + b) * s (a + b + 1) * asc s (a + (b + 2)) c)
      = s (a + b + 1) * asc s a b * (s (a + b) * s (a + b + 1)) * asc s (a + (b + 2)) c := by
        simp only [mul_assoc]
    _ = asc s a b * (s (a + b + 1) * s (a + b) * s (a + b + 1)) * asc s (a + (b + 2)) c := by
        rw [h₁.eq]; simp only [mul_assoc]
    _ = asc s a b * s (a + b) * s (a + b + 1) * (s (a + b) * asc s (a + (b + 2)) c) := by
        rw [← hbraid]; simp only [mul_assoc]
    _ = asc s a b * s (a + b) * s (a + b + 1) * asc s (a + (b + 2)) c * s (a + b) := by
        rw [h₂.eq]; simp only [mul_assoc]

/-- **A letter moves through a descending word and its index rises by one**:
`(s_{a+k-1} ⋯ s_a) s_{j+1} = s_j (s_{a+k-1} ⋯ s_a)`. -/
theorem desc_mul_gen {j k : ℕ} (haj : a ≤ j) (hjk : j + 2 ≤ a + k)
    (hbraid : s j * s (j + 1) * s j = s (j + 1) * s j * s (j + 1))
    (hlow : ∀ i, a ≤ i → i < j → Commute (s (j + 1)) (s i))
    (hhigh : ∀ i, j + 2 ≤ i → i < a + k → Commute (s j) (s i)) :
    desc s a k * s (j + 1) = s j * desc s a k := by
  apply MulOpposite.op_injective
  rw [MulOpposite.op_mul, MulOpposite.op_mul, op_desc]
  refine gen_mul_asc (s := fun i => MulOpposite.op (s i)) haj hjk ?_ (fun i h₁ h₂ => ?_)
    (fun i h₁ h₂ => ?_)
  · simpa only [← MulOpposite.op_mul, mul_assoc] using congrArg MulOpposite.op hbraid
  · exact (hlow i h₁ h₂).op
  · exact (hhigh i h₁ h₂).op

/-- A word through which each letter `x i` moves to `y i` carries the word in the `x i` to the
word in the `y i`. -/
theorem mul_asc_of_semiconj {w : M} {x y : ℕ → M} :
    ∀ {k : ℕ}, (∀ i, a ≤ i → i < a + k → SemiconjBy w (x i) (y i)) →
      SemiconjBy w (asc x a k) (asc y a k)
  | 0, _ => SemiconjBy.one_right w
  | _ + 1, h =>
      (mul_asc_of_semiconj fun i h₁ h₂ => h i h₁ (by omega)).mul_right (h _ (by omega) (by omega))

theorem mul_desc_of_semiconj {w : M} {x y : ℕ → M} :
    ∀ {k : ℕ}, (∀ i, a ≤ i → i < a + k → SemiconjBy w (x i) (y i)) →
      SemiconjBy w (desc x a k) (desc y a k)
  | 0, _ => SemiconjBy.one_right w
  | _ + 1, h =>
      (h _ (by omega) (by omega)).mul_right (mul_desc_of_semiconj fun i h₁ h₂ => h i h₁ (by omega))

end ConsecutiveWord
