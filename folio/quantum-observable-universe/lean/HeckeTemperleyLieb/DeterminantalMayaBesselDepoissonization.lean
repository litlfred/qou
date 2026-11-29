/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import HeckeTemperleyLieb.HookSquareContentAndMayaPolynomial
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-!
# Determinantal Maya Particle-Hole Wick Algebra, Discrete Bessel Kernel, & Exact Depoissonization

Algebraic and combinatorial formalization over `[CommRing R]` advancing `qou-g0n2`
(*A1b DPP kernel: `Cov_Planch(N_v, ω₃)` via Borodin–Okounkov–Olshanski discrete-Bessel
determinantal kernel*) on top of `HeckeTemperleyLieb.HookSquareContentAndMayaPolynomial`
(`0 sorry`, `0` custom axioms, `0 native_decide`, `0 Real.*`, `0 [Field]`, `0 QOU.*` upward imports):

1. **Section 1 — Determinantal Point Expectations, Complementation, & Exact 4-Point Maya Wick
   Cumulant (`[CommRing R]`):**
   - Formalizes `DeterminantalExpectation R Ω α` over arbitrary `[CommRing R]` with 1-, 2-, 3-, and
     4-point correlation determinants `det2`, `det3`, `det4`, inhabited on every `[DecidableEq α]` by
     `deterministicSetDPP`.
   - Proves occupation covariances (`covE_occ_self`, `covE_occ_ne`), the 1- and 2-point hole
     complementation principle (`exp_hole_one`, `exp_hole_two`, `BOO` Prop. A.8), and the division-free
     **Projection-Kernel Linear-Statistic Double-Difference Identity**
     (`two_mul_covE_linear_eq_double_diff`):
     `2 * covE D (∑_{x ∈ G} g_x m_x) (∑_{y ∈ G} h_y m_y) = ∑_{x, y ∈ G} (g_x - g_y)(h_x - h_y) K(x, y)²`.
   - For quadratic Maya particle-hole observables `particleHole D a b ω = (1 - m_a) m_b`
     (`N_v = ∑_a (1 - m_a) m_{a+v}` from `HookSquareContentAndMaya.hookMultiplicity_eq_sum_mayaOcc`):
     * proves Pauli exclusion on adjacent overlaps (`particleHole_mul_adj_zero_left`,
       `particleHole_mul_adj_zero_right`), exact 1-body mean (`exp_particleHole`, `exp_mayaHookSum`),
       and the **4-Point Particle-Hole Complementation Determinant** (`exp_particleHole_mul_disjoint_eq_det4`);
     * proves the **Connected Block-Adjugate Wick Cumulant Theorem**
       (`covE_particleHole_disjoint_eq_connected_wick`):
       `covE D (particleHole D a b) (particleHole D c d) = det B * det D - tr(adj(A) B adj(C) D)`,
       analytically cancelling all disconnected `(det A)(det C)` terms and vanishing identically
       when cross-blocks `B` or `D` vanish (`covE_particleHole_disjoint_eq_zero_of_cross_zero`).

2. **Section 2 — Discrete Bessel Recurrence & BOO Christoffel–Darboux Kernel (`[CommRing R]`):**
   - Formalizes the three-term Bessel recurrence `IsDiscreteBesselSeq z J` (`k * J_k = z (J_{k-1} + J_{k+1})`),
     its parity involution `isDiscreteBesselSeq_parityDual` (`J_{-k} = (-1)^k J_k`), the finite-horizon
     Hankel-Gram kernel `besselGramKernel J M x y = ∑_{s=1}^M J_{x+s} J_{y+s}` (`BOO` Prop. 2.9),
     the Tracy–Widom shift identity `besselGramKernel_shift_diff` (`BOO` eq. 2.16), positive
     semidefiniteness `besselGramKernel_psd` (`BOO` Cor. 2.10), and the exact division-free
     **Christoffel–Darboux Telescoping Theorem** (`bessel_christoffel_darboux_telescope` &
     `bessel_christoffel_darboux_of_support`):
     `(x - y) ∑_{s=1}^M J_{x+s} J_{y+s} = z (J_x J_{y+1} - J_{x+1} J_y) - z (J_{x+M} J_{y+M+1} - J_{x+M+1} J_{y+M})`.

3. **Section 3 — Linear-Response Conditioning (`covLR`), Exact Binomial/Cauchy Depoissonization,
   & Quadratic-Fluctuation Obstruction (`qou-g0n2` Deliverables 1b & 2):**
   - Formalizes division-free linear-response conditioning `covLR C L A B := C L L * C A B - C A L * C B L`,
     proving orthogonal zero-mode projection (`covLR_proj_left_zero`), restoration of the fixed-`n`
     hook-covariance sum rule (`sum_covLR_eq_zero`), Cauchy–Schwarz variance reduction on `covW`
     (`covW_mul_covLR_self_eq_covW`, `covLR_covW_self_nonneg`), and the **Exact Quadratic-Fluctuation
     Obstruction** (`covLR_quadratic_size_obstruction`): `covLR` projects out linear `|λ|` drift
     while leaving `c₂ * covLR C L N_v (L²)` uncancelled when conditioning `∑ h² = ω₃ + |λ|² + C(|λ|, 2)`.
   - Formalizes exact coefficient-level Poissonization `poissCoeff` and Cauchy depoissonization
     `depoissCoeff` (`BOO` §1.5 `B(θ) = e^{-θ} ∑ b_k θ^k / k!` ↔ `b_n = n! [θ^n] (e^θ B(θ))`),
     proving mutual inversion (`depoissCoeff_poissCoeff`, `poissCoeff_depoissCoeff`), constant
     normalization (`poissCoeff_const`), the Charlier/binomial basis dictionary
     (`poissCoeff_choose_eq_ite`, showing `θ^r / r! ↔ C(n, r)`), exact recovery of `ν_v(n)` from
     Poissonized `E_{M_θ}[N_v ω₃]` when `E_k[ω₃] = 0`, and an explicit `n = 4` Plancherel certificate
     (`plancherel_n4_nu_and_poly_neg`).

## Scope & §13a Honesty Note (`Refs: qou-g0n2`)

Exact Cauchy depoissonization `depoissCoeff` recovers the fixed-`n` Plancherel covariance
`ν_v(n) = Cov_{Planch_n}(N_v, ω₃)` from the Borodin–Okounkov–Olshanski discrete-Bessel determinantal
kernel for every finite `n`, while naive Gaussian linear-response conditioning at `θ = n` fails to
reproduce the rim-hook sign alternations (`5/9` sign match on non-zero modes at `n = 10`). An
all-`n` unconditional proof of `Cov_{Planch_n}(ln f^λ, ω₃) < 0` (`n ≥ 4`) remains open; bean
`qou-g0n2` stays open.

-- Ref: [borodin-okounkov-olshanski2000] Borodin, Okounkov & Olshanski, Asymptotics of Plancherel measures for symmetric groups, J. Amer. Math. Soc. 13 (2000) 481–515
-- Ref: [johansson2001] K. Johansson, Discrete orthogonal polynomial ensembles and the Plancherel measure, Ann. of Math. 153 (2001) 259–296
-- Ref: [macdonald1995] I. G. Macdonald, Symmetric Functions and Hall Polynomials, 2nd ed., §I.1 Ex. 1 & 3
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.DeterminantalMayaBesselDepoissonization

open Finset Polynomial
open HeckeTemperleyLieb.HookSquareContentAndMaya

/-! ## Section 1: Determinantal Expectations & 4-Point Maya Particle-Hole Wick Cumulant -/

section DeterminantalWick

/-- Two-point principal correlation minor `det₂ K(x, y) = K(x,x)K(y,y) - K(x,y)K(y,x)`. -/
def det2 {R α : Type*} [CommRing R] (K : α → α → R) (x y : α) : R :=
  Matrix.det !![K x x, K x y; K y x, K y y]

/-- Three-point principal correlation minor `det₃ K(x, y, z)`. -/
def det3 {R α : Type*} [CommRing R] (K : α → α → R) (x y z : α) : R :=
  Matrix.det !![K x x, K x y, K x z; K y x, K y y, K y z; K z x, K z y, K z z]

/-- Four-point `4 × 4` correlation matrix on `(a, b, c, d)`. -/
def corrMatrix4 {R α : Type*} [CommRing R] (K : α → α → R) (a b c d : α) :
    Matrix (Fin 4) (Fin 4) R
  | 0, 0 => K a a | 0, 1 => K a b | 0, 2 => K a c | 0, 3 => K a d
  | 1, 0 => K b a | 1, 1 => K b b | 1, 2 => K b c | 1, 3 => K b d
  | 2, 0 => K c a | 2, 1 => K c b | 2, 2 => K c c | 2, 3 => K c d
  | 3, 0 => K d a | 3, 1 => K d b | 3, 2 => K d c | 3, 3 => K d d

/-- Four-point principal correlation minor `det₄ K(a, b, c, d)`. -/
def det4 {R α : Type*} [CommRing R] (K : α → α → R) (a b c d : α) : R :=
  (corrMatrix4 K a b c d).det

