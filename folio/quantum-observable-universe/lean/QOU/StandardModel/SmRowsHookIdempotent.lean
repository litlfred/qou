import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# SM-36 rows 28-29: the `(2,1)`-hook representation of the Hecke algebra `H_3(q)`

Generic `[CommRing R]` with `q * qInv = 1` (no division, no ordering, no `ℝ`).
The two Hecke generators act on the 2-dimensional `(2,1)` representation as
explicit `2 × 2` arrays (a ring-free four-entry record `M2`, not `Matrix`) in a denominator-free (unnormalised, triangular)
basis.  Proved: Hecke quadratic relation `(σ - q)(σ + qInv) = 0`, braid relation,
vanishing of the cleared symmetrizer and antisymmetrizer, the cleared hook
central idempotent, and the primitive idempotent of `σ₁`.

NOT covered: the rows' field content (second Higgs doublet kinetic/mass terms,
portal couplings) and the identification of the rep with the Wedderburn block
inside an abstract `H_3(q)` (only the matrix representation is built; no
abstract algebra, no faithfulness statement).
-/

namespace QOU.StandardModel.SmRowsHookIdempotent

variable {R : Type*} [CommRing R]

/-- A `2 × 2` array over `R`, entries `a b / c d` (ring-free record; avoids `Matrix`). -/
@[ext]
structure M2 (R : Type*) where
  a : R
  b : R
  c : R
  d : R

namespace M2

def mul (x y : M2 R) : M2 R :=
  ⟨x.a * y.a + x.b * y.c, x.a * y.b + x.b * y.d, x.c * y.a + x.d * y.c, x.c * y.b + x.d * y.d⟩

def add (x y : M2 R) : M2 R := ⟨x.a + y.a, x.b + y.b, x.c + y.c, x.d + y.d⟩

def sub (x y : M2 R) : M2 R := ⟨x.a - y.a, x.b - y.b, x.c - y.c, x.d - y.d⟩

def smul (s : R) (x : M2 R) : M2 R := ⟨s * x.a, s * x.b, s * x.c, s * x.d⟩

def one : M2 R := ⟨1, 0, 0, 1⟩

def zero : M2 R := ⟨0, 0, 0, 0⟩

end M2

open M2

/-- Generator `σ₁` on the `(2,1)` representation (cleared triangular basis). -/
def sigma1 (q qInv : R) : M2 R := ⟨q, 1, 0, -qInv⟩

/-- Generator `σ₂` on the `(2,1)` representation (cleared triangular basis). -/
def sigma2 (q qInv : R) : M2 R := ⟨-qInv, 0, 1, q⟩

/-- Hecke quadratic relation for `σ₁`. -/
theorem sigma1_hecke (q qInv : R) :
    M2.mul (M2.sub (sigma1 q qInv) (M2.smul q M2.one))
      (M2.add (sigma1 q qInv) (M2.smul qInv M2.one)) = M2.zero := by
  ext <;> simp only [M2.mul, M2.sub, M2.add, M2.smul, M2.one, M2.zero, sigma1] <;> ring

/-- Hecke quadratic relation for `σ₂`. -/
theorem sigma2_hecke (q qInv : R) :
    M2.mul (M2.sub (sigma2 q qInv) (M2.smul q M2.one))
      (M2.add (sigma2 q qInv) (M2.smul qInv M2.one)) = M2.zero := by
  ext <;> simp only [M2.mul, M2.sub, M2.add, M2.smul, M2.one, M2.zero, sigma2] <;> ring

/-- Braid relation `σ₁σ₂σ₁ = σ₂σ₁σ₂`. -/
theorem braid (q qInv : R) (h : q * qInv = 1) :
    M2.mul (M2.mul (sigma1 q qInv) (sigma2 q qInv)) (sigma1 q qInv) =
      M2.mul (M2.mul (sigma2 q qInv) (sigma1 q qInv)) (sigma2 q qInv) := by
  ext <;> simp only [M2.mul, sigma1, sigma2]
  · linear_combination (-(qInv + q)) * h
  · linear_combination (-1 : R) * h
  · linear_combination (1 : R) * h
  · linear_combination (qInv + q) * h

/-- `q`-symmetrizer `Σ_w q^{ℓ(w)} σ_w` of `S₃` (so `σᵢ x = q x`): projects on the trivial rep. -/
def symmetrizer (q qInv : R) : M2 R :=
  M2.add (M2.add (M2.add M2.one (M2.smul q (M2.add (sigma1 q qInv) (sigma2 q qInv))))
    (M2.smul (q ^ 2) (M2.add (M2.mul (sigma1 q qInv) (sigma2 q qInv))
      (M2.mul (sigma2 q qInv) (sigma1 q qInv)))))
    (M2.smul (q ^ 3) (M2.mul (M2.mul (sigma1 q qInv) (sigma2 q qInv)) (sigma1 q qInv)))

