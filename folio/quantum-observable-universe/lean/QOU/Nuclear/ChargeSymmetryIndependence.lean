import QOU.Nuclear.NineStrandConditionalDischarge

/-!
# What forces `χpp = χnn`, and what does not

Bean `qou-af5p`. `StrongChargeSymmetryK3` asks that the `pp` and `nn` conductances of the
three-nucleon triangle agree. Here `A` is any algebra of operators over a commutative ring `R`, and
`P`, `N` are the projections to the `pp` and `nn` states. An operator `X` reads `a` on `pp` when
`X * P = a • P`, and `b` on `nn` when `X * N = b • N`. No measured value appears.

* `pp_eq_nn_of_lowering`: if `X` commutes with an operator `L` that carries `P` to `N` and is not
  killed by any scalar there, then `a = b`. For two strands `L` is the square of isospin lowering. This
  is the missing premise.
* `exists_braided_not_symmetric`: for all `a`, `b` some `X` reads `a` and `b` and commutes with every
  operator that preserves the `pp` and `nn` states. The braiding and the charge are such operators, so
  they do not give the premise.
* `charge_weighted`, `charge_weighted_iff`: if the readout carries the charge weight `K` of the quantum
  trace (`q²` on `pp`, `q⁻²` on `nn`), equal readings `l` become `q²l` and `q⁻²l`, and these agree only
  if `(q⁴ − 1)·l = 0`. So the plain trace gives the premise and the quantum trace breaks it.
* `det_eq_iff`: the determinants of the two triangles agree exactly when `2χnp·(χpp − χnn) = 0`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ChargeSymmetryIndependence

open QOU.Nuclear.NineStrandConditionalDischarge

section Operators

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **Commuting with lowering forces charge symmetry.** -/
theorem pp_eq_nn_of_lowering {X L P N : A} {a b : R} (hL : L * P = N * L)
    (hfree : ∀ r : R, r • (L * P) = 0 → r = 0) (hXL : X * L = L * X)
    (hP : X * P = a • P) (hN : X * N = b • N) : a = b := by
  have h1 : X * (L * P) = a • (L * P) := by
    rw [← mul_assoc, hXL, mul_assoc, hP, mul_smul_comm]
  have h2 : X * (L * P) = b • (L * P) := by
    rw [hL, ← mul_assoc, hN, smul_mul_assoc]
  refine sub_eq_zero.mp (hfree _ ?_)
  rw [sub_smul, ← h1, ← h2, sub_self]

/-- The premise of the triangle from a pair operator that commutes with lowering. -/
theorem strongChargeSymmetryK3_of_lowering {X L P N : A} {χpp χnn : R} (hL : L * P = N * L)
    (hfree : ∀ r : R, r • (L * P) = 0 → r = 0) (hXL : X * L = L * X)
    (hP : X * P = χpp • P) (hN : X * N = χnn • N) : StrongChargeSymmetryK3 χnn χpp :=
  ⟨pp_eq_nn_of_lowering hL hfree hXL hP hN⟩

/-- **Independence.** With `P`, `N` orthogonal idempotents, the readings `a` on `pp` and `b` on `nn` are
arbitrary, even for operators commuting with everything that preserves the two states. -/
theorem exists_braided_not_symmetric {P N : A} (hPP : P * P = P) (hNN : N * N = N)
    (hPN : P * N = 0) (hNP : N * P = 0) (a b : R) :
    ∃ X : A, X * P = a • P ∧ X * N = b • N ∧
      ∀ T : A, T * P = P * T → T * N = N * T → X * T = T * X := by
  refine ⟨a • P + b • N, ?_, ?_, fun T h1 h2 => ?_⟩
  · rw [add_mul, smul_mul_assoc, smul_mul_assoc, hPP, hNP, smul_zero, add_zero]
  · rw [add_mul, smul_mul_assoc, smul_mul_assoc, hPN, hNN, smul_zero, zero_add]
  · rw [add_mul, mul_add, smul_mul_assoc, smul_mul_assoc, mul_smul_comm, mul_smul_comm, h1, h2]

/-- With the charge weight `K`, equal readings `l` become `q²l` on `pp` and `q⁻²l` on `nn`. -/
theorem charge_weighted {K X P N : A} {q qi l : R} (hKP : K * P = q ^ 2 • P)
    (hKN : K * N = qi ^ 2 • N) (hP : X * P = l • P) (hN : X * N = l • N) :
    K * X * P = (q ^ 2 * l) • P ∧ K * X * N = (qi ^ 2 * l) • N := by
  constructor
  · rw [mul_assoc, hP, mul_smul_comm, hKP, smul_smul, mul_comm]
  · rw [mul_assoc, hN, mul_smul_comm, hKN, smul_smul, mul_comm]

end Operators

variable {R : Type*} [CommRing R]

/-- **The charge weight breaks the symmetry**: the two weighted readings agree exactly when
`(q⁴ − 1)·l = 0`. -/
theorem charge_weighted_iff {q qi l : R} (hq : q * qi = 1) :
    q ^ 2 * l = qi ^ 2 * l ↔ (q ^ 4 - 1) * l = 0 := by
  have h2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  constructor
  · intro h
    linear_combination q ^ 2 * h + l * h2
  · intro h
    linear_combination qi ^ 2 * h - (q ^ 2 * l) * h2

/-- For the braiding itself (`l = q`, a unit) the weighted readings agree only if `q⁴ = 1`. -/
theorem braiding_charge_weighted_iff {q qi : R} (hq : q * qi = 1) :
    q ^ 2 * q = qi ^ 2 * q ↔ q ^ 4 = 1 := by
  rw [charge_weighted_iff hq]
  constructor
  · intro h
    linear_combination qi * h - (q ^ 4 - 1) * hq
  · intro h
    rw [h]; ring

/-- **On the triangle, the determinants see exactly the difference `χpp − χnn`.** -/
theorem det_eq_iff (χnn χpp χnp : R) :
    (helium3K3Laplacian χpp χnp).det = (tritiumK3Laplacian χnn χnp).det ↔
      2 * χnp * (χpp - χnn) = 0 := by
  have h : ∀ χ : R, (tritiumK3Laplacian χ χnp).det = χnp * (2 * χ + χnp) := fun χ =>
    (mirror_doublet_k3_strong_tellegen_eq χ χ χnp rfl (fun _ _ => (0 : R))).2.1
  have h' : (helium3K3Laplacian χpp χnp).det = χnp * (2 * χpp + χnp) := h χpp
  rw [h', h χnn, ← sub_eq_zero]
  constructor <;> intro hh <;> linear_combination hh

end QOU.Nuclear.ChargeSymmetryIndependence