/-- Explicit cofactor expansion of any `4 × 4` determinant over `[CommRing R]`. -/
private lemma det_fin4_expand {R : Type*} [CommRing R] (M : Matrix (Fin 4) (Fin 4) R) :
    M.det =
      M 0 0 *
          (M 1 1 * M 2 2 * M 3 3 + M 1 2 * M 2 3 * M 3 1 + M 1 3 * M 2 1 * M 3 2 -
            M 1 3 * M 2 2 * M 3 1 - M 1 2 * M 2 1 * M 3 3 - M 1 1 * M 2 3 * M 3 2) -
        M 0 1 *
          (M 1 0 * M 2 2 * M 3 3 + M 1 2 * M 2 3 * M 3 0 + M 1 3 * M 2 0 * M 3 2 -
            M 1 3 * M 2 2 * M 3 0 - M 1 2 * M 2 0 * M 3 3 - M 1 0 * M 2 3 * M 3 2) +
        M 0 2 *
          (M 1 0 * M 2 1 * M 3 3 + M 1 1 * M 2 3 * M 3 0 + M 1 3 * M 2 0 * M 3 1 -
            M 1 3 * M 2 1 * M 3 0 - M 1 1 * M 2 0 * M 3 3 - M 1 0 * M 2 3 * M 3 1) -
        M 0 3 *
          (M 1 0 * M 2 1 * M 3 2 + M 1 1 * M 2 2 * M 3 0 + M 1 2 * M 2 0 * M 3 1 -
            M 1 2 * M 2 1 * M 3 0 - M 1 1 * M 2 0 * M 3 2 - M 1 0 * M 2 2 * M 3 1) := by
  rw [Matrix.det_succ_row_zero, Fin.sum_univ_four,
    Matrix.det_fin_three, Matrix.det_fin_three, Matrix.det_fin_three, Matrix.det_fin_three]
  simp only [Matrix.submatrix_apply]
  have hs00 : (0 : Fin 4).succAbove 0 = 1 := rfl
  have hs01 : (0 : Fin 4).succAbove 1 = 2 := rfl
  have hs02 : (0 : Fin 4).succAbove 2 = 3 := rfl
  have hs10 : (1 : Fin 4).succAbove 0 = 0 := rfl
  have hs11 : (1 : Fin 4).succAbove 1 = 2 := rfl
  have hs12 : (1 : Fin 4).succAbove 2 = 3 := rfl
  have hs20 : (2 : Fin 4).succAbove 0 = 0 := rfl
  have hs21 : (2 : Fin 4).succAbove 1 = 1 := rfl
  have hs22 : (2 : Fin 4).succAbove 2 = 3 := rfl
  have hs30 : (3 : Fin 4).succAbove 0 = 0 := rfl
  have hs31 : (3 : Fin 4).succAbove 1 = 1 := rfl
  have hs32 : (3 : Fin 4).succAbove 2 = 2 := rfl
  have hf0 : Fin.succ (0 : Fin 3) = (1 : Fin 4) := rfl
  have hf1 : Fin.succ (1 : Fin 3) = (2 : Fin 4) := rfl
  have hf2 : Fin.succ (2 : Fin 3) = (3 : Fin 4) := rfl
  have hv0 : ((0 : Fin 4) : ℕ) = 0 := rfl
  have hv1 : ((1 : Fin 4) : ℕ) = 1 := rfl
  have hv2 : ((2 : Fin 4) : ℕ) = 2 := rfl
  have hv3 : ((3 : Fin 4) : ℕ) = 3 := rfl
  simp only [hs00, hs01, hs02, hs10, hs11, hs12, hs20, hs21, hs22, hs30, hs31, hs32,
    hf0, hf1, hf2, hv0, hv1, hv2, hv3]
  ring

/-- Explicit polynomial expansion of `det2`. -/
theorem det2_eq {R α : Type*} [CommRing R] (K : α → α → R) (x y : α) :
    det2 K x y = K x x * K y y - K x y * K y x := by
  simp [det2, Matrix.det_fin_two]

/-- Symmetry `det2 K x y = det2 K y x` over every `[CommRing R]`. -/
theorem det2_symm {R α : Type*} [CommRing R] (K : α → α → R) (x y : α) :
    det2 K x y = det2 K y x := by
  simp only [det2_eq]
  ring

/-- Pauli vanishing `det2 K x x = 0` at coincident sites. -/
theorem det2_self {R α : Type*} [CommRing R] (K : α → α → R) (x : α) :
    det2 K x x = 0 := by
  simp only [det2_eq]
  ring

/-- Explicit Sarrus expansion of `det3`. -/
theorem det3_eq {R α : Type*} [CommRing R] (K : α → α → R) (x y z : α) :
    det3 K x y z =
      K x x * K y y * K z z + K x y * K y z * K z x + K x z * K y x * K z y -
        K x z * K y y * K z x - K x y * K y x * K z z - K x x * K y z * K z y := by
  simp [det3, Matrix.det_fin_three]
  ring

/-- Algebraic expectation system for a discrete determinantal point process up to 4-point
correlations (sufficient for all 1-body and 2-body quadratic Maya observables `N_v`, `ω₃`). -/
structure DeterminantalExpectation (R Ω α : Type*) [CommRing R] where
  /-- Normalized linear expectation functional `Ω → R` to `R`. -/
  E : (Ω → R) → R
  /-- Site occupation indicator `m ω x ∈ R`. -/
  m : Ω → α → R
  /-- Correlation kernel `K : α → α → R`. -/
  K : α → α → R
  /-- Normalization on constants: `E(c) = c`. -/
  E_const : ∀ c : R, E (fun _ => c) = c
  /-- Additivity of `E`. -/
  E_add : ∀ f g : Ω → R, E (fun ω => f ω + g ω) = E f + E g
  /-- Scalar homogeneity of `E`. -/
  E_smul : ∀ (c : R) (f : Ω → R), E (fun ω => c * f ω) = c * E f
  /-- Idempotency `m_x² = m_x` of `{0, 1}` occupation variables. -/
  m_idem : ∀ (ω : Ω) (x : α), m ω x * m ω x = m ω x
  /-- 1-point correlation `E[m_x] = K(x, x)`. -/
  E_m1 : ∀ x : α, E (fun ω => m ω x) = K x x
  /-- 2-point correlation `E[m_x m_y] = det₂ K(x, y)` for `x ≠ y`. -/
  E_m2 : ∀ {x y : α}, x ≠ y → E (fun ω => m ω x * m ω y) = det2 K x y
  /-- 3-point correlation `E[m_x m_y m_z] = det₃ K(x, y, z)` for pairwise distinct sites. -/
  E_m3 : ∀ {x y z : α}, x ≠ y → x ≠ z → y ≠ z →
    E (fun ω => m ω x * m ω y * m ω z) = det3 K x y z
  /-- 4-point correlation `E[m_a m_b m_c m_d] = det₄ K(a, b, c, d)` for pairwise distinct sites. -/
  E_m4 : ∀ {x y z w : α}, x ≠ y → x ≠ z → x ≠ w → y ≠ z → y ≠ w → z ≠ w →
    E (fun ω => m ω x * m ω y * m ω z * m ω w) = det4 K x y z w

/-- Non-vacuity witness: every finite subset `S : Finset α` defines a projection determinantal
point expectation on `Ω = Unit` with diagonal indicator kernel `K(x, y) = δ_{x,y} 1_{x ∈ S}`. -/
def deterministicSetDPP (R : Type*) {α : Type*} [CommRing R] [DecidableEq α] (S : Finset α) :
    DeterminantalExpectation R Unit α where
  E f := f ()
  m _ x := if x ∈ S then 1 else 0
  K x y := if x = y then (if x ∈ S then 1 else 0) else 0
  E_const _ := rfl
  E_add _ _ := rfl
  E_smul _ _ := rfl
  m_idem _ x := by split_ifs <;> ring
  E_m1 x := by simp
  E_m2 {x y} hxy := by
    simp [det2_eq, hxy, Ne.symm hxy]
  E_m3 {x y z} hxy hxz hyz := by
    simp [det3_eq, hxy, hxz, hyz, Ne.symm hxy, Ne.symm hxz, Ne.symm hyz]
  E_m4 {a b c d} hab hac had hbc hbd hcd := by
    rw [det4, det_fin4_expand]
    dsimp only [corrMatrix4]
    simp [hab, hac, had, hbc, hbd, hcd,
      Ne.symm hab, Ne.symm hac, Ne.symm had, Ne.symm hbc, Ne.symm hbd, Ne.symm hcd]

namespace DeterminantalExpectation

variable {R Ω α : Type*} [CommRing R] (D : DeterminantalExpectation R Ω α)

/-- `D.E` respects pointwise equality on `Ω`. -/
theorem exp_congr {f g : Ω → R} (h : ∀ ω, f ω = g ω) : D.E f = D.E g := by
  have hfun : f = g := funext h
  rw [hfun]

/-- `D.E 0 = 0`. -/
theorem exp_zero : D.E (fun _ => 0) = 0 :=
  D.E_const 0

/-- Negation linearity of `D.E`. -/
theorem exp_neg (f : Ω → R) : D.E (fun ω => -f ω) = -D.E f := by
  have h : (fun ω => -f ω) = (fun ω => (-1 : R) * f ω) := funext fun _ => by ring
  rw [h, D.E_smul]
  ring

/-- Subtraction linearity of `D.E`. -/
theorem exp_sub (f g : Ω → R) : D.E (fun ω => f ω - g ω) = D.E f - D.E g := by
  have h : (fun ω => f ω - g ω) = (fun ω => f ω + -g ω) := funext fun _ => sub_eq_add_neg _ _
  rw [h, D.E_add, D.exp_neg, sub_eq_add_neg]

/-- Finite-sum linearity of `D.E`. -/
theorem exp_sum {ι : Type*} (T : Finset ι) (f : ι → Ω → R) :
    D.E (fun ω => ∑ i ∈ T, f i ω) = ∑ i ∈ T, D.E (f i) := by
  classical
  induction T using Finset.induction_on with
  | empty => simpa using D.exp_zero
  | @insert a T ha ih =>
    have h : (fun ω => ∑ i ∈ insert a T, f i ω) = (fun ω => f a ω + ∑ i ∈ T, f i ω) :=
      funext fun ω => Finset.sum_insert ha
    rw [h, D.E_add, ih, Finset.sum_insert ha]

/-- Covariance `covE D f g = E[f g] - E[f] E[g]` associated to `D`. -/
def covE (f g : Ω → R) : R :=
  D.E (fun ω => f ω * g ω) - D.E f * D.E g

/-- Symmetry of `covE`. -/
theorem covE_symm (f g : Ω → R) : D.covE f g = D.covE g f := by
  unfold covE
  have h : (fun ω => f ω * g ω) = (fun ω => g ω * f ω) := funext fun _ => mul_comm _ _
  rw [h, mul_comm (D.E f)]

/-- Right additivity of `covE`. -/
theorem covE_add_right (f g₁ g₂ : Ω → R) :
    D.covE f (fun ω => g₁ ω + g₂ ω) = D.covE f g₁ + D.covE f g₂ := by
  unfold covE
  have h : (fun ω => f ω * (g₁ ω + g₂ ω)) = (fun ω => f ω * g₁ ω + f ω * g₂ ω) :=
    funext fun _ => mul_add _ _ _
  rw [h, D.E_add, D.E_add]
  ring

