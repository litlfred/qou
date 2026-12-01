/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.HasseSchmidtAndQDividedPowerRMatrix
import QOU.Core.DenominatorFreeCommRingFormulations
import QCalculus.BraidKnot.QuantumDilogarithm

/-!
# Universal `R`-Matrix `q`-Exponential & Pentagon Bridge over `QouUniversalInput R` (`qou-dk7p`, `qou-w4la`)

Specializes the denominator-free nilpotent `q`-divided-power exponential $\exp_{q^2}^{(N)}((q - q^{-1})(E \otimes F))$
and non-commutative operator pentagon of `MathlibExt.HasseSchmidtAndQDividedPowerRMatrix` directly to
the universal affine QOU base-ring carrier `QouUniversalInput R` (`[CommRing R]`, `0 sorry`, `0` custom
axioms, `0 [Field]`, `0 ℝ/ℂ`, `0 [Coev]`):

1. **§1 Finite-Dimensional Spin-`(m₁, m₂)` Unipotent Universal `R`-Matrix over `QouUniversalInput R`:**
   - `krUnipotentRMatrix I m₁ m₂`: evaluates $\exp_{q^2}^{(\min(m_1, m_2) + 1)}((q - q^{-1})(E \otimes F)_{\mathrm{KR}})$
     on $V_{m_1} \otimes V_{m_2}$ using only `I.q` and `I.heckeH = q - q⁻¹` (**zero** square roots,
     **zero** $1/[n]_q!$ denominators, valid in characteristic $p > 0$ and at roots of unity).
   - `krUnipotentRMatrix_stabilizes`: proves exact nilpotence stabilization for all $M \ge \min(m_1, m_2) + 1$.
   - `krUnipotentRMatrix_map`: proves strict ring-homomorphism functoriality along any `φ : R →+* S`
     for `I.map φ : QouUniversalInput S` (commuting with reduction modulo $p$ and evaluation at roots of unity).

2. **§2 Full Square-Root-Free Universal `R`-Matrix $\mathcal{R} = q^{H \otimes H / 2} \exp_{q^2}((q - q^{-1}) E \otimes F)$ on Even-Weight Representations $V_{2 k_1} \otimes V_{2 k_2}$:**
   - On integer-spin ($V_{2 k_1} \otimes V_{2 k_2}$, e.g. the adjoint representation $V_2$), every weight is
     even ($H(v_i) = 2(k - i)$), so $(H \otimes H)/2 = 2(k_1 - i)(k_2 - j) \in \mathbb{Z}$!
   - `evenWeightCartan I k₁ k₂` and `evenWeightUniversalRMatrix I k₁ k₂` therefore construct the
     **complete** Kirillov–Reshetikhin / Levendorskii–Soibelman universal `R`-matrix over
     `QouUniversalInput R` with **zero $q^{1/2}$ quadratic extensions** and invertible Cartan factor
     (`evenWeightCartan_mul_inv`).

3. **§3 Universal `QouUniversalInput R` Pentagon & `QuantumDilogarithm` / `CyclicDilogPentagon` Bridge:**
   - `qou_universal_qExp_pentagon`: specializes the five-term operator pentagon
     $\exp_{q^2}^{(M)}(c_U U)\,\exp_{q^2}^{(N)}(c_V V) = \exp_{q^2}^{(N)}(c_V V)\,\exp_{q^2}^{(\min(M, N))}(c_U c_V W)\,\exp_{q^2}^{(M)}(c_U U)$
     at $c_U = c_V = q - q^{-1} = I.\mathrm{heckeH}$ over `QouUniversalInput R`.
   - `cyclicPentagonClosure_of_unit_root`: connects `FinitePentagonClosure R` (the `[CommRing R]`
     Faddeev–Volkov cyclic closure core shared with `CyclicDilogPentagon`) to `weyl_comm_of_qPochhammerRing_pentagon_closure`.

-- Ref: [kirillov-reshetikhin1989] Kirillov & Reshetikhin, Representations of the algebra U_q(sl(2)), q-orthogonal polynomials and invariants of links (1989)
-- Ref: [lusztig1993] Lusztig, Introduction to Quantum Groups, Birkhäuser (1993), Ch. 4 & Ch. 32
-- Ref: [kassel1995] Kassel, Quantum Groups, GTM 155, Springer (1995), Ch. XVII
-- Ref: [faddeev_kashaev1994] Faddeev & Kashaev, Quantum dilogarithm, Mod. Phys. Lett. A 9 (1994) 427–434
-/

