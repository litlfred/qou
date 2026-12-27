import Mathlib.GroupTheory.Subgroup.Center
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The weak vertex word and the two-photon word are different up to a central factor

Ref: [leitner2026] `def:beta-decay-skein`, `def:breit-wheeler-pair-production`.

The definition of beta decay inserts `(σ₁σ₂)⁵`. The selection among two-photon words gives `(σ₁σ₂⁻¹)³`.
Here `G` is any group with elements `a`, `b` that maps to `SL₂(ℤ)` (represented division-free by
4-tuples `Mat2 R := R × R × R × R` over `[CommRing R]`, specialized to `ℤ`) by
`a ↦ (1, 1, 0, 1)`, `b ↦ (1, 0, −1, 1)`. The braid group on three strands is one.

* `braid_rel`: these two elements satisfy the braid relation `s₁ * s₂ * s₁ = s₂ * s₁ * s₂`.
* `cube_eq`: `(s₁ * s₂) ^ 3 = -1` in `SL2 ℤ`.
* `not_conj_central`: `(a * b⁻¹)³ ≠ c * (g * (a * b)⁵ * g⁻¹)` for every central `c` and every `g`.

The reason: `(ab)³` goes to `−1`, so the cube of `(ab)⁵` is central in the image, whereas `(ab⁻¹)⁹`
does not commute with `a`. A full twist is central, so adding full twists cannot turn one word into
the other.

The same representation `B₃ → SL₂(ℤ)` is used in `QOU/Observations/BraidNielsenThurston.lean` for
the Nielsen–Thurston type of a three-braid.

Not claimed: anything on a trace or on one entry, which can agree for different braids.
-/

namespace QOU.SchurWeyl.WeakVertexNotBorromean

/-- A division-free `2 × 2` table `(a, b, c, d)` over a commutative ring `R`, avoiding coordinate
`Matrix` and `Field` dependencies. -/
abbrev Mat2 (R : Type*) := R × R × R × R

namespace Mat2

variable {R : Type*} [CommRing R]

/-- Determinant `a * d - b * c` of a 4-tuple `(a, b, c, d)`. -/
def det (m : Mat2 R) : R :=
  m.1 * m.2.2.2 - m.2.1 * m.2.2.1

/-- Composition product of two `2 × 2` 4-tuples. -/
def mul (x y : Mat2 R) : Mat2 R :=
  (x.1 * y.1 + x.2.1 * y.2.2.1,
   x.1 * y.2.1 + x.2.1 * y.2.2.2,
   x.2.2.1 * y.1 + x.2.2.2 * y.2.2.1,
   x.2.2.1 * y.2.1 + x.2.2.2 * y.2.2.2)

/-- Identity `2 × 2` 4-tuple `(1, 0, 0, 1)`. -/
def one : Mat2 R := (1, 0, 0, 1)

/-- Entrywise negation of a `2 × 2` 4-tuple. -/
def neg (m : Mat2 R) : Mat2 R := (-m.1, -m.2.1, -m.2.2.1, -m.2.2.2)

/-- Classical adjugate `(d, -b, -c, a)`, giving the division-free inverse when `det m = 1`. -/
def adj (m : Mat2 R) : Mat2 R := (m.2.2.2, -m.2.1, -m.2.2.1, m.1)

theorem det_one : det (one (R := R)) = 1 := by
  simp [det, one]

theorem det_mul (x y : Mat2 R) : det (mul x y) = det x * det y := by
  rcases x with ⟨a, b, c, d⟩
  rcases y with ⟨e, f, g, h⟩
  simp only [det, mul]
  ring

theorem det_adj (m : Mat2 R) : det (adj m) = det m := by
  rcases m with ⟨a, b, c, d⟩
  simp only [det, adj]
  ring

theorem det_neg (m : Mat2 R) : det (neg m) = det m := by
  rcases m with ⟨a, b, c, d⟩
  simp only [det, neg]
  ring

end Mat2