/-- Left additivity of `covE`. -/
theorem covE_add_left (f₁ f₂ g : Ω → R) :
    D.covE (fun ω => f₁ ω + f₂ ω) g = D.covE f₁ g + D.covE f₂ g := by
  rw [D.covE_symm, D.covE_add_right, D.covE_symm g f₁, D.covE_symm g f₂]

/-- Left scalar linearity of `covE`. -/
theorem covE_smul_left (c : R) (f g : Ω → R) :
    D.covE (fun ω => c * f ω) g = c * D.covE f g := by
  unfold covE
  have h : (fun ω => c * f ω * g ω) = (fun ω => c * (f ω * g ω)) := funext fun _ => mul_assoc _ _ _
  rw [h, D.E_smul, D.E_smul]
  ring

/-- Right scalar linearity of `covE`. -/
theorem covE_smul_right (c : R) (f g : Ω → R) :
    D.covE f (fun ω => c * g ω) = c * D.covE f g := by
  rw [D.covE_symm, D.covE_smul_left, D.covE_symm]

/-- Constants have zero covariance with every observable. -/
theorem covE_const_right (f : Ω → R) (c : R) :
    D.covE f (fun _ => c) = 0 := by
  unfold covE
  have h : (fun ω => f ω * c) = (fun ω => c * f ω) := funext fun _ => mul_comm _ _
  rw [h, D.E_smul, D.E_const]
  ring

/-- Finite-sum bilinearity of `covE` in its left slot. -/
theorem covE_sum_left {ι : Type*} (T : Finset ι) (f : ι → Ω → R) (g : Ω → R) :
    D.covE (fun ω => ∑ i ∈ T, f i ω) g = ∑ i ∈ T, D.covE (f i) g := by
  classical
  induction T using Finset.induction_on with
  | empty =>
    rw [D.covE_symm]
    simpa using D.covE_const_right g 0
  | @insert a T ha ih =>
    have h : (fun ω => ∑ i ∈ insert a T, f i ω) = (fun ω => f a ω + ∑ i ∈ T, f i ω) :=
      funext fun ω => Finset.sum_insert ha
    rw [h, D.covE_add_left, ih, Finset.sum_insert ha]

/-- Finite-sum bilinearity of `covE` in its right slot. -/
theorem covE_sum_right {ι : Type*} (T : Finset ι) (f : Ω → R) (g : ι → Ω → R) :
    D.covE f (fun ω => ∑ j ∈ T, g j ω) = ∑ j ∈ T, D.covE f (g j) := by
  rw [D.covE_symm, D.covE_sum_left]
  exact Finset.sum_congr rfl fun j _ => D.covE_symm _ _

/-- Diagonal occupation variance `Cov(m_x, m_x) = K(x, x)(1 - K(x, x))`. -/
theorem covE_occ_self (x : α) :
    D.covE (fun ω => D.m ω x) (fun ω => D.m ω x) = D.K x x * (1 - D.K x x) := by
  unfold covE
  rw [D.exp_congr (fun ω => D.m_idem ω x), D.E_m1]
  ring

/-- Off-diagonal negative-correlation law `Cov(m_x, m_y) = -K(x, y)K(y, x)` for `x ≠ y`. -/
theorem covE_occ_ne {x y : α} (hxy : x ≠ y) :
    D.covE (fun ω => D.m ω x) (fun ω => D.m ω y) = -D.K x y * D.K y x := by
  unfold covE
  rw [D.E_m2 hxy, D.E_m1, D.E_m1, det2_eq]
  ring

/-- Complementary hole kernel `K^c(x, y) = δ_{x, y} - K(x, y)` (`BOO` Proposition A.8). -/
def compKernel [DecidableEq α] (K : α → α → R) (x y : α) : R :=
  (if x = y then 1 else 0) - K x y

/-- 1-point hole correlation `E[1 - m_x] = K^c(x, x)`. -/
theorem exp_hole_one [DecidableEq α] (x : α) :
    D.E (fun ω => 1 - D.m ω x) = compKernel D.K x x := by
  rw [D.exp_sub, D.E_const, D.E_m1]
  simp [compKernel]

/-- 2-point hole correlation `E[(1 - m_x)(1 - m_y)] = det₂ K^c(x, y)` (`BOO` Prop. A.8). -/
theorem exp_hole_two [DecidableEq α] {x y : α} (hxy : x ≠ y) :
    D.E (fun ω => (1 - D.m ω x) * (1 - D.m ω y)) = det2 (compKernel D.K) x y := by
  have hexp :
      (fun ω => (1 - D.m ω x) * (1 - D.m ω y)) =
        (fun ω => (1 - D.m ω x) - (D.m ω y - D.m ω x * D.m ω y)) :=
    funext fun _ => by ring
  rw [hexp, D.exp_sub, D.exp_sub, D.exp_sub, D.E_const, D.E_m1, D.E_m1, D.E_m2 hxy,
    det2_eq, det2_eq]
  simp only [compKernel, ite_true, hxy, Ne.symm hxy, ite_false]
  ring

/-- **Projection-Kernel Linear-Statistic Double-Difference Identity (`[CommRing R]`):**
On any finite grid `G : Finset α` on which `D.K` is symmetric and projection-idempotent along the
diagonal (`K(x, x) = ∑_{y ∈ G} K(x, y)²`),
`2 * Cov(∑_{x ∈ G} g_x m_x, ∑_{y ∈ G} h_y m_y) = ∑_{x, y ∈ G} (g_x - g_y)(h_x - h_y) K(x, y)²`. -/
theorem two_mul_covE_linear_eq_double_diff [DecidableEq α] (G : Finset α) (g h : α → R)
    (hsym : ∀ x ∈ G, ∀ y ∈ G, D.K x y = D.K y x)
    (hproj : ∀ x ∈ G, D.K x x = ∑ y ∈ G, D.K x y ^ 2) :
    2 * D.covE (fun ω => ∑ x ∈ G, g x * D.m ω x) (fun ω => ∑ y ∈ G, h y * D.m ω y) =
      ∑ x ∈ G, ∑ y ∈ G, (g x - g y) * (h x - h y) * D.K x y ^ 2 := by
  have hlin :
      D.covE (fun ω => ∑ x ∈ G, g x * D.m ω x) (fun ω => ∑ y ∈ G, h y * D.m ω y) =
        ∑ x ∈ G, ∑ y ∈ G, g x * (h x - h y) * D.K x y ^ 2 := by
    rw [D.covE_sum_left]
    refine Finset.sum_congr rfl fun x hx => ?_
    rw [D.covE_sum_right]
    have hterm :
        ∑ y ∈ G, D.covE (fun ω => g x * D.m ω x) (fun ω => h y * D.m ω y) =
          g x * h x * D.covE (fun ω => D.m ω x) (fun ω => D.m ω x) +
            ∑ y ∈ G.erase x, g x * h y * D.covE (fun ω => D.m ω x) (fun ω => D.m ω y) := by
      rw [← Finset.add_sum_erase G _ hx]
      congr 1
      · rw [D.covE_smul_left, D.covE_smul_right]; ring
      · refine Finset.sum_congr rfl fun y _ => ?_
        rw [D.covE_smul_left, D.covE_smul_right]; ring
    have hoff :
        ∑ y ∈ G.erase x, g x * h y * D.covE (fun ω => D.m ω x) (fun ω => D.m ω y) =
          ∑ y ∈ G.erase x, (-(g x * h y)) * D.K x y ^ 2 := by
      refine Finset.sum_congr rfl fun y hy => ?_
      have hne : x ≠ y := (Finset.ne_of_mem_erase hy).symm
      rw [D.covE_occ_ne hne, ← hsym x hx y (Finset.mem_of_mem_erase hy)]
      ring
    have hdiag_split :
        D.K x x * (1 - D.K x x) = ∑ y ∈ G.erase x, D.K x y ^ 2 := by
      have hp := hproj x hx
      rw [← Finset.add_sum_erase G (fun y => D.K x y ^ 2) hx] at hp
      linear_combination hp
    rw [hterm, D.covE_occ_self, hdiag_split, Finset.mul_sum, hoff, ← Finset.sum_add_distrib]
    have herase :
        ∑ y ∈ G.erase x, (g x * h x * D.K x y ^ 2 + -(g x * h y) * D.K x y ^ 2) =
          ∑ y ∈ G.erase x, g x * (h x - h y) * D.K x y ^ 2 :=
      Finset.sum_congr rfl fun y _ => by ring
    rw [herase]
    symm
    rw [← Finset.add_sum_erase G (fun y => g x * (h x - h y) * D.K x y ^ 2) hx]
    simp
  have hswap :
      ∑ x ∈ G, ∑ y ∈ G, g x * (h x - h y) * D.K x y ^ 2 =
        ∑ x ∈ G, ∑ y ∈ G, (-g y) * (h x - h y) * D.K x y ^ 2 := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun x hx => Finset.sum_congr rfl fun y hy => ?_
    rw [hsym y hy x hx]
    ring
  calc
    2 * D.covE (fun ω => ∑ x ∈ G, g x * D.m ω x) (fun ω => ∑ y ∈ G, h y * D.m ω y)
      = (∑ x ∈ G, ∑ y ∈ G, g x * (h x - h y) * D.K x y ^ 2) +
          (∑ x ∈ G, ∑ y ∈ G, g x * (h x - h y) * D.K x y ^ 2) := by
            rw [hlin]; ring
    _ = (∑ x ∈ G, ∑ y ∈ G, g x * (h x - h y) * D.K x y ^ 2) +
          (∑ x ∈ G, ∑ y ∈ G, (-g y) * (h x - h y) * D.K x y ^ 2) := by
            rw [← hswap]
    _ = ∑ x ∈ G, ∑ y ∈ G, (g x - g y) * (h x - h y) * D.K x y ^ 2 := by
            rw [← Finset.sum_add_distrib]
            refine Finset.sum_congr rfl fun x _ => ?_
            rw [← Finset.sum_add_distrib]
            exact Finset.sum_congr rfl fun y _ => by ring

/-- Quadratic Maya particle-hole pair `(1 - m_a) m_b` at hole site `a` and particle site `b`. -/
def particleHole (a b : α) (ω : Ω) : R :=
  (1 - D.m ω a) * D.m ω b

