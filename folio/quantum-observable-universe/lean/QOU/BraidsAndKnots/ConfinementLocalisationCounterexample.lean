import Mathlib.Tactic

/-!
# Confinement localisation: a counterexample in `B₃`, and the sign channel

Block `prop:confinement-nf-structure-forcing` (formerly a conjecture, part 1). The operator-selection
program of that block has a closed form: its active set is every Wedderburn
channel whose trace at `q₀` is below the largest one. So "the pole-order
maximiser `λ⋆` lies in the active set" says that `λ⋆` is not a channel of
largest trace.

* `counterexample`: for `β = σ₂⁻²σ₁⁻¹ ∈ B₃` the three characters are
  `q⁻³` (trivial), `0` (the two-dimensional channel `(2,1)`) and `-q³` (sign),
  over every commutative ring with a unit `q`. The trivial channel alone has a
  pole at `q = 0`, and it has the largest trace at every positive `q₀` in an
  ordered ring (`trivial_is_largest`). So `λ⋆` is not in the active set.
* `sign_below_trivial`: for a positive word of length `ℓ ≥ 1` the sign channel
  has value `(-q⁻¹)^ℓ`, which lies strictly below the trivial value `q^ℓ` when
  `q > 1`. With the standard pole bound (cited, not formalised here) this is
  the positive-braid case of part 1.

Hecke normalisation: `(T - q)(T + q⁻¹) = 0`, so `T⁻¹ = T - (q - q⁻¹)`.
The channel `(2,1)` is the integral Kazhdan–Lusztig form
`T₁ = [[-q⁻¹, 0], [1, q]]`, `T₂ = [[q, 1], [0, -q⁻¹]]`; 2×2 matrices are kept
as four entries.
-/

namespace QOU.BraidKnot.ConfinementLocalisation

variable {R : Type*} [CommRing R]

/-- A 2×2 matrix as its four entries. -/
@[ext] structure M2 (R : Type*) where
  a : R
  b : R
  c : R
  d : R

namespace M2

/-- Product of 2×2 matrices. -/
def mul (x y : M2 R) : M2 R :=
  ⟨x.a * y.a + x.b * y.c, x.a * y.b + x.b * y.d,
   x.c * y.a + x.d * y.c, x.c * y.b + x.d * y.d⟩

/-- The identity. -/
def one : M2 R := ⟨1, 0, 0, 1⟩

/-- Trace. -/
def tr (x : M2 R) : R := x.a + x.d

end M2

open M2

variable (q p : R)

/-- `T₁` on the channel `(2,1)`, with `p` standing for `q⁻¹`. -/
def t1 : M2 R := ⟨-p, 0, 1, q⟩

/-- `T₂` on the channel `(2,1)`. -/
def t2 : M2 R := ⟨q, 1, 0, -p⟩

/-- `T⁻¹ = T - (q - q⁻¹)`, entrywise on the diagonal. -/
def inv' (x : M2 R) : M2 R := ⟨x.a - (q - p), x.b, x.c, x.d - (q - p)⟩

variable {q p}

/-- The braid relation `T₁T₂T₁ = T₂T₁T₂` on `(2,1)`, whenever `q p = 1`. -/
theorem braid (h : q * p = 1) :
    mul (mul (t1 q p) (t2 q p)) (t1 q p) = mul (mul (t2 q p) (t1 q p)) (t2 q p) := by
  ext <;> simp only [mul, t1, t2]
  · linear_combination (p + q) * h
  · linear_combination (1 : R) * h
  · linear_combination (-1 : R) * h
  · linear_combination (-p - q) * h