/-- `SL₂(R)` over any commutative ring `R`, represented by division-free 4-tuples `Mat2 R` of
determinant `1`. -/
@[ext]
structure SL2 (R : Type*) [CommRing R] where
  val : Mat2 R
  det_eq_one : Mat2.det val = 1

instance {R : Type*} [CommRing R] [DecidableEq R] : DecidableEq (SL2 R) :=
  fun x y => decidable_of_iff (x.val = y.val) (SL2.ext_iff.symm)

namespace SL2

variable {R : Type*} [CommRing R]

instance : One (SL2 R) where
  one := ⟨Mat2.one, Mat2.det_one⟩

instance : Mul (SL2 R) where
  mul x y := ⟨Mat2.mul x.val y.val, by rw [Mat2.det_mul, x.det_eq_one, y.det_eq_one, mul_one]⟩

instance : Inv (SL2 R) where
  inv x := ⟨Mat2.adj x.val, by rw [Mat2.det_adj, x.det_eq_one]⟩

instance : Neg (SL2 R) where
  neg x := ⟨Mat2.neg x.val, by rw [Mat2.det_neg, x.det_eq_one]⟩

@[simp] theorem val_one : (1 : SL2 R).val = Mat2.one := rfl
@[simp] theorem val_mul (x y : SL2 R) : (x * y).val = Mat2.mul x.val y.val := rfl
@[simp] theorem val_inv (x : SL2 R) : x⁻¹.val = Mat2.adj x.val := rfl
@[simp] theorem val_neg (x : SL2 R) : (-x).val = Mat2.neg x.val := rfl

instance : Group (SL2 R) where
  mul_assoc x y z := by
    apply SL2.ext
    rcases x with ⟨⟨a, b, c, d⟩, _⟩
    rcases y with ⟨⟨e, f, g, h⟩, _⟩
    rcases z with ⟨⟨i, j, k, l⟩, _⟩
    simp only [val_mul, Mat2.mul, Prod.mk.injEq]
    refine ⟨by ring, by ring, by ring, by ring⟩
  one_mul x := by
    apply SL2.ext
    rcases x with ⟨⟨a, b, c, d⟩, _⟩
    simp only [val_mul, val_one, Mat2.mul, Mat2.one, Prod.mk.injEq]
    refine ⟨by ring, by ring, by ring, by ring⟩
  mul_one x := by
    apply SL2.ext
    rcases x with ⟨⟨a, b, c, d⟩, _⟩
    simp only [val_mul, val_one, Mat2.mul, Mat2.one, Prod.mk.injEq]
    refine ⟨by ring, by ring, by ring, by ring⟩
  inv_mul_cancel x := by
    apply SL2.ext
    rcases x with ⟨⟨a, b, c, d⟩, hdet⟩
    simp only [Mat2.det] at hdet
    simp only [val_mul, val_inv, val_one, Mat2.mul, Mat2.adj, Mat2.one, Prod.mk.injEq]
    refine ⟨by linear_combination hdet, by ring, by ring, by linear_combination hdet⟩

theorem neg_one_mul_neg_one : (-1 : SL2 R) * (-1 : SL2 R) = 1 := by
  apply SL2.ext
  simp only [val_mul, val_neg, val_one, Mat2.mul, Mat2.neg, Mat2.one, Prod.mk.injEq]
  refine ⟨by ring, by ring, by ring, by ring⟩

theorem mul_neg_one_eq_neg (x : SL2 R) : x * (-1 : SL2 R) = -x := by
  apply SL2.ext
  rcases x with ⟨⟨a, b, c, d⟩, _⟩
  simp only [val_mul, val_neg, val_one, Mat2.mul, Mat2.neg, Mat2.one, Prod.mk.injEq]
  refine ⟨by ring, by ring, by ring, by ring⟩

theorem neg_one_mul_eq_neg (x : SL2 R) : (-1 : SL2 R) * x = -x := by
  apply SL2.ext
  rcases x with ⟨⟨a, b, c, d⟩, _⟩
  simp only [val_mul, val_neg, val_one, Mat2.mul, Mat2.neg, Mat2.one, Prod.mk.injEq]
  refine ⟨by ring, by ring, by ring, by ring⟩