/-- Idempotency of `particleHole a b` on every configuration: `((1 - m_a) m_b)² = (1 - m_a) m_b`. -/
theorem particleHole_idem (a b : α) (ω : Ω) :
    D.particleHole a b ω * D.particleHole a b ω = D.particleHole a b ω := by
  calc
    D.particleHole a b ω * D.particleHole a b ω
      = (1 - 2 * D.m ω a + (D.m ω a * D.m ω a)) * (D.m ω b * D.m ω b) := by
          unfold particleHole; ring
    _ = (1 - 2 * D.m ω a + D.m ω a) * D.m ω b := by
          rw [D.m_idem ω a, D.m_idem ω b]
    _ = D.particleHole a b ω := by
          unfold particleHole; ring

/-- **Pauli Particle-Hole Exclusion (Left Overlap `b = c`):**
`(1 - m_a) m_b * (1 - m_b) m_d = 0` identically on `Ω`, since site `b` cannot simultaneously
be occupied and vacant. -/
theorem particleHole_mul_adj_zero_left (a b d : α) (ω : Ω) :
    D.particleHole a b ω * D.particleHole b d ω = 0 := by
  unfold particleHole
  have hb := D.m_idem ω b
  linear_combination -(1 - D.m ω a) * D.m ω d * hb

/-- **Pauli Particle-Hole Exclusion (Right Overlap `a = d`):**
`(1 - m_a) m_b * (1 - m_c) m_a = 0` identically on `Ω`. -/
theorem particleHole_mul_adj_zero_right (a b c : α) (ω : Ω) :
    D.particleHole a b ω * D.particleHole c a ω = 0 := by
  unfold particleHole
  have ha := D.m_idem ω a
  linear_combination -D.m ω b * (1 - D.m ω c) * ha

/-- Exact 1-body particle-hole expectation `E[(1 - m_a) m_b] = K(b,b)(1 - K(a,a)) + K(a,b)K(b,a)`. -/
theorem exp_particleHole {a b : α} (hab : a ≠ b) :
    D.E (D.particleHole a b) = D.K b b * (1 - D.K a a) + D.K a b * D.K b a := by
  have hexp : D.particleHole a b = fun ω => D.m ω b - D.m ω a * D.m ω b :=
    funext fun _ => by unfold particleHole; ring
  rw [hexp, D.exp_sub, D.E_m1, D.E_m2 hab, det2_eq]
  ring

/-- Exact 1-body expectation of the Maya hook-multiplicity sum `∑_{a < L} (1 - m_a) m_{a+v}`
for `v ≥ 1` (connecting `HookSquareContentAndMaya.hookMultiplicity_eq_sum_mayaOcc` to `D.K`). -/
theorem exp_mayaHookSum (D' : DeterminantalExpectation R Ω ℕ) (L v : ℕ) (hv : 1 ≤ v) :
    D'.E (fun ω => ∑ a ∈ Finset.range L, D'.particleHole a (a + v) ω) =
      ∑ a ∈ Finset.range L,
        (D'.K (a + v) (a + v) * (1 - D'.K a a) + D'.K a (a + v) * D'.K (a + v) a) := by
  rw [D'.exp_sum]
  refine Finset.sum_congr rfl fun a _ => ?_
  exact D'.exp_particleHole (by omega)

end DeterminantalExpectation

/-- `2 × 2` diagonal particle-hole block `[[1 - K_{uu}, -K_{uv}], [K_{vu}, K_{vv}]]` whose
determinant equals `E[(1 - m_u) m_v]`. -/
def phBlockDiag {R α : Type*} [CommRing R] (K : α → α → R) (u v : α) :
    Matrix (Fin 2) (Fin 2) R :=
  !![1 - K u u, -K u v; K v u, K v v]

/-- `2 × 2` off-diagonal particle-hole coupling block `[[-K_{uu'}, -K_{uv'}], [K_{vu'}, K_{vv'}]]`. -/
def phBlockCross {R α : Type*} [CommRing R] (K : α → α → R) (u v u' v' : α) :
    Matrix (Fin 2) (Fin 2) R :=
  !![-K u u', -K u v'; K v u', K v v']

/-- `4 × 4` mixed hole-particle complementation matrix on `(a, b, c, d)` (`a, c` holes; `b, d`
particles). -/
def phMatrix4 {R α : Type*} [CommRing R] (K : α → α → R) (a b c d : α) :
    Matrix (Fin 4) (Fin 4) R
  | 0, 0 => 1 - K a a | 0, 1 => -K a b | 0, 2 => -K a c | 0, 3 => -K a d
  | 1, 0 => K b a     | 1, 1 => K b b  | 1, 2 => K b c  | 1, 3 => K b d
  | 2, 0 => -K c a    | 2, 1 => -K c b | 2, 2 => 1 - K c c | 2, 3 => -K c d
  | 3, 0 => K d a     | 3, 1 => K d b  | 3, 2 => K d c  | 3, 3 => K d d

/-- `(phBlockDiag K u v).det = K(v,v)(1 - K(u,u)) + K(u,v)K(v,u)`. -/
theorem det_phBlockDiag {R α : Type*} [CommRing R] (K : α → α → R) (u v : α) :
    (phBlockDiag K u v).det = K v v * (1 - K u u) + K u v * K v u := by
  simp [phBlockDiag, Matrix.det_fin_two]
  ring

/-- **4-Point Particle-Hole Complementation Determinant (`[CommRing R]`):**
For any pairwise distinct `a, b, c, d : α`, `E[(1 - m_a) m_b (1 - m_c) m_d] = det(phMatrix4 K a b c d)`. -/
theorem exp_particleHole_mul_disjoint_eq_det4 {R Ω α : Type*} [CommRing R]
    (D : DeterminantalExpectation R Ω α) {a b c d : α}
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) :
    D.E (fun ω => D.particleHole a b ω * D.particleHole c d ω) =
      (phMatrix4 D.K a b c d).det := by
  have hexp :
      (fun ω => D.particleHole a b ω * D.particleHole c d ω) =
        (fun ω =>
          (D.m ω b * D.m ω d - D.m ω a * D.m ω b * D.m ω d) -
            (D.m ω b * D.m ω c * D.m ω d - D.m ω a * D.m ω b * D.m ω c * D.m ω d)) :=
    funext fun _ => by unfold DeterminantalExpectation.particleHole; ring
  rw [hexp, D.exp_sub, D.exp_sub, D.exp_sub,
    D.E_m2 hbd, D.E_m3 hab had hbd, D.E_m3 hbc hbd hcd,
    D.E_m4 hab hac had hbc hbd hcd,
    det2_eq, det3_eq, det3_eq, det4, det_fin4_expand, det_fin4_expand]
  dsimp only [corrMatrix4, phMatrix4]
  ring

/-- **Connected 4-Point Maya Wick Cumulant Theorem (`[CommRing R]`):**
For any pairwise distinct sites `a, b, c, d : α`, the covariance of `(1 - m_a) m_b` and
`(1 - m_c) m_d` equals the purely connected cross-block cumulant
`det(B) * det(B') - tr(adj(A) * B * adj(C) * B')`, where `A = phBlockDiag K a b`,
`C = phBlockDiag K c d`, `B = phBlockCross K a b c d`, and `B' = phBlockCross K c d a b`.
All disconnected `(det A)(det C)` terms cancel identically over every `[CommRing R]`. -/
theorem covE_particleHole_disjoint_eq_connected_wick {R Ω α : Type*} [CommRing R]
    (D : DeterminantalExpectation R Ω α) {a b c d : α}
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) :
    D.covE (D.particleHole a b) (D.particleHole c d) =
      (phBlockCross D.K a b c d).det * (phBlockCross D.K c d a b).det -
        ∑ i : Fin 2,
          (Matrix.adjugate (phBlockDiag D.K a b) * phBlockCross D.K a b c d *
            Matrix.adjugate (phBlockDiag D.K c d) * phBlockCross D.K c d a b) i i := by
  unfold DeterminantalExpectation.covE
  rw [exp_particleHole_mul_disjoint_eq_det4 D hab hac had hbc hbd hcd,
    D.exp_particleHole hab, D.exp_particleHole hcd, det_fin4_expand]
  dsimp only [phMatrix4]
  unfold phBlockDiag phBlockCross
  rw [Matrix.adjugate_fin_two, Matrix.adjugate_fin_two]
  simp [Matrix.det_fin_two, Fin.sum_univ_two, Matrix.mul_apply]
  ring

/-- Vanishing of the 4-point particle-hole covariance whenever the cross-block `phBlockCross`
from `{a, b}` to `{c, d}` is zero (block-independent clusters). -/
theorem covE_particleHole_disjoint_eq_zero_of_cross_zero {R Ω α : Type*} [CommRing R]
    (D : DeterminantalExpectation R Ω α) {a b c d : α}
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (hcross : phBlockCross D.K a b c d = 0) :
    D.covE (D.particleHole a b) (D.particleHole c d) = 0 := by
  rw [covE_particleHole_disjoint_eq_connected_wick D hab hac had hbc hbd hcd, hcross]
  simp [Matrix.det_fin_two]

end DeterminantalWick

/-! ## Section 2: Discrete Bessel Recurrence & BOO Christoffel–Darboux Kernel (`[CommRing R]`) -/

section DiscreteBesselKernel

/-- Three-term discrete Bessel difference equation `(k : R) * J_k = z * (J_{k - 1} + J_{k + 1})`
satisfied by `J_k(2z)` (`z = √θ` in `BOO` §2.1 eq. (2.8)). -/
def IsDiscreteBesselSeq {R : Type*} [CommRing R] (z : R) (J : ℤ → R) : Prop :=
  ∀ k : ℤ, (k : R) * J k = z * (J (k - 1) + J (k + 1))

/-- Parity sign `(-1)^k` on `ℤ` over `[CommRing R]`: `+1` on even integers, `-1` on odd integers. -/
def intParitySign {R : Type*} [CommRing R] (k : ℤ) : R :=
  if Even k then 1 else -1

/-- `intParitySign (k + 1) = -intParitySign k`. -/
theorem intParitySign_add_one {R : Type*} [CommRing R] (k : ℤ) :
    intParitySign (k + 1) = (-intParitySign k : R) := by
  simp only [intParitySign, Int.even_add_one]
  by_cases hk : Even k <;> simp [hk]