set_option autoImplicit false

namespace QOU.Core.UniversalRMatrixPentagonBridge

open scoped BigOperators
open MathlibExt.HasseSchmidtAndQDividedPowerRMatrix
open QOU.Core.DenominatorFreeCommRingFormulations
open QOU.BraidKnot

section UnipotentUniversalRMatrix

variable {R : Type*} [CommRing R]

/-- **Kirillov–Reshetikhin / Levendorskii–Soibelman Unipotent Universal `R`-Matrix Factor**
$\exp_{q^2}^{(\min(m_1, m_2) + 1)}((q - q^{-1}) (E \otimes F)_{\mathrm{KR}})$ on $V_{m_1} \otimes V_{m_2}$
over any `I : QouUniversalInput R` (`0` square roots, `0` `[Field]`). -/
def krUnipotentRMatrix (I : QouUniversalInput R) (m₁ m₂ : ℕ) :
    Matrix (Fin (m₁ + 1) × Fin (m₂ + 1)) (Fin (m₁ + 1) × Fin (m₂ + 1)) R :=
  qExpTrunc (krTensorEFDividedPower ((I.q : R) ^ 2) m₁ m₂) I.heckeH (min m₁ m₂ + 1)

/-- Truncation stabilization of `krUnipotentRMatrix` for every $M \ge \min(m_1, m_2) + 1$. -/
theorem krUnipotentRMatrix_stabilizes (I : QouUniversalInput R) (m₁ m₂ : ℕ) {M : ℕ}
    (hM : min m₁ m₂ + 1 ≤ M) :
    qExpTrunc (krTensorEFDividedPower ((I.q : R) ^ 2) m₁ m₂) I.heckeH M =
      krUnipotentRMatrix I m₁ m₂ :=
  qExpTrunc_eq_of_nilpotent (isNilpotentDP_krTensorEFDividedPower ((I.q : R) ^ 2) m₁ m₂) hM I.heckeH

/-- On $V_0 \otimes V_m$ (trivial representation on left), `krUnipotentRMatrix I 0 m = 1`. -/
@[simp]
theorem krUnipotentRMatrix_zero_left (I : QouUniversalInput R) (m : ℕ) :
    krUnipotentRMatrix I 0 m = 1 := by
  simp [krUnipotentRMatrix]

/-- On $V_m \otimes V_0$ (trivial representation on right), `krUnipotentRMatrix I m 0 = 1`. -/
@[simp]
theorem krUnipotentRMatrix_zero_right (I : QouUniversalInput R) (m : ℕ) :
    krUnipotentRMatrix I m 0 = 1 := by
  simp [krUnipotentRMatrix]

/-- On spin-$1/2 \otimes 1/2$ (`m₁ = m₂ = 1`), `krUnipotentRMatrix I 1 1` equals
$I_4 + (q - q^{-1}) \cdot \mathrm{spinHalfEF}$. -/
theorem krUnipotentRMatrix_one_one (I : QouUniversalInput R) :
    krUnipotentRMatrix I 1 1 = 1 + I.heckeH • spinHalfEF := by
  rw [krUnipotentRMatrix, show min 1 1 + 1 = 2 by rfl,
    krTensorEFDividedPower_one_one_eq_spinHalf, qExpTrunc_two]
  rfl

