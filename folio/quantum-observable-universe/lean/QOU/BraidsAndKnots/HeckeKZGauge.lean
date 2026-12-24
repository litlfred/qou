import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Tactic

/-!
# G2: the KZ gauge statement (local and algebraic parts)

The KZ connection on three points in the standard representation of `S₃` is
`A = (1/κ) Σ_{i<j} P_ij dlog(z_i − z_j)` with `P_ij` the three transposition operators. Proved here,
over `ℤ` and a generic commutative ring:

* `Σ P_ij = 0` on the standard representation (so the central/dilation part of the connection
  vanishes and the rotation holonomy is κ-independent);
* a constant operator `J` with `J P_ij = −P_ij J` for all three `P_ij` (the intertwiner of the
  standard representation with its sign twist), `J² = −3`;
* the local half-monodromy `σ = P·exp(iπP/κ) = α + βP` (for `P² = 1`) satisfies
  `J σ J⁻¹ = h − σ = −σ⁻¹` with `h = 2α`, i.e. conjugation by `J` is the quantum involution `θ`.
-/
namespace QOU.BraidsAndKnots.HeckeKZGauge

abbrev M2 (R : Type*) [CommRing R] := Module.End R (Fin 2 → R)

variable {R : Type*} [CommRing R]

/-- Construct a rank-2 endomorphism from its four action coefficients `(a, b; c, d)`. -/
def mkEnd2 (a b c d : R) : M2 R where
  toFun v
    | 0 => a * v 0 + b * v 1
    | 1 => c * v 0 + d * v 1
  map_add' u v := by ext i; fin_cases i <;> simp <;> ring
  map_smul' r v := by ext i; fin_cases i <;> simp <;> ring

def t12 : M2 R := mkEnd2 (-1) 1 0 1
def t23 : M2 R := mkEnd2 1 0 1 (-1)
def t13 : M2 R := t12 * t23 * t12
def Jstd : M2 R := mkEnd2 1 (-2) 2 (-1)

theorem t13_eq : (t13 : M2 R) = mkEnd2 0 (-1) (-1) 0 := by
  apply LinearMap.ext; intro v; ext i
  fin_cases i <;> simp [t13, t12, t23, mkEnd2, Module.End.mul_apply]

theorem sum_zero : (t12 + t23 + t13 : M2 R) = 0 := by
  rw [t13_eq]
  apply LinearMap.ext; intro v; ext i
  fin_cases i <;> simp [t12, t23, mkEnd2]

theorem J_anticomm_12 : (Jstd : M2 R) * t12 = -(t12 * Jstd) := by
  apply LinearMap.ext; intro v; ext i
  fin_cases i <;> simp [Jstd, t12, mkEnd2, Module.End.mul_apply] <;> ring

theorem J_anticomm_23 : (Jstd : M2 R) * t23 = -(t23 * Jstd) := by
  apply LinearMap.ext; intro v; ext i
  fin_cases i <;> simp [Jstd, t23, mkEnd2, Module.End.mul_apply] <;> ring

theorem J_anticomm_13 : (Jstd : M2 R) * t13 = -(t13 * Jstd) := by
  rw [t13_eq]
  apply LinearMap.ext; intro v; ext i
  fin_cases i <;> simp [Jstd, mkEnd2, Module.End.mul_apply] <;> ring

theorem J_sq : (Jstd : M2 R) * Jstd = (-3 : R) • (1 : M2 R) := by
  apply LinearMap.ext; intro v; ext i
  fin_cases i <;> simp [Jstd, mkEnd2, Module.End.mul_apply] <;> ring

/-- Any combination `Σ w_ij P_ij` (a KZ connection coefficient) is sent to its negative by `J`. -/
theorem J_flips_connection (a b c : R) :
    (Jstd : M2 R) * (a • t12 + b • t23 + c • t13)
      = -((a • t12 + b • t23 + c • t13) * Jstd) := by
  have h1 := J_anticomm_12 (R := R)
  have h2 := J_anticomm_23 (R := R)
  have h3 := J_anticomm_13 (R := R)
  rw [mul_add, mul_add, mul_smul_comm, mul_smul_comm, mul_smul_comm,
    h1, h2, h3, add_mul, add_mul, smul_mul_assoc, smul_mul_assoc, smul_mul_assoc]
  simp only [smul_neg, neg_add]

/-- **Local KZ half-monodromy.** If `J P = −P J`, then for `σ = α + βP`,
`J σ = (h − σ) J` for `h = 2α`: conjugation by `J` is the quantum involution. -/
theorem local_theta_is_gauge {A : Type*} [Ring A] [Algebra R A] (P J : A) (α β : R)
    (hJ : J * P = -(P * J)) :
    J * (α • (1 : A) + β • P) = ((2 * α) • (1 : A) - (α • (1 : A) + β • P)) * J := by
  simp only [mul_add, sub_mul, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, hJ]
  module

end QOU.BraidsAndKnots.HeckeKZGauge