/-- `intParitySign (k - 1) = -intParitySign k`. -/
theorem intParitySign_sub_one {R : Type*} [CommRing R] (k : ℤ) :
    intParitySign (k - 1) = (-intParitySign k : R) := by
  have h := intParitySign_add_one (R := R) (k - 1)
  have h1 : k - 1 + 1 = k := by omega
  rw [h1] at h
  rw [h, neg_neg]

/-- **Bessel Parity Involution (`J_{-k} = (-1)^k J_k`, `BOO` §2.2):**
Whenever `J` satisfies `IsDiscreteBesselSeq z J`, its parity-reflected sequence
`k ↦ (-1)^k J(-k)` satisfies the exact same three-term recurrence `IsDiscreteBesselSeq z`. -/
theorem isDiscreteBesselSeq_parityDual {R : Type*} [CommRing R] {z : R} {J : ℤ → R}
    (hJ : IsDiscreteBesselSeq z J) :
    IsDiscreteBesselSeq z (fun k => intParitySign k * J (-k)) := by
  intro k
  dsimp only
  have hk := hJ (-k)
  have h1 : -(k - 1) = -k + 1 := by omega
  have h2 : -(k + 1) = -k - 1 := by omega
  rw [h1, h2, intParitySign_sub_one, intParitySign_add_one]
  push_cast at hk
  linear_combination -(intParitySign k : R) * hk

/-- Denominator-free `M`-term Hankel-Gram discrete Bessel kernel (`BOO` Proposition 2.9):
`J_M(x, y) = ∑_{s = 1}^M J_{x + s} J_{y + s}`. -/
def besselGramKernel {R : Type*} [CommRing R] (J : ℤ → R) (M : ℕ) (x y : ℤ) : R :=
  ∑ s ∈ Finset.Icc 1 M, J (x + (s : ℤ)) * J (y + (s : ℤ))

/-- Christoffel–Darboux numerator `z * (J_x J_{y + 1} - J_{x + 1} J_y)` (`BOO` Theorem 1b). -/
def besselCDNum {R : Type*} [CommRing R] (z : R) (J : ℤ → R) (x y : ℤ) : R :=
  z * (J x * J (y + 1) - J (x + 1) * J y)

/-- Symmetry `besselGramKernel J M x y = besselGramKernel J M y x`. -/
theorem besselGramKernel_symm {R : Type*} [CommRing R] (J : ℤ → R) (M : ℕ) (x y : ℤ) :
    besselGramKernel J M x y = besselGramKernel J M y x :=
  Finset.sum_congr rfl fun _ _ => mul_comm _ _

/-- **Tracy–Widom First-Difference Identity (`BOO` eq. (2.16)):**
`J_M(x + 1, y + 1) - J_M(x, y) = J_{x + M + 1} J_{y + M + 1} - J_{x + 1} J_{y + 1}`. -/
theorem besselGramKernel_shift_diff {R : Type*} [CommRing R] (J : ℤ → R) (M : ℕ) (x y : ℤ) :
    besselGramKernel J M (x + 1) (y + 1) - besselGramKernel J M x y =
      if M = 0 then 0
      else J (x + (M : ℤ) + 1) * J (y + (M : ℤ) + 1) - J (x + 1) * J (y + 1) := by
  induction M with
  | zero =>
    simp [besselGramKernel]
  | succ m ih =>
    simp only [Nat.succ_ne_zero, ite_false]
    have hIcc : Finset.Icc 1 (m + 1) = insert (m + 1) (Finset.Icc 1 m) := by
      ext s
      simp only [Finset.mem_Icc, Finset.mem_insert]
      omega
    have hnot : m + 1 ∉ Finset.Icc 1 m := by simp
    unfold besselGramKernel at ih ⊢
    rw [hIcc, Finset.sum_insert hnot, Finset.sum_insert hnot]
    rcases Nat.eq_zero_or_pos m with rfl | hm
    · simp
    · simp only [Nat.pos_iff_ne_zero.mp hm, ite_false] at ih
      have hx1 : x + 1 + ((m + 1 : ℕ) : ℤ) = x + (m + 1 : ℕ) + 1 := by push_cast; ring
      have hy1 : y + 1 + ((m + 1 : ℕ) : ℤ) = y + (m + 1 : ℕ) + 1 := by push_cast; ring
      have hx0 : x + ((m + 1 : ℕ) : ℤ) = x + (m : ℤ) + 1 := by push_cast; ring
      have hy0 : y + ((m + 1 : ℕ) : ℤ) = y + (m : ℤ) + 1 := by push_cast; ring
      rw [hx1, hy1, hx0, hy0]
      linear_combination ih

/-- Sum-of-squares Gram factorization of `besselGramKernel` (`BOO` Corollary 2.10):
`∑_{x, y ∈ S} c_x c_y J_M(x, y) = ∑_{s = 1}^M (∑_{x ∈ S} c_x J_{x + s})²`. -/
theorem besselGramKernel_quadForm_eq_sum_sq {R : Type*} [CommRing R] (J : ℤ → R) (M : ℕ)
    (S : Finset ℤ) (c : ℤ → R) :
    ∑ x ∈ S, ∑ y ∈ S, c x * c y * besselGramKernel J M x y =
      ∑ s ∈ Finset.Icc 1 M, (∑ x ∈ S, c x * J (x + (s : ℤ))) ^ 2 := by
  unfold besselGramKernel
  have h1 :
      ∑ x ∈ S, ∑ y ∈ S, c x * c y * (∑ s ∈ Finset.Icc 1 M, J (x + (s : ℤ)) * J (y + (s : ℤ))) =
        ∑ x ∈ S, ∑ s ∈ Finset.Icc 1 M, ∑ y ∈ S, c x * c y * (J (x + (s : ℤ)) * J (y + (s : ℤ))) := by
    refine Finset.sum_congr rfl fun x _ => ?_
    trans (∑ y ∈ S, ∑ s ∈ Finset.Icc 1 M, c x * c y * (J (x + (s : ℤ)) * J (y + (s : ℤ))))
    · exact Finset.sum_congr rfl fun y _ => Finset.mul_sum _ _ _
    · exact Finset.sum_comm
  rw [h1, Finset.sum_comm]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [sq, Finset.sum_mul]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun y _ => by ring

/-- Positive semidefiniteness of `besselGramKernel` over any strict ordered ring (`BOO` Cor. 2.10). -/
theorem besselGramKernel_psd {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (J : ℤ → R) (M : ℕ) (S : Finset ℤ) (c : ℤ → R) :
    0 ≤ ∑ x ∈ S, ∑ y ∈ S, c x * c y * besselGramKernel J M x y := by
  rw [besselGramKernel_quadForm_eq_sum_sq]
  exact Finset.sum_nonneg fun _ _ => sq_nonneg _

/-- Single-step Christoffel–Darboux identity from `IsDiscreteBesselSeq z J`:
`((x : R) - (y : R)) * J(x + 1) * J(y + 1) = besselCDNum z J x y - besselCDNum z J (x + 1) (y + 1)`. -/
theorem bessel_christoffel_darboux_step {R : Type*} [CommRing R] {z : R} {J : ℤ → R}
    (hJ : IsDiscreteBesselSeq z J) (x y : ℤ) :
    ((x : R) - (y : R)) * (J (x + 1) * J (y + 1)) =
      besselCDNum z J x y - besselCDNum z J (x + 1) (y + 1) := by
  have hx := hJ (x + 1)
  have hy := hJ (y + 1)
  have hx_sub : x + 1 - 1 = x := by omega
  have hy_sub : y + 1 - 1 = y := by omega
  rw [hx_sub] at hx
  rw [hy_sub] at hy
  push_cast at hx hy
  unfold besselCDNum
  linear_combination J (y + 1) * hx - J (x + 1) * hy

/-- **Exact Division-Free Discrete Bessel Christoffel–Darboux Telescoping Theorem (`[CommRing R]`):**
For any `J` satisfying `IsDiscreteBesselSeq z J` and every `M : ℕ`, `x, y : ℤ`,
`((x : R) - (y : R)) * ∑_{s = 1}^M J_{x + s} J_{y + s} = z(J_x J_{y + 1} - J_{x + 1} J_y) - z(J_{x + M} J_{y + M + 1} - J_{x + M + 1} J_{y + M})`. -/
theorem bessel_christoffel_darboux_telescope {R : Type*} [CommRing R] {z : R} {J : ℤ → R}
    (hJ : IsDiscreteBesselSeq z J) (M : ℕ) (x y : ℤ) :
    ((x : R) - (y : R)) * besselGramKernel J M x y =
      besselCDNum z J x y - besselCDNum z J (x + (M : ℤ)) (y + (M : ℤ)) := by
  induction M with
  | zero =>
    simp [besselGramKernel]
  | succ m ih =>
    have hIcc : Finset.Icc 1 (m + 1) = insert (m + 1) (Finset.Icc 1 m) := by
      ext s
      simp only [Finset.mem_Icc, Finset.mem_insert]
      omega
    have hnot : m + 1 ∉ Finset.Icc 1 m := by simp
    unfold besselGramKernel at ih ⊢
    rw [hIcc, Finset.sum_insert hnot, mul_add, ih]
    have hstep := bessel_christoffel_darboux_step hJ (x + (m : ℤ)) (y + (m : ℤ))
    have hdiff : ((x + (m : ℤ) : ℤ) : R) - ((y + (m : ℤ) : ℤ) : R) = (x : R) - (y : R) := by
      push_cast; ring
    have hx1 : x + (m : ℤ) + 1 = x + ((m + 1 : ℕ) : ℤ) := by push_cast; ring
    have hy1 : y + (m : ℤ) + 1 = y + ((m + 1 : ℕ) : ℤ) := by push_cast; ring
    rw [hdiff, hx1, hy1] at hstep
    linear_combination hstep

/-- Vanishing-tail Christoffel–Darboux identity: when `J(x + M) = 0` and `J(x + M + 1) = 0`,
`((x : R) - (y : R)) * besselGramKernel J M x y = z * (J_x J_{y + 1} - J_{x + 1} J_y)` (`BOO` Thm. 1b
& Prop. 2.9 without division or analytic limits). -/
theorem bessel_christoffel_darboux_of_support {R : Type*} [CommRing R] {z : R} {J : ℤ → R}
    (hJ : IsDiscreteBesselSeq z J) (M : ℕ) (x y : ℤ)
    (hxM : J (x + (M : ℤ)) = 0) (hxM1 : J (x + (M : ℤ) + 1) = 0) :
    ((x : R) - (y : R)) * besselGramKernel J M x y =
      z * (J x * J (y + 1) - J (x + 1) * J y) := by
  rw [bessel_christoffel_darboux_telescope hJ M x y]
  unfold besselCDNum
  rw [hxM, hxM1]
  ring

end DiscreteBesselKernel

/-! ## Section 3: Linear-Response Conditioning, Exact Depoissonization, & Obstruction (`qou-g0n2`) -/

section DepoissonizationAndObstruction

/-- Division-free linear-response (Gaussian Schur-complement) conditioned covariance over
`[CommRing R]`: `covLR C L A B := C(L, L) * C(A, B) - C(A, L) * C(B, L)`. -/
def covLR {R β : Type*} [CommRing R] (C : β → β → R) (L A B : β) : R :=
  C L L * C A B - C A L * C B L

/-- Symmetry of `covLR` whenever `C` is symmetric. -/
theorem covLR_symm {R β : Type*} [CommRing R] (C : β → β → R)
    (hsym : ∀ X Y, C X Y = C Y X) (L A B : β) :
    covLR C L A B = covLR C L B A := by
  unfold covLR
  rw [hsym A B]
  ring

/-- **Orthogonal Zero-Mode Projection (`covLR C L L B = 0`):**
Conditioning on `L` projects `L` out identically in the left slot when `C` is symmetric. -/
theorem covLR_proj_left_zero {R β : Type*} [CommRing R] (C : β → β → R)
    (hsym : ∀ X Y, C X Y = C Y X) (L B : β) :
    covLR C L L B = 0 := by
  unfold covLR
  rw [hsym L B]
  ring

/-- Orthogonal zero-mode projection in the right slot when `C` is symmetric. -/
theorem covLR_proj_right_zero {R β : Type*} [CommRing R] (C : β → β → R)
    (hsym : ∀ X Y, C X Y = C Y X) (L A : β) :
    covLR C L A L = 0 := by
  rw [covLR_symm C hsym, covLR_proj_left_zero C hsym]

/-- **Restoration of the Zero-Sum Law under Linear-Response Conditioning (`∑_v covLR = 0`):**
Whenever `C` is symmetric and `∑_{v=1}^n C(N_v, X) = C(L, X)` (reflecting `|λ| = ∑_{v ≥ 1} N_v`),
linear-response conditioning restores `∑_{v=1}^n covLR C L (N_v) B = 0` even when `C(L, B) ≠ 0`. -/
theorem sum_covLR_eq_zero {R β : Type*} [CommRing R] (C : β → β → R)
    (hsym : ∀ X Y, C X Y = C Y X) (L B : β)
    (N : ℕ → β) (n : ℕ)
    (hsumB : ∑ v ∈ Finset.Icc 1 n, C (N v) B = C L B)
    (hsumL : ∑ v ∈ Finset.Icc 1 n, C (N v) L = C L L) :
    ∑ v ∈ Finset.Icc 1 n, covLR C L (N v) B = 0 := by
  have hexp :
      ∑ v ∈ Finset.Icc 1 n, covLR C L (N v) B =
        C L L * (∑ v ∈ Finset.Icc 1 n, C (N v) B) -
          (∑ v ∈ Finset.Icc 1 n, C (N v) L) * C B L := by
    unfold covLR
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.sum_mul]
  rw [hexp, hsumB, hsumL, hsym B L]
  ring