theorem neg_one_comm (x : SL2 R) : (-1 : SL2 R) * x = x * (-1 : SL2 R) := by
  rw [neg_one_mul_eq_neg, mul_neg_one_eq_neg]

theorem neg_one_pow_five : (-1 : SL2 R) ^ 5 = -1 := by
  have h2 : (-1 : SL2 R) ^ 2 = 1 := by rw [sq, neg_one_mul_neg_one]
  calc
    (-1 : SL2 R) ^ 5 = ((-1 : SL2 R) ^ 2) ^ 2 * (-1 : SL2 R) := by
      simp only [pow_succ, pow_zero, one_mul, mul_assoc]
    _ = -1 := by rw [h2, one_pow, one_mul]

end SL2

/-- The image of the first crossing `σ₁ ↦ (1, 1, 0, 1)`. -/
def s₁ : SL2 ℤ := ⟨(1, 1, 0, 1), by decide⟩

/-- The image of the second crossing `σ₂ ↦ (1, 0, -1, 1)`. -/
def s₂ : SL2 ℤ := ⟨(1, 0, -1, 1), by decide⟩

theorem braid_rel : s₁ * s₂ * s₁ = s₂ * s₁ * s₂ := by
  decide

theorem cube_eq : (s₁ * s₂) ^ 3 = -1 := by
  decide

/-- **The two words are not conjugate, even up to a central factor.** -/
theorem not_conj_central {G : Type*} [Group G] (f : G →* SL2 ℤ) {a b : G}
    (ha : f a = s₁) (hb : f b = s₂) {c : G} (hc : c ∈ Subgroup.center G) (g : G) :
    (a * b⁻¹) ^ 3 ≠ c * (g * (a * b) ^ 5 * g⁻¹) := by
  intro h
  have hca : f c * s₁ = s₁ * f c := by
    rw [← ha, ← map_mul, ← map_mul, Subgroup.mem_center_iff.mp hc a]
  have hcg : Commute c (g * (a * b) ^ 5 * g⁻¹) := (Subgroup.mem_center_iff.mp hc _).symm
  have h15 : (s₁ * s₂) ^ 15 = -1 := by
    rw [show (15 : ℕ) = 3 * 5 from rfl, pow_mul, cube_eq, SL2.neg_one_pow_five]
  have h9 : (s₁ * s₂⁻¹) ^ 9 = f c ^ 3 * (-1 : SL2 ℤ) := by
    have h1 := congrArg (fun x => f (x ^ 3)) h
    simp only [hcg.mul_pow, conj_pow, ← pow_mul] at h1
    have h1' : (s₁ * s₂⁻¹) ^ 9 = f c ^ 3 * (f g * (s₁ * s₂) ^ 15 * (f g)⁻¹) := by
      simpa [map_mul, map_pow, map_inv, ha, hb] using h1
    rw [h15, ← SL2.neg_one_comm (f g), mul_assoc, mul_inv_cancel, mul_one] at h1'
    exact h1'
  have hcomm : (s₁ * s₂⁻¹) ^ 9 * s₁ = s₁ * (s₁ * s₂⁻¹) ^ 9 := by
    rw [h9]
    have h3 : Commute (f c ^ 3) s₁ := Commute.pow_left hca 3
    calc
      f c ^ 3 * (-1 : SL2 ℤ) * s₁ = f c ^ 3 * (s₁ * (-1 : SL2 ℤ)) := by
        rw [mul_assoc, SL2.neg_one_comm]
      _ = (f c ^ 3 * s₁) * (-1 : SL2 ℤ) := by rw [mul_assoc]
      _ = (s₁ * f c ^ 3) * (-1 : SL2 ℤ) := by rw [h3.eq]
      _ = s₁ * (f c ^ 3 * (-1 : SL2 ℤ)) := by rw [mul_assoc]
  exact absurd hcomm (by decide)

end QOU.SchurWeyl.WeakVertexNotBorromean