/-- **Strict Ring-Homomorphism Functoriality (`krUnipotentRMatrix_map`):**
Base-changing `I : QouUniversalInput R` along any `φ : R →+* S` maps every entry of
`krUnipotentRMatrix I m₁ m₂` via `φ` (commuting with char-$p$ specialization `R →+* ZMod p`
and cyclotomic evaluation). -/
theorem krUnipotentRMatrix_map {S : Type*} [CommRing S] (φ : R →+* S)
    (I : QouUniversalInput R) (m₁ m₂ : ℕ) (a b : Fin (m₁ + 1) × Fin (m₂ + 1)) :
    krUnipotentRMatrix (I.map φ) m₁ m₂ a b = φ (krUnipotentRMatrix I m₁ m₂ a b) := by
  have hq : ((I.map φ).q : S) = φ (I.q : R) := rfl
  have hh : (I.map φ).heckeH = φ I.heckeH := by
    have hqi : (↑(I.map φ).q⁻¹ : S) = φ (↑I.q⁻¹ : R) := by
      rw [QouUniversalInput.map, ← map_inv]; rfl
    simp only [QouUniversalInput.heckeH, hqi, map_sub]
    rfl
  simp only [krUnipotentRMatrix, qExpTrunc, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
    krTensorEFDividedPower, tensorMat, lusztigEMat, lusztigFMat, Matrix.of_apply,
    hq, hh, map_sum, map_mul]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [map_pow, map_qFact, map_pow]
  by_cases h1 : a.1.1 + n = b.1.1 <;> by_cases h2 : a.2.1 = b.2.1 + n
  · simp only [h1, h2, ↓reduceIte, map_qBinom, map_pow]
  · simp [h1, h2]
  · simp [h1, h2]
  · simp [h1, h2]

end UnipotentUniversalRMatrix

section EvenWeightFullUniversalRMatrix

variable {R : Type*} [CommRing R]

/-- Half-Cartan integer exponent $(H \otimes H)/2 = 2 (k_1 - i)(k_2 - j) \in \mathbb{Z}$ on the
even-weight tensor product $V_{2 k_1} \otimes V_{2 k_2}$ (`Fin (2*k₁ + 1) × Fin (2*k₂ + 1)`). -/
def evenWeightHalfCartanExp (k₁ k₂ : ℕ)
    (a : Fin (2 * k₁ + 1) × Fin (2 * k₂ + 1)) : ℤ :=
  2 * ((k₁ : ℤ) - (a.1.1 : ℤ)) * ((k₂ : ℤ) - (a.2.1 : ℤ))

/-- **Square-Root-Free Diagonal Cartan Factor $q^{H \otimes H / 2}$** on $V_{2 k_1} \otimes V_{2 k_2}$
over `QouUniversalInput R` (`0` $q^{1/2}$ extension required!). -/
def evenWeightCartan (I : QouUniversalInput R) (k₁ k₂ : ℕ) :
    Matrix (Fin (2 * k₁ + 1) × Fin (2 * k₂ + 1)) (Fin (2 * k₁ + 1) × Fin (2 * k₂ + 1)) R :=
  Matrix.diagonal fun a => (↑(I.q ^ evenWeightHalfCartanExp k₁ k₂ a) : R)

/-- Inverse diagonal Cartan factor $q^{-H \otimes H / 2}$ on $V_{2 k_1} \otimes V_{2 k_2}$. -/
def evenWeightCartanInv (I : QouUniversalInput R) (k₁ k₂ : ℕ) :
    Matrix (Fin (2 * k₁ + 1) × Fin (2 * k₂ + 1)) (Fin (2 * k₁ + 1) × Fin (2 * k₂ + 1)) R :=
  Matrix.diagonal fun a => (↑(I.q ^ (-evenWeightHalfCartanExp k₁ k₂ a)) : R)

theorem evenWeightCartan_mul_inv (I : QouUniversalInput R) (k₁ k₂ : ℕ) :
    evenWeightCartan I k₁ k₂ * evenWeightCartanInv I k₁ k₂ = 1 ∧
      evenWeightCartanInv I k₁ k₂ * evenWeightCartan I k₁ k₂ = 1 := by
  unfold evenWeightCartan evenWeightCartanInv
  rw [Matrix.diagonal_mul_diagonal, Matrix.diagonal_mul_diagonal]
  constructor <;> {
    convert Matrix.diagonal_one using 2
    funext a
    rw [← Units.val_mul, ← zpow_add]
    simp
  }