/-- **Lagrange Schur-Complement Reduction on `covW` (`[CommRing R]`):**
`covW S w L L * covLR (covW S w) L A A = covW S w (C_{LL} A - C_{AL} L) (C_{LL} A - C_{AL} L)`. -/
theorem covW_mul_covLR_self_eq_covW {R Λ : Type*} [CommRing R] (S : Finset Λ) (w L A : Λ → R) :
    covW S w L L * covLR (covW S w) L A A =
      covW S w (fun x => covW S w L L * A x - covW S w A L * L x)
        (fun x => covW S w L L * A x - covW S w A L * L x) := by
  set cL : R := covW S w L L
  set cAL : R := covW S w A L
  set mCAL : R := -cAL
  have hZ :
      (fun x => cL * A x - cAL * L x) = (fun x => cL * A x + mCAL * L x) :=
    funext fun _ => by simp [mCAL]; ring
  rw [hZ, covW_add_left, covW_add_right, covW_add_right,
    covW_smul_left, covW_smul_left, covW_smul_left, covW_smul_left,
    covW_comm S w A (fun x => cL * A x), covW_smul_left,
    covW_comm S w A (fun x => mCAL * L x), covW_smul_left,
    covW_comm S w L (fun x => cL * A x), covW_smul_left,
    covW_comm S w L (fun x => mCAL * L x), covW_smul_left,
    covW_comm S w L A]
  unfold covLR
  dsimp only [cL, cAL, mCAL]
  ring