/-- `q`-antisymmetrizer `Σ_w (-qInv)^{ℓ(w)} σ_w` (so `σᵢ x = -qInv x`): projects on the sign rep. -/
def antisymmetrizer (q qInv : R) : M2 R :=
  M2.sub (M2.add (M2.sub M2.one (M2.smul qInv (M2.add (sigma1 q qInv) (sigma2 q qInv))))
    (M2.smul (qInv ^ 2) (M2.add (M2.mul (sigma1 q qInv) (sigma2 q qInv))
      (M2.mul (sigma2 q qInv) (sigma1 q qInv)))))
    (M2.smul (qInv ^ 3) (M2.mul (M2.mul (sigma1 q qInv) (sigma2 q qInv)) (sigma1 q qInv)))

/-- The cleared symmetrizer annihilates the `(2,1)` representation (no trivial component). -/
theorem symmetrizer_eq_zero (q qInv : R) (h : q * qInv = 1) :
    symmetrizer q qInv = M2.zero := by
  ext <;> simp only [symmetrizer, M2.mul, M2.add, M2.smul, M2.one, M2.zero, sigma1, sigma2]
  · linear_combination (-q ^ 4 - 2 * q ^ 2 - 1) * h
  · linear_combination (-2 * q ^ 3 - q) * h
  · linear_combination (-q ^ 3 - q) * h
  · linear_combination (qInv * q ^ 3 - 2 * q ^ 2 - 1) * h

/-- The cleared antisymmetrizer annihilates the `(2,1)` representation (no sign component). -/
theorem antisymmetrizer_eq_zero (q qInv : R) (h : q * qInv = 1) :
    antisymmetrizer q qInv = M2.zero := by
  ext <;> simp only [antisymmetrizer, M2.mul, M2.add, M2.sub, M2.smul, M2.one, M2.zero,
    sigma1, sigma2]
  · linear_combination (qInv ^ 3 * q - 2 * qInv ^ 2 - 1) * h
  · linear_combination (2 * qInv ^ 3 + qInv) * h
  · linear_combination (qInv ^ 3 + qInv) * h
  · linear_combination (-qInv ^ 4 - 2 * qInv ^ 2 - 1) * h

/-- Cleared hook central idempotent `c·1 - S - A` (with `c` the clearing scalar):
`c⁻¹` times it is `1 - S/c - A/c`, the complement of the trivial and sign blocks. -/
def hookCleared (c q qInv : R) : M2 R :=
  M2.sub (M2.sub (M2.smul c M2.one) (symmetrizer q qInv)) (antisymmetrizer q qInv)

/-- On the `(2,1)` rep the cleared hook element is `c • 1` (trivial and sign blocks vanish). -/
theorem hookCleared_eq_smul_one (c q qInv : R) (h : q * qInv = 1) :
    hookCleared c q qInv = M2.smul c M2.one := by
  unfold hookCleared
  rw [symmetrizer_eq_zero q qInv h, antisymmetrizer_eq_zero q qInv h]
  ext <;> simp [M2.sub, M2.smul, M2.one, M2.zero]

/-- Cleared idempotence: `e * e = c • e` for the cleared hook element. -/
theorem hookCleared_idempotent (c q qInv : R) (h : q * qInv = 1) :
    M2.mul (hookCleared c q qInv) (hookCleared c q qInv) = M2.smul c (hookCleared c q qInv) := by
  rw [hookCleared_eq_smul_one c q qInv h]
  ext <;> simp only [M2.mul, M2.smul, M2.one] <;> ring

/-- Primitive (rank-one) idempotent of `σ₁`, cleared: `σ₁ + qInv`. -/
def primE1 (q qInv : R) : M2 R := M2.add (sigma1 q qInv) (M2.smul qInv M2.one)

/-- Primitive idempotent of `σ₂`, cleared. -/
def primE2 (q qInv : R) : M2 R := M2.add (sigma2 q qInv) (M2.smul qInv M2.one)

theorem primE1_idempotent (q qInv : R) :
    M2.mul (primE1 q qInv) (primE1 q qInv) = M2.smul (q + qInv) (primE1 q qInv) := by
  ext <;> simp only [primE1, M2.mul, M2.add, M2.smul, M2.one, sigma1] <;> ring

theorem primE2_idempotent (q qInv : R) :
    M2.mul (primE2 q qInv) (primE2 q qInv) = M2.smul (q + qInv) (primE2 q qInv) := by
  ext <;> simp only [primE2, M2.mul, M2.add, M2.smul, M2.one, sigma2] <;> ring

/-- Temperley-Lieb relation `E₁E₂E₁ = E₁` (the rep factors through `TL₃`). -/
theorem primE_tl (q qInv : R) (h : q * qInv = 1) :
    M2.mul (M2.mul (primE1 q qInv) (primE2 q qInv)) (primE1 q qInv) = primE1 q qInv := by
  ext <;> simp only [primE1, primE2, M2.mul, M2.add, M2.smul, M2.one, sigma1, sigma2] <;> ring

end QOU.StandardModel.SmRowsHookIdempotent