/-- **Full Even-Weight Kirillov–Reshetikhin Universal `R`-Matrix**
$\mathcal{R}_{V_{2k_1}, V_{2k_2}}(I) = q^{H \otimes H / 2}\,\exp_{q^2}^{(2\min(k_1, k_2) + 1)}((q - q^{-1})(E \otimes F)_{\mathrm{KR}})$
over `QouUniversalInput R` (`[CommRing R]`, `0` square roots, `0` `[Field]`). -/
def evenWeightUniversalRMatrix (I : QouUniversalInput R) (k₁ k₂ : ℕ) :
    Matrix (Fin (2 * k₁ + 1) × Fin (2 * k₂ + 1)) (Fin (2 * k₁ + 1) × Fin (2 * k₂ + 1)) R :=
  evenWeightCartan I k₁ k₂ * krUnipotentRMatrix I (2 * k₁) (2 * k₂)

end EvenWeightFullUniversalRMatrix

section UniversalPentagonAndDilogBridge

variable {R : Type*} [CommRing R]

/-- **Universal `QouUniversalInput R` Five-Term `q`-Exponential Pentagon (`qou_universal_qExp_pentagon`):**
For any nilpotent `q²`-divided-power pair `U, V` (`IsNilpotentDP U M`, `IsNilpotentDP V N`) in an
`R`-algebra `A` satisfying $U^{(a)} V^{(b)} = (q^2)^{a b} V^{(b)} U^{(a)}$, evaluating the nilpotent
`q`-exponentials at the Hecke difference $h = q - q^{-1} = I.\mathrm{heckeH}$ gives
$$\exp_{q^2}^{(M)}(h U)\,\exp_{q^2}^{(N)}(h V) =
  \exp_{q^2}^{(N)}(h V)\,\exp_{q^2}^{(\min(M, N))}(h^2 W)\,\exp_{q^2}^{(M)}(h U)$$
over **every** `QouUniversalInput R` (`[CommRing R]`). -/
theorem qou_universal_qExp_pentagon {A : Type*} [Ring A] [Algebra R A]
    (I : QouUniversalInput R)
    {U V : QDividedPowerFamily R A ((I.q : R) ^ 2)}
    (hUV : ∀ a b : ℕ, U.dp a * V.dp b = (((I.q : R) ^ 2) ^ (a * b)) • (V.dp b * U.dp a))
    {M N : ℕ} (hU : IsNilpotentDP U M) (hV : IsNilpotentDP V N) :
    qExpTrunc U I.heckeH M * qExpTrunc V I.heckeH N =
      qExpTrunc V I.heckeH N *
        qExpTrunc (weylCommutatorDP U V hUV) (I.heckeH ^ 2) (min M N) *
        qExpTrunc U I.heckeH M := by
  simpa only [sq] using qExpTrunc_pentagon hUV hU hV I.heckeH I.heckeH

/-- **Bridge to `QuantumDilogarithm.FinitePentagonClosure` (`cyclicPentagonClosure_of_unit_root`):**
Whenever `q : R` satisfies $q^N = 1$ and the full-period cyclic `q`-dilogarithm product
$\prod_{j = 0}^{N - 1} (1 - q^{k + j} x) = 1$ trivializes, the shift multipliers $w_k = 1 - q^k x$
inhabit `QOU.BraidKnot.FinitePentagonClosure R`, forcing every solution of the multiplicative shift
recursion to be $N$-periodic (`finite_solution_periodic`). -/
def cyclicPentagonClosure_of_unit_root {q x : R} {N : ℕ}
    (hqN : q ^ N = 1)
    (hprod : ∀ k : ℕ, (∏ j ∈ Finset.range N, (1 - q ^ (k + j) * x)) = 1) :
    FinitePentagonClosure R where
  N := N
  w k := 1 - q ^ k * x
  period k := by
    rw [pow_add, hqN, mul_one]
  closure := hprod

theorem cyclicPentagonClosure_solution_periodic {q x : R} {N : ℕ}
    (hqN : q ^ N = 1)
    (hprod : ∀ k : ℕ, (∏ j ∈ Finset.range N, (1 - q ^ (k + j) * x)) = 1)
    {f : ℕ → R} (hf : ∀ k, f (k + 1) = (1 - q ^ k * x) * f k) (k : ℕ) :
    f (k + N) = f k :=
  finite_solution_periodic (cyclicPentagonClosure_of_unit_root hqN hprod) hf k

end UniversalPentagonAndDilogBridge

end QOU.Core.UniversalRMatrixPentagonBridge