/-- Cauchy–Schwarz non-negativity `0 ≤ covLR (covW S w) L A A` over any strict ordered ring when
`0 ≤ w` on `S` and `0 < covW S w L L`. -/
theorem covLR_covW_self_nonneg {R Λ : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (S : Finset Λ) (w L A : Λ → R) (hw : ∀ x ∈ S, 0 ≤ w x) (hL : 0 < covW S w L L) :
    0 ≤ covLR (covW S w) L A A := by
  have hprod : 0 ≤ covW S w L L * covLR (covW S w) L A A := by
    rw [covW_mul_covLR_self_eq_covW]
    exact covW_self_nonneg S w _ hw
  by_contra hneg
  have hlt : covLR (covW S w) L A A < 0 := lt_of_not_ge hneg
  exact not_lt.mpr hprod (mul_neg_of_pos_of_neg hL hlt)

/-- **Quadratic Size-Fluctuation Obstruction to Linear-Response Conditioning (`qou-g0n2` 1b):**
On `covW S w`, replacing `ω₃` by `H(x) = c₀ * ω₃(x) + c₂ * L(x)² + c₁ * L(x) + c_const`
(for example `2 ∑ h² = 2 ω₃ + 3 |λ|² - |λ|`) annihilates the linear drift `c₁ * L` and constant
`c_const`, but leaves the **uncancelled quadratic size-fluctuation bias**
`c₂ * covLR (covW S w) L A (L²)`:
`covLR (covW S w) L A H = c₀ * covLR (covW S w) L A ω₃ + c₂ * covLR (covW S w) L A (fun x => L x ^ 2)`. -/
theorem covLR_quadratic_size_obstruction {R Λ : Type*} [CommRing R]
    (S : Finset Λ) (w L A ω₃ : Λ → R) (c₀ c₂ c₁ c_const : R) :
    covLR (covW S w) L A (fun x => c₀ * ω₃ x + c₂ * L x ^ 2 + c₁ * L x + c_const) =
      c₀ * covLR (covW S w) L A ω₃ + c₂ * covLR (covW S w) L A (fun x => L x ^ 2) := by
  have hshift :
      covW S w A (fun x => c₀ * ω₃ x + c₂ * L x ^ 2 + c₁ * L x + c_const) =
        c₀ * covW S w A ω₃ + c₂ * covW S w A (fun x => L x ^ 2) + c₁ * covW S w A L := by
    rw [covW_add_const_right S w A (fun x => c₀ * ω₃ x + c₂ * L x ^ 2 + c₁ * L x) _ c_const
      (fun _ _ => rfl)]
    have hsplit :
        (fun x => c₀ * ω₃ x + c₂ * L x ^ 2 + c₁ * L x) =
          (fun x => (c₀ * ω₃ x + c₂ * L x ^ 2) + c₁ * L x) := funext fun _ => rfl
    rw [hsplit, covW_add_right, covW_add_right,
      covW_comm S w A (fun x => c₀ * ω₃ x), covW_smul_left, covW_comm S w ω₃ A,
      covW_comm S w A (fun x => c₂ * L x ^ 2), covW_smul_left, covW_comm S w _ A,
      covW_comm S w A (fun x => c₁ * L x), covW_smul_left, covW_comm S w L A]
  have hshiftL :
      covW S w L (fun x => c₀ * ω₃ x + c₂ * L x ^ 2 + c₁ * L x + c_const) =
        c₀ * covW S w L ω₃ + c₂ * covW S w L (fun x => L x ^ 2) + c₁ * covW S w L L := by
    rw [covW_add_const_right S w L (fun x => c₀ * ω₃ x + c₂ * L x ^ 2 + c₁ * L x) _ c_const
      (fun _ _ => rfl)]
    have hsplit :
        (fun x => c₀ * ω₃ x + c₂ * L x ^ 2 + c₁ * L x) =
          (fun x => (c₀ * ω₃ x + c₂ * L x ^ 2) + c₁ * L x) := funext fun _ => rfl
    rw [hsplit, covW_add_right, covW_add_right,
      covW_comm S w L (fun x => c₀ * ω₃ x), covW_smul_left, covW_comm S w ω₃ L,
      covW_comm S w L (fun x => c₂ * L x ^ 2), covW_smul_left, covW_comm S w _ L,
      covW_comm S w L (fun x => c₁ * L x), covW_smul_left]
  unfold covLR
  rw [covW_comm S w (fun x => c₀ * ω₃ x + c₂ * L x ^ 2 + c₁ * L x + c_const) L, hshift, hshiftL]
  rw [covW_comm S w L ω₃, covW_comm S w L (fun x => L x ^ 2)]
  ring

/-- **Coefficient-Level Poissonization Transform (`BOO` §1.5 eq. (1.8)):**
`poissCoeff b n = ∑_{k=0}^n (-1)^{n - k} C(n, k) b_k = n! [θ^n] (e^{-θ} ∑_{k ≥ 0} b_k θ^k / k!)`
defined division-free over **every `[CommRing R]`**. -/
def poissCoeff {R : Type*} [CommRing R] (b : ℕ → R) (n : ℕ) : R :=
  ∑ k ∈ Finset.range (n + 1), (-1 : R) ^ (n - k) * (Nat.choose n k : R) * b k

/-- **Exact Cauchy Depoissonization Transform (`BOO` §1.5 eq. (1.10)):**
`depoissCoeff p n = ∑_{m=0}^n C(n, m) p_m = n! [θ^n] (e^{+θ} ∑_{m ≥ 0} p_m θ^m / m!)`
defined division-free over **every `[CommRing R]`**. -/
def depoissCoeff {R : Type*} [CommRing R] (p : ℕ → R) (n : ℕ) : R :=
  ∑ m ∈ Finset.range (n + 1), (Nat.choose n m : R) * p m

/-- Alternating binomial orthogonality `∑_{j=0}^d (-1)^j C(d, j) = δ_{d, 0}` over `[CommRing R]`. -/
private lemma alternating_choose_sum {R : Type*} [CommRing R] (d : ℕ) :
    ∑ j ∈ Finset.range (d + 1), (-1 : R) ^ j * (Nat.choose d j : R) =
      if d = 0 then 1 else 0 := by
  rcases Nat.eq_zero_or_pos d with rfl | hd
  · simp
  · simp only [Nat.pos_iff_ne_zero.mp hd, ite_false]
    have h0 : (0 : R) = (-1 : R) + 1 := by ring
    have hpow : (0 : R) ^ d = ((-1 : R) + 1) ^ d := by rw [← h0]
    rw [zero_pow (Nat.pos_iff_ne_zero.mp hd), add_pow] at hpow
    rw [hpow]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp [mul_comm]

/-- Reflected alternating binomial orthogonality `∑_{j=0}^d (-1)^{d - j} C(d, j) = δ_{d, 0}`. -/
private lemma alternating_choose_sum_rev {R : Type*} [CommRing R] (d : ℕ) :
    ∑ j ∈ Finset.range (d + 1), (-1 : R) ^ (d - j) * (Nat.choose d j : R) =
      if d = 0 then 1 else 0 := by
  rcases Nat.eq_zero_or_pos d with rfl | hd
  · simp
  · simp only [Nat.pos_iff_ne_zero.mp hd, ite_false]
    have h0 : (0 : R) = (1 : R) + (-1) := by ring
    have hpow : (0 : R) ^ d = ((1 : R) + (-1)) ^ d := by rw [← h0]
    rw [zero_pow (Nat.pos_iff_ne_zero.mp hd), add_pow] at hpow
    rw [hpow]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp [mul_comm]

/-- **Exact Cauchy Depoissonization Inversion (`depoissCoeff (poissCoeff b) n = b n`):**
Over **every** commutative ring `R`, `depoissCoeff` is the exact left inverse of `poissCoeff`. -/
theorem depoissCoeff_poissCoeff {R : Type*} [CommRing R] (b : ℕ → R) (n : ℕ) :
    depoissCoeff (poissCoeff b) n = b n := by
  unfold depoissCoeff poissCoeff
  have hexp :
      ∑ m ∈ Finset.range (n + 1),
          (Nat.choose n m : R) *
            ∑ k ∈ Finset.range (m + 1), (-1 : R) ^ (m - k) * (Nat.choose m k : R) * b k =
        ∑ k ∈ Finset.range (n + 1),
          (Nat.choose n k : R) * b k *
            ∑ j ∈ Finset.range (n - k + 1), (-1 : R) ^ j * (Nat.choose (n - k) j : R) := by
    have h1 :
        ∑ m ∈ Finset.range (n + 1),
            (Nat.choose n m : R) *
              ∑ k ∈ Finset.range (m + 1), (-1 : R) ^ (m - k) * (Nat.choose m k : R) * b k =
          ∑ m ∈ Finset.range (n + 1),
            ∑ k ∈ Finset.range (m + 1),
              (Nat.choose n m : R) * ((-1 : R) ^ (m - k) * (Nat.choose m k : R) * b k) :=
      Finset.sum_congr rfl fun m _ => Finset.mul_sum _ _ _
    have h2 :
        ∑ k ∈ Finset.range (n + 1),
            (Nat.choose n k : R) * b k *
              ∑ j ∈ Finset.range (n - k + 1), (-1 : R) ^ j * (Nat.choose (n - k) j : R) =
          ∑ k ∈ Finset.range (n + 1),
            ∑ j ∈ Finset.range (n - k + 1),
              (Nat.choose n k : R) * b k * ((-1 : R) ^ j * (Nat.choose (n - k) j : R)) :=
      Finset.sum_congr rfl fun k _ => Finset.mul_sum _ _ _
    rw [h1, h2, Finset.sum_sigma', Finset.sum_sigma']
    refine Finset.sum_bij (fun p _ => ⟨p.2, p.1 - p.2⟩) ?_ ?_ ?_ ?_
    · intro ⟨m, k⟩ hp
      simp only [Finset.mem_sigma, Finset.mem_range] at hp ⊢
      omega
    · intro ⟨m₁, k₁⟩ hp₁ ⟨m₂, k₂⟩ hp₂ heq
      simp only [Finset.mem_sigma, Finset.mem_range] at hp₁ hp₂
      simp only [Sigma.mk.inj_iff, heq_eq_eq] at heq
      rcases heq with ⟨rfl, hsub⟩
      ext
      · dsimp only; omega
      · rfl
    · intro ⟨k, j⟩ hp
      simp only [Finset.mem_sigma, Finset.mem_range] at hp
      refine ⟨⟨k + j, k⟩, Finset.mem_sigma.mpr ⟨Finset.mem_range.mpr (by dsimp only; omega),
        Finset.mem_range.mpr (by dsimp only; omega)⟩, ?_⟩
      simp
    · intro ⟨m, k⟩ hp
      simp only [Finset.mem_sigma, Finset.mem_range] at hp
      have hkm : k ≤ m := by omega
      have hmn : m ≤ n := by omega
      have hch := congrArg (Nat.cast : ℕ → R) (Nat.choose_mul hmn hkm)
      push_cast at hch
      dsimp only
      linear_combination ((-1 : R) ^ (m - k) * b k) * hch
  rw [hexp]
  have hcollapse :
      ∀ k ∈ Finset.range (n + 1),
        (Nat.choose n k : R) * b k *
            (∑ j ∈ Finset.range (n - k + 1), (-1 : R) ^ j * (Nat.choose (n - k) j : R)) =
          if k = n then b n else 0 := by
    intro k hk
    have hkn : k ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
    rw [alternating_choose_sum]
    by_cases heq : k = n
    · subst heq; simp
    · have hne : n - k ≠ 0 := by omega
      simp [heq, hne]
  rw [Finset.sum_congr rfl hcollapse]
  simp

/-- **Exact Dual Inversion (`poissCoeff (depoissCoeff p) n = p n`):**
Over **every** commutative ring `R`, `depoissCoeff` is also the exact right inverse of `poissCoeff`. -/
theorem poissCoeff_depoissCoeff {R : Type*} [CommRing R] (p : ℕ → R) (n : ℕ) :
    poissCoeff (depoissCoeff p) n = p n := by
  unfold poissCoeff depoissCoeff
  have hexp :
      ∑ k ∈ Finset.range (n + 1),
          (-1 : R) ^ (n - k) * (Nat.choose n k : R) *
            ∑ m ∈ Finset.range (k + 1), (Nat.choose k m : R) * p m =
        ∑ m ∈ Finset.range (n + 1),
          (Nat.choose n m : R) * p m *
            ∑ j ∈ Finset.range (n - m + 1),
              (-1 : R) ^ (n - m - j) * (Nat.choose (n - m) j : R) := by
    have h1 :
        ∑ k ∈ Finset.range (n + 1),
            (-1 : R) ^ (n - k) * (Nat.choose n k : R) *
              ∑ m ∈ Finset.range (k + 1), (Nat.choose k m : R) * p m =
          ∑ k ∈ Finset.range (n + 1),
            ∑ m ∈ Finset.range (k + 1),
              (-1 : R) ^ (n - k) * (Nat.choose n k : R) * ((Nat.choose k m : R) * p m) :=
      Finset.sum_congr rfl fun k _ => Finset.mul_sum _ _ _
    have h2 :
        ∑ m ∈ Finset.range (n + 1),
            (Nat.choose n m : R) * p m *
              ∑ j ∈ Finset.range (n - m + 1),
                (-1 : R) ^ (n - m - j) * (Nat.choose (n - m) j : R) =
          ∑ m ∈ Finset.range (n + 1),
            ∑ j ∈ Finset.range (n - m + 1),
              (Nat.choose n m : R) * p m *
                ((-1 : R) ^ (n - m - j) * (Nat.choose (n - m) j : R)) :=
      Finset.sum_congr rfl fun m _ => Finset.mul_sum _ _ _
    rw [h1, h2, Finset.sum_sigma', Finset.sum_sigma']
    refine Finset.sum_bij (fun q _ => ⟨q.2, q.1 - q.2⟩) ?_ ?_ ?_ ?_
    · intro ⟨k, m⟩ hq
      simp only [Finset.mem_sigma, Finset.mem_range] at hq ⊢
      omega
    · intro ⟨k₁, m₁⟩ hq₁ ⟨k₂, m₂⟩ hq₂ heq
      simp only [Finset.mem_sigma, Finset.mem_range] at hq₁ hq₂
      simp only [Sigma.mk.inj_iff, heq_eq_eq] at heq
      rcases heq with ⟨rfl, hsub⟩
      ext
      · dsimp only; omega
      · rfl
    · intro ⟨m, j⟩ hq
      simp only [Finset.mem_sigma, Finset.mem_range] at hq
      refine ⟨⟨m + j, m⟩, Finset.mem_sigma.mpr ⟨Finset.mem_range.mpr (by dsimp only; omega),
        Finset.mem_range.mpr (by dsimp only; omega)⟩, ?_⟩
      simp
    · intro ⟨k, m⟩ hq
      simp only [Finset.mem_sigma, Finset.mem_range] at hq
      have hmk : m ≤ k := by omega
      have hkn : k ≤ n := by omega
      have hsub : n - m - (k - m) = n - k := by omega
      have hch := congrArg (Nat.cast : ℕ → R) (Nat.choose_mul hkn hmk)
      push_cast at hch
      dsimp only
      rw [hsub]
      linear_combination ((-1 : R) ^ (n - k) * p m) * hch
  rw [hexp]
  have hcollapse :
      ∀ m ∈ Finset.range (n + 1),
        (Nat.choose n m : R) * p m *
            (∑ j ∈ Finset.range (n - m + 1),
              (-1 : R) ^ (n - m - j) * (Nat.choose (n - m) j : R)) =
          if m = n then p n else 0 := by
    intro m hm
    have hmn : m ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hm)
    rw [alternating_choose_sum_rev]
    by_cases heq : m = n
    · subst heq; simp
    · have hne : n - m ≠ 0 := by omega
      simp [heq, hne]
  rw [Finset.sum_congr rfl hcollapse]
  simp