/-- `inv' T₁` is the inverse of `T₁`. -/
theorem t1_inv (h : q * p = 1) : mul (t1 q p) (inv' q p (t1 q p)) = one := by
  ext <;> simp only [mul, t1, inv', one]
  · linear_combination h
  · ring
  · ring
  · linear_combination h

/-- `inv' T₂` is the inverse of `T₂`. -/
theorem t2_inv (h : q * p = 1) : mul (t2 q p) (inv' q p (t2 q p)) = one := by
  ext <;> simp only [mul, t2, inv', one]
  · linear_combination h
  · ring
  · ring
  · linear_combination h

/-- The character of `σ₂⁻²σ₁⁻¹` on the channel `(2,1)` is `0`. -/
theorem standard_char_zero (h : q * p = 1) :
    tr (mul (inv' q p (t1 q p)) (mul (inv' q p (t2 q p)) (inv' q p (t2 q p)))) = 0 := by
  simp only [tr, mul, t1, t2, inv']
  linear_combination (q - p) * h

/-- The three characters of `σ₂⁻²σ₁⁻¹` for a unit `q`: trivial `q⁻³`, the channel
`(2,1)` zero, sign `-q³` (one-dimensional channels `T ↦ q`, resp. `T ↦ -q⁻¹`, so
`T⁻¹ ↦ q⁻¹`, resp. `-q`). -/
theorem counterexample (u : Rˣ) :
    ((u⁻¹ : Rˣ) : R) * (u⁻¹ : Rˣ) * (u⁻¹ : Rˣ) = ((u⁻¹ : Rˣ) : R) ^ 3 ∧
    tr (mul (inv' (u : R) (u⁻¹ : Rˣ) (t1 (u : R) (u⁻¹ : Rˣ)))
      (mul (inv' (u : R) (u⁻¹ : Rˣ) (t2 (u : R) (u⁻¹ : Rˣ)))
        (inv' (u : R) (u⁻¹ : Rˣ) (t2 (u : R) (u⁻¹ : Rˣ))))) = 0 ∧
    (-(u : R)) * (-(u : R)) * (-(u : R)) = -((u : R) ^ 3) :=
  ⟨by ring, standard_char_zero (by simp), by ring⟩

/-- In an ordered ring the inverse of a positive unit is positive. -/
lemma inv_pos_of_unit {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (u : Sˣ) (hu : 0 < (u : S)) : 0 < ((u⁻¹ : Sˣ) : S) := by
  have h1 : (u : S) * ((u⁻¹ : Sˣ) : S) = 1 := by simp
  rcases lt_or_ge 0 ((u⁻¹ : Sˣ) : S) with h | h
  · exact h
  · have : (u : S) * ((u⁻¹ : Sˣ) : S) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hu.le h
    rw [h1] at this
    exact absurd this (not_le.mpr zero_lt_one)

/-- At a positive unit of an ordered ring, the trivial value `q⁻³` is strictly
larger than the other two values `0` and `-q³`. -/
theorem trivial_is_largest {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (u : Sˣ) (hu : 0 < (u : S)) :
    (0 : S) < ((u⁻¹ : Sˣ) : S) ^ 3 ∧ -((u : S) ^ 3) < ((u⁻¹ : Sˣ) : S) ^ 3 := by
  have h3 : 0 < ((u⁻¹ : Sˣ) : S) ^ 3 := pow_pos (inv_pos_of_unit u hu) 3
  have : 0 < (u : S) ^ 3 := pow_pos hu 3
  exact ⟨h3, by linarith⟩

/-- Positive words: the sign value `(-q⁻¹)^ℓ` is strictly below the trivial value
`q^ℓ` when `q > 1` and `ℓ ≥ 1` (so the sign channel is never of largest trace). -/
theorem sign_below_trivial {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (u : Sˣ) (hu : 1 < (u : S)) (l : ℕ) (hl : 1 ≤ l) :
    (-((u⁻¹ : Sˣ) : S)) ^ l < (u : S) ^ l := by
  have hpos : 0 < (u : S) := lt_trans zero_lt_one hu
  have h1 : (u : S) * ((u⁻¹ : Sˣ) : S) = 1 := by simp
  have hinv0 := inv_pos_of_unit u hpos
  have hinv1 : ((u⁻¹ : Sˣ) : S) < 1 := by
    rcases lt_or_ge ((u⁻¹ : Sˣ) : S) 1 with h | h
    · exact h
    · nlinarith [mul_le_mul_of_nonneg_left h hpos.le]
  have habs : |(-((u⁻¹ : Sˣ) : S)) ^ l| < 1 := by
    rw [abs_pow, abs_neg, abs_of_pos hinv0]
    exact pow_lt_one₀ hinv0.le hinv1 (by omega)
  have hbig : 1 < (u : S) ^ l := one_lt_pow₀ hu (by omega)
  linarith [le_abs_self ((-((u⁻¹ : Sˣ) : S)) ^ l)]

end QOU.BraidKnot.ConfinementLocalisation