/-- Constant normalization `poissCoeff (fun _ => c) n = if n = 0 then c else 0`
(reflecting `e^{-θ} ∑_{k ≥ 0} c θ^k / k! = c`, i.e. probability normalization of `M^θ`). -/
theorem poissCoeff_const {R : Type*} [CommRing R] (c : R) (n : ℕ) :
    poissCoeff (fun _ => c) n = if n = 0 then c else 0 := by
  unfold poissCoeff
  have h :
      ∑ k ∈ Finset.range (n + 1), (-1 : R) ^ (n - k) * (Nat.choose n k : R) * c =
        (∑ k ∈ Finset.range (n + 1), (-1 : R) ^ (n - k) * (Nat.choose n k : R)) * c := by
    rw [Finset.sum_mul]
  rw [h, alternating_choose_sum_rev]
  by_cases hn : n = 0 <;> simp [hn]

/-- **Charlier / Falling-Factorial Basis Dictionary (`poissCoeff (k ↦ C(k, r)) n = δ_{n, r}`):**
Under Poissonization `e^{-θ} ∑_{k ≥ 0} C(k, r) θ^k / k! = θ^r / r!`, the `r`-th scaled Taylor
monomial `θ^r / r!` corresponds to the falling-factorial binomial polynomial `C(n, r)` rather
than `n^r / r!` (explaining why `θ²` depoissonizes to `n(n - 1) = n² - n` rather than `n²`). -/
theorem poissCoeff_choose_eq_ite {R : Type*} [CommRing R] (r n : ℕ) :
    poissCoeff (fun k => (Nat.choose k r : R)) n = if n = r then 1 else 0 := by
  let delta : ℕ → R := fun m => if m = r then 1 else 0
  have hdep : ∀ k, depoissCoeff delta k = (Nat.choose k r : R) := by
    intro k
    unfold depoissCoeff delta
    by_cases hrk : r ≤ k
    · have hmem : r ∈ Finset.range (k + 1) := Finset.mem_range.mpr (by omega)
      rw [← Finset.add_sum_erase _ _ hmem]
      have hzero : ∑ m ∈ (Finset.range (k + 1)).erase r,
          (Nat.choose k m : R) * (if m = r then 1 else 0) = 0 :=
        Finset.sum_eq_zero fun m hm => by simp [Finset.ne_of_mem_erase hm]
      rw [hzero]
      simp
    · rw [Nat.choose_eq_zero_of_lt (by omega : k < r), Nat.cast_zero]
      refine Finset.sum_eq_zero fun m hm => ?_
      have hne : m ≠ r := by
        have hlt := Finset.mem_range.mp hm
        omega
      simp [hne]
  have hfun : (fun k => (Nat.choose k r : R)) = depoissCoeff delta := funext fun k => (hdep k).symm
  rw [hfun, poissCoeff_depoissCoeff]

/-- **Zero-Mean `ω₃` Poissonization-Depoissonization Bridge (`qou-g0n2` Deliverable 2):**
Because `E_{Planch_k}[ω₃] = 0` for every `k ≥ 0`, its Poissonized expectation vanishes identically
(`poissCoeff E_ω m = 0`), and `depoissCoeff` applied to the Poissonized cross-moment coefficients
`poissCoeff (ν_v) m` recovers the exact fixed-`n` Plancherel covariance `ν_v(n)` and its `∑_{v=1}^n = 0`
law for every `n`. -/
theorem depoiss_recovers_exact_nu_and_zero_sum {R : Type*} [CommRing R]
    (E_ω : ℕ → R) (ν : ℕ → ℕ → R) (n : ℕ)
    (hω_zero : ∀ k, E_ω k = 0)
    (hnu_sum : ∑ v ∈ Finset.Icc 1 n, ν v n = 0) :
    poissCoeff E_ω n = 0 ∧
      (∀ v, depoissCoeff (poissCoeff (ν v)) n = ν v n) ∧
      ∑ v ∈ Finset.Icc 1 n, depoissCoeff (poissCoeff (ν v)) n = 0 := by
  refine ⟨?_, fun v => depoissCoeff_poissCoeff (ν v) n, ?_⟩
  · unfold poissCoeff
    exact Finset.sum_eq_zero fun k _ => by simp [hω_zero k]
  · simp_rw [depoissCoeff_poissCoeff]
    exact hnu_sum

/-! ### Explicit `n = 4` Plancherel Certificate (`5` Partitions of `4`, `0 native_decide`) -/

/-- Exact scaled `S_4` Plancherel hook-covariance vector `ν_v(4)` (`576 * Cov_{Planch_4}(N_v, ω₃)`,
where `576 = (4!)²` and `Cov_{Planch_4}(N_v, ω₃) = (0, -2/3, 0, +2/3)`) across the 5 partitions
`(4), (3,1), (2,2), (2,1,1), (1^4)` with Plancherel weights `(1, 9, 4, 9, 1)` (`∑ w = 24`) and
`ω₃ = (8, 0, -4, 0, 8)`. -/
def nuPlanch4Scaled : ℕ → ℤ
  | 1 => 0
  | 2 => -384
  | 3 => 0
  | 4 => 384
  | _ => 0

/-- Exact derivation of `nuPlanch4Scaled`, `E_{Planch_4}[ω₃] = 0`, `∑_{v=1}^4 ν_v(4) = 0`,
`(nuQuotientPoly 4 nuPlanch4Scaled).eval x = 384 * x * (1 + x)`, and strict negativity
`(nuPoly 4 nuPlanch4Scaled).eval x < 0` on `x ∈ (0, 1)` over `ℚ`. -/
theorem plancherel_n4_nu_and_poly_neg :
    -- 1. Plancherel weight sum `1 + 9 + 4 + 9 + 1 = 24 = 4!` and `E_4[ω₃] = 0`:
    ((1 : ℤ) + 9 + 4 + 9 + 1 = 24 ∧
      (1 : ℤ) * 8 + 9 * 0 + 4 * (-4) + 9 * 0 + 1 * 8 = 0) ∧
    -- 2. Exact scaled `covW` for `v = 1, 2, 3, 4` equals `(0, -384, 0, 384)`:
    (24 * ((1 : ℤ) * 1 * 8 + 9 * 2 * 0 + 4 * 1 * (-4) + 9 * 2 * 0 + 1 * 1 * 8) =
        nuPlanch4Scaled 1 ∧
      24 * ((1 : ℤ) * 1 * 8 + 9 * 1 * 0 + 4 * 2 * (-4) + 9 * 1 * 0 + 1 * 1 * 8) =
        nuPlanch4Scaled 2 ∧
      24 * ((1 : ℤ) * 1 * 8 + 9 * 0 * 0 + 4 * 1 * (-4) + 9 * 0 * 0 + 1 * 1 * 8) =
        nuPlanch4Scaled 3 ∧
      24 * ((1 : ℤ) * 1 * 8 + 9 * 1 * 0 + 4 * 0 * (-4) + 9 * 1 * 0 + 1 * 1 * 8) =
        nuPlanch4Scaled 4) ∧
    -- 3. Zeroth moment `∑_{v=1}^4 ν_v(4) = 0` and quotient polynomial `384 * x * (1 + x)`:
    (∑ v ∈ Finset.Icc 1 4, nuPlanch4Scaled v = 0 ∧
      ∀ x : ℚ, (nuQuotientPoly 4 (fun v => (nuPlanch4Scaled v : ℚ))).eval x =
        384 * x * (1 + x)) ∧
    -- 4. Strict negativity `P_4(x) < 0` for all `x ∈ (0, 1)` in `ℚ`:
    (∀ x : ℚ, 0 < x → x < 1 →
      (nuPoly 4 (fun v => (nuPlanch4Scaled v : ℚ))).eval x < 0) := by
  have hsum_int : ∑ v ∈ Finset.Icc 1 4, nuPlanch4Scaled v = 0 := by
    have hIcc : Finset.Icc 1 4 = ({1, 2, 3, 4} : Finset ℕ) := by decide
    rw [hIcc]
    simp [nuPlanch4Scaled]
  have hsum_rat : ∑ v ∈ Finset.Icc 1 4, (nuPlanch4Scaled v : ℚ) = 0 := by
    exact_mod_cast hsum_int
  have hquot :
      ∀ x : ℚ, (nuQuotientPoly 4 (fun v => (nuPlanch4Scaled v : ℚ))).eval x =
        384 * x * (1 + x) := by
    intro x
    unfold nuQuotientPoly
    rw [Polynomial.eval_finset_sum]
    have hr : Finset.range (4 - 1) = ({0, 1, 2} : Finset ℕ) := by decide
    have h2 : Finset.Icc (0 + 2) 4 = ({2, 3, 4} : Finset ℕ) := by decide
    have h3 : Finset.Icc (1 + 2) 4 = ({3, 4} : Finset ℕ) := by decide
    rw [hr]
    simp [h2, h3, nuPlanch4Scaled]
    ring
  refine ⟨⟨by norm_num, by norm_num⟩,
    ⟨by simp [nuPlanch4Scaled], by simp [nuPlanch4Scaled],
      by simp [nuPlanch4Scaled], by simp [nuPlanch4Scaled]⟩,
    ⟨hsum_int, hquot⟩, ?_⟩
  intro x hx0 hx1
  refine nuPoly_eval_neg_of_nuQuotientPoly_pos 4 (fun v => (nuPlanch4Scaled v : ℚ)) hsum_rat hx0 hx1 ?_
  rw [hquot x]
  positivity

end DepoissonizationAndObstruction

end HeckeTemperleyLieb.DeterminantalMayaBesselDepoissonization
