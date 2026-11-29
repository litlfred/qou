import BraidKnotOctonion.BringThetaCharacteristicsSymplectic
import QOU.StandardModel.Su2Generators
import Mathlib.Data.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.RingTheory.Ideal.Quotient.Operations

/-!
# Algebraic Symplectic Group `Sp(2g, R)`, Bring's `S₅`-Invariant Newton Ideal, Conductor-50 `15`-Isogeny Diamond (`50E ↔ 50H`), and Constructive `Dic₃` Carrier (`qou-2eum`)

Formalizes the division-free `[CommRing R]` algebraic core of Bean `qou-2eum`, extending and
complementing `BraidKnotOctonion.BringThetaCharacteristicsSymplectic` without archimedean
or `[Field]` assumptions:

1. **Symplectic group `Sp(2g, R)` over arbitrary `[CommRing R]` (`SymplecticGroupMat R g`) &
   genus-`g` theta characteristic bridge (`g = 4`):**
   * Standard `2g × 2g` block symplectic form `symplecticJ R g = [[0, I_g], [-I_g, 0]]` on
     `Fin g ⊕ Fin g` (`symplectic_j_transpose`, `symplectic_j_sq`).
   * Determinant-free, division-free inverse `symplecticInv g M = -J_g * Mᵀ * J_g`
     (`symplectic_inv_mul_self`, `mul_symplectic_inv_self` via `Matrix.mul_eq_one_comm`),
     transpose closure (`is_symplectic_transpose`), and explicit `Group (SymplecticGroupMat R g)`
     instance over **every** `[CommRing R]`.
   * Standard generators over `[CommRing R]`: `symplecticJ`, upper/lower Siegel translations
     (`is_symplectic_siegel_upper`, `is_symplectic_siegel_lower`), and Levi block embeddings
     (`is_symplectic_levi_symplectic`).
   * General genus-`g` theta parity sum `evenThetaCount g + oddThetaCount g = 2 ^ (2 * g)` for all
     `g ≥ 1` (`theta_count_sum_eq_pow_two_mul_genus`) and specialization at `g = 4` (`136 + 120 = 256`)
     plus explicit `8 × 8` symplectic matrix realization `phiSymplecticMat : S₅ → Sp(8, 𝔽₂)` of
     `ThetaSymplectic.rho` (`is_symplectic_phi_symplectic_mat`, `phi_symplectic_mat_mul`).

2. **Bring's curve `S₅`-invariant homogeneous Newton ideal & Bring–Jerrard quintic reduction:**
   * Newton power sums `newtonPow k x = ∑ i : Fin 5, (x i)^k` and elementary symmetric polynomials
     `elemSym1..elemSym5` over `[CommRing R]`, Vieta's quintic identity (`vieta_quintic_expansion`),
     and `S₅`-permutation invariance (`newton_pow_comp_perm`, `elem_sym_comp_perm`).
   * Exact denominator-free Newton–Girard identities `p₁..p₅` over `[CommRing R]`
     (`newton_girard_one`..`newton_girard_five`), equivalence between `e₁ = e₂ = e₃ = 0` and
     `p₁ = p₂ = p₃ = 0` (`bring_elem_sym_imp_newton`, `bring_newton_imp_cleared_elem_sym`,
     `bring_newton_iff_elem_sym_of_is_unit_six`, `bring_newton_iff_elem_sym_int`), and
     **`bring_jerrard_quintic_reduction`** (`∏ (X - xᵢ) = X^5 + e₄ X - e₅` on `e₁ = e₂ = e₃ = 0`).
   * Universal commutative Bring coordinate quotient ring
     `BringQuotientRing R = MvPolynomial (Fin 5) R ⧸ bringHomogeneousIdeal R` equipped with its
     `S₅`-action by ring automorphisms (`bringQuotientPermEquiv`).

3. **Rescoped Conductor-50 `15`-isogeny diamond (`50E ↔ 50H`, `50a` & `50b` twist) over `ℤ` & `[CommRing R]`:**
   * All four globally minimal Weierstrass curves of the `50a` `15`-isogeny square (Braden &
     Disney-Hogg 2024 §2.2; Birch & Kuyk 1975 `50E` / Cremona `50a1` `(1,0,1,-1,-2)` with `j = -25/2`,
     `ec50Tau` `(1,0,1,-76,298)` with `j = -121945/32`, `ec50FifteenTau` `(1,0,1,-126,-552)` with
     `j = -349938025/8`, and `50H` `(1,0,1,549,-2202)` with `j = 46969655/32768`) together with the
     `ℚ(√5)`-quadratic twist curve `ec50b1` `(1,1,1,-3,1)` (`c₄, c₆, Δ` `d = 5` twist law
     `ec50_tau_quadratic_twist_five_ec50b1`).
   * Cleared-denominator Vélu `3`-isogeny and `5`-isogeny Weierstrass syzygies over **arbitrary**
     `[CommRing R]` across all four diamond edges (`velu3_50e_to_15tau_syzygy`,
     `velu5_50e_to_tau_syzygy`, `velu3_tau_to_50h_syzygy`, `velu5_15tau_to_50h_syzygy`), exact
     commutativity of the composed degree-`15` `x`-coordinate rational map `50E → 50H`
     (`isogeny15_diamond_x_commutes`) with degree-`7` kernel factorization
     `(x - 2)(x^2 + x - 1)(x^4 + 2x^3 + 14x^2 + 13x + 11)`, and kernel-certified `#E(𝔽_p)` / Frobenius
     trace equality across `p ∈ {3, 7, 11, 13, 17, 19}` plus Kronecker `χ₅(p)` twist duality
     (`conductor50_frobenius_traces_and_twist`).

4. **Constructive non-vacuous `Dic₃` (`|Dic₃| = 12`) carrier (`dic3Su2Generators`):**
   * Explicit 12-element binary dihedral group `Dic3` (`ZMod 6 × Bool` with `(a, true) * (b, true) =
     (a - b + 3, false)`), `Group Dic3`, `Fintype.card Dic3 = 12`, non-commutativity, nontrivial
     central involution `z = (3, false) ≠ 1`, exact orders `6, 4, 2`, and `QOU.Su2Generators Dic3`.

## Honest Scope & Non-Claims

* Archimedean period matrices `τ = τ_R + i τ_I ∈ 𝔥₄` and transcendental Riemann theta series on
  Siegel upper half-space remain outside this algebraic slice (`Refs: qou-2eum`).
* Over `ℚ`, Birch–Kuyk `50E` and `50H` are `15`-isogenous (`3`-isogeny × `5`-isogeny diamond) within
  conductor-50 isogeny class `50a`, whereas `50b` is the `ℚ(√5)`-quadratic twist isogeny class
  sharing the same `j`-invariants and satisfying `a_p(50b) = χ₅(p) a_p(50a)`.

-- Ref: [braden-disney-hogg-2022] Braden & Disney-Hogg, "Bring's curve: old and new," Eur. J. Math. 10 (2024), §2.1–2.3 & §5 (`library/s40879-023-00706-0`).
-- Ref: [farkas-kra1992] Farkas & Kra, "Riemann Surfaces," 2nd ed., Springer (1992), Ch. III.11 & VI.3.
-- Ref: [leitner2026] Leitner, "Quantum Observable Universe" (2026), Ch. 3–5 (`qou-2eum`).
-/

set_option autoImplicit false

namespace QOU.BringsSurface.AlgebraicSlice

open scoped BigOperators
open Polynomial

/-! ## §1 — Symplectic Group `Sp(2g, R)` over Arbitrary `[CommRing R]` & `g = 4` Theta Bridge -/

/-- Block index type `Fin g ⊕ Fin g` of rank `2g` for genus-`g` symplectic matrices. -/
abbrev SympIdx (g : ℕ) : Type := Fin g ⊕ Fin g

/-- Standard `2g × 2g` skew-symmetric symplectic form `J_g = [[0, I_g], [-I_g, 0]]` over `R`. -/
-- Ref: [farkas-kra1992] Ch. III.11
def symplecticJ (R : Type*) [CommRing R] (g : ℕ) : Matrix (SympIdx g) (SympIdx g) R :=
  Matrix.fromBlocks 0 1 (-1) 0

/-- `J_g` is skew-symmetric: `J_gᵀ = -J_g`. -/
theorem symplectic_j_transpose (R : Type*) [CommRing R] (g : ℕ) :
    (symplecticJ R g).transpose = -symplecticJ R g := by
  ext (i | i) (j | j) <;> simp [symplecticJ, Matrix.one_apply, eq_comm]

/-- `J_g` is an anti-involution: `J_g * J_g = -I_{2g}`. -/
theorem symplectic_j_sq (R : Type*) [CommRing R] (g : ℕ) :
    symplecticJ R g * symplecticJ R g = -1 := by
  ext (i | i) (j | j) <;> simp [symplecticJ, Matrix.fromBlocks_multiply, Matrix.one_apply]

/-- Division-free symplectic predicate `Mᵀ * J_g * M = J_g` over `[CommRing R]`. -/
-- Ref: [braden-disney-hogg-2022] §5.3
def IsSymplectic {R : Type*} [CommRing R] (g : ℕ) (M : Matrix (SympIdx g) (SympIdx g) R) : Prop :=
  M.transpose * symplecticJ R g * M = symplecticJ R g

/-- The identity `2g × 2g` matrix is symplectic. -/
theorem is_symplectic_one (R : Type*) [CommRing R] (g : ℕ) :
    IsSymplectic g (1 : Matrix (SympIdx g) (SympIdx g) R) := by
  simp [IsSymplectic]

/-- Symplectic matrices over `[CommRing R]` are closed under matrix multiplication. -/
theorem is_symplectic_mul {R : Type*} [CommRing R] {g : ℕ}
    {M N : Matrix (SympIdx g) (SympIdx g) R}
    (hM : IsSymplectic g M) (hN : IsSymplectic g N) :
    IsSymplectic g (M * N) := by
  unfold IsSymplectic at hM hN ⊢
  rw [Matrix.transpose_mul]
  calc
    N.transpose * M.transpose * symplecticJ R g * (M * N)
      = N.transpose * (M.transpose * symplecticJ R g * M) * N := by
          simp only [Matrix.mul_assoc]
    _ = N.transpose * symplecticJ R g * N := by rw [hM]
    _ = symplecticJ R g := hN

/-- Explicit determinant-free, division-free symplectic inverse `-J_g * Mᵀ * J_g`. -/
def symplecticInv {R : Type*} [CommRing R] (g : ℕ)
    (M : Matrix (SympIdx g) (SympIdx g) R) : Matrix (SympIdx g) (SympIdx g) R :=
  -symplecticJ R g * M.transpose * symplecticJ R g

/-- Left inverse identity `(-J_g * Mᵀ * J_g) * M = I_{2g}` over any `[CommRing R]`. -/
theorem symplectic_inv_mul_self {R : Type*} [CommRing R] {g : ℕ}
    {M : Matrix (SympIdx g) (SympIdx g) R} (hM : IsSymplectic g M) :
    symplecticInv g M * M = 1 := by
  unfold symplecticInv
  calc
    -symplecticJ R g * M.transpose * symplecticJ R g * M
      = -symplecticJ R g * (M.transpose * symplecticJ R g * M) := by
          simp only [Matrix.mul_assoc]
    _ = -symplecticJ R g * symplecticJ R g := by rw [hM]
    _ = -(symplecticJ R g * symplecticJ R g) := by simp
    _ = 1 := by rw [symplectic_j_sq, neg_neg]

/-- Right inverse identity `M * (-J_g * Mᵀ * J_g) = I_{2g}` over any `[CommRing R]`, deduced from
`Matrix.mul_eq_one_comm` without field division. -/
theorem mul_symplectic_inv_self {R : Type*} [CommRing R] {g : ℕ}
    {M : Matrix (SympIdx g) (SympIdx g) R} (hM : IsSymplectic g M) :
    M * symplecticInv g M = 1 :=
  Matrix.mul_eq_one_comm.mp (symplectic_inv_mul_self hM)

/-- Symplectic matrices over `[CommRing R]` are closed under transpose (`M * J_g * Mᵀ = J_g`). -/
theorem is_symplectic_transpose {R : Type*} [CommRing R] {g : ℕ}
    {M : Matrix (SympIdx g) (SympIdx g) R} (hM : IsSymplectic g M) :
    IsSymplectic g M.transpose := by
  unfold IsSymplectic
  rw [Matrix.transpose_transpose]
  have hR := congrArg (· * symplecticJ R g) (mul_symplectic_inv_self hM)
  dsimp only at hR
  unfold symplecticInv at hR
  have hL :
      M * (-symplecticJ R g * M.transpose * symplecticJ R g) * symplecticJ R g =
        M * symplecticJ R g * M.transpose := by
    calc
      M * (-symplecticJ R g * M.transpose * symplecticJ R g) * symplecticJ R g
        = -(M * symplecticJ R g * M.transpose * (symplecticJ R g * symplecticJ R g)) := by
            simp only [Matrix.mul_assoc, Matrix.neg_mul, Matrix.mul_neg]
      _ = -(M * symplecticJ R g * M.transpose * (-1)) := by rw [symplectic_j_sq]
      _ = M * symplecticJ R g * M.transpose := by simp
  rw [hL, Matrix.one_mul] at hR
  exact hR

/-- `J_g` itself lies in `Sp(2g, R)`. -/
theorem is_symplectic_symplectic_j (R : Type*) [CommRing R] (g : ℕ) :
    IsSymplectic g (symplecticJ R g) := by
  unfold IsSymplectic
  rw [symplectic_j_transpose, Matrix.mul_assoc, symplectic_j_sq]
  simp

/-- Negation preserves the symplectic condition. -/
theorem is_symplectic_neg {R : Type*} [CommRing R] {g : ℕ}
    {M : Matrix (SympIdx g) (SympIdx g) R} (hM : IsSymplectic g M) :
    IsSymplectic g (-M) := by
  unfold IsSymplectic
  simp only [Matrix.transpose_neg, Matrix.neg_mul, Matrix.mul_neg, neg_neg]
  exact hM

/-- The explicit inverse `symplecticInv g M` is again symplectic. -/
theorem is_symplectic_symplectic_inv {R : Type*} [CommRing R] {g : ℕ}
    {M : Matrix (SympIdx g) (SympIdx g) R} (hM : IsSymplectic g M) :
    IsSymplectic g (symplecticInv g M) := by
  unfold symplecticInv
  exact is_symplectic_mul
    (is_symplectic_mul (is_symplectic_neg (is_symplectic_symplectic_j R g))
      (is_symplectic_transpose hM))
    (is_symplectic_symplectic_j R g)

/-- The symplectic group `Sp(2g, R)` as a concrete subtype with constructive division-free group
operations over arbitrary `[CommRing R]`. -/
structure SymplecticGroupMat (R : Type*) [CommRing R] (g : ℕ) where
  /-- Underlying `2g × 2g` matrix. -/
  mat : Matrix (SympIdx g) (SympIdx g) R
  /-- Proof that `mat` preserves `symplecticJ R g`. -/
  is_symp : IsSymplectic g mat

@[ext]
theorem symplectic_group_mat_ext {R : Type*} [CommRing R] {g : ℕ}
    {A B : SymplecticGroupMat R g} (h : A.mat = B.mat) : A = B := by
  cases A; cases B; subst h; rfl

instance (R : Type*) [CommRing R] (g : ℕ) : Group (SymplecticGroupMat R g) where
  mul A B := ⟨A.mat * B.mat, is_symplectic_mul A.is_symp B.is_symp⟩
  one := ⟨1, is_symplectic_one R g⟩
  inv A := ⟨symplecticInv g A.mat, is_symplectic_symplectic_inv A.is_symp⟩
  mul_assoc A B C := symplectic_group_mat_ext (Matrix.mul_assoc A.mat B.mat C.mat)
  one_mul A := symplectic_group_mat_ext (Matrix.one_mul A.mat)
  mul_one A := symplectic_group_mat_ext (Matrix.mul_one A.mat)
  inv_mul_cancel A := symplectic_group_mat_ext (symplectic_inv_mul_self A.is_symp)

/-- Upper-triangular Siegel translation `[[I_g, S], [0, I_g]]`. -/
def siegelUpper {R : Type*} [CommRing R] {g : ℕ} (S : Matrix (Fin g) (Fin g) R) :
    Matrix (SympIdx g) (SympIdx g) R :=
  Matrix.fromBlocks 1 S 0 1

/-- Lower-triangular Siegel translation `[[I_g, 0], [S, I_g]]`. -/
def siegelLower {R : Type*} [CommRing R] {g : ℕ} (S : Matrix (Fin g) (Fin g) R) :
    Matrix (SympIdx g) (SympIdx g) R :=
  Matrix.fromBlocks 1 0 S 1

/-- Levi block-diagonal matrix `[[A, 0], [0, Bᵀ]]` for dual pairs `B * A = I_g`. -/
def leviSymplectic {R : Type*} [CommRing R] {g : ℕ}
    (A B : Matrix (Fin g) (Fin g) R) : Matrix (SympIdx g) (SympIdx g) R :=
  Matrix.fromBlocks A 0 0 B.transpose

/-- Symmetric `g × g` matrices `Sᵀ = S` generate upper Siegel translations in `Sp(2g, R)`. -/
theorem is_symplectic_siegel_upper {R : Type*} [CommRing R] {g : ℕ}
    {S : Matrix (Fin g) (Fin g) R} (hS : S.transpose = S) :
    IsSymplectic g (siegelUpper S) := by
  unfold IsSymplectic siegelUpper symplecticJ
  simp [Matrix.fromBlocks_transpose, Matrix.fromBlocks_multiply, hS]

/-- Symmetric `g × g` matrices `Sᵀ = S` generate lower Siegel translations in `Sp(2g, R)`. -/
theorem is_symplectic_siegel_lower {R : Type*} [CommRing R] {g : ℕ}
    {S : Matrix (Fin g) (Fin g) R} (hS : S.transpose = S) :
    IsSymplectic g (siegelLower S) := by
  unfold IsSymplectic siegelLower symplecticJ
  simp [Matrix.fromBlocks_transpose, Matrix.fromBlocks_multiply, hS]

/-- Any invertible block pair `B * A = I_g` embeds into `Sp(2g, R)` via `[[A, 0], [0, Bᵀ]]`. -/
theorem is_symplectic_levi_symplectic {R : Type*} [CommRing R] {g : ℕ}
    {A B : Matrix (Fin g) (Fin g) R} (hBA : B * A = 1) :
    IsSymplectic g (leviSymplectic A B) := by
  have hAtBt : A.transpose * B.transpose = 1 := by
    rw [← Matrix.transpose_mul, hBA, Matrix.transpose_one]
  unfold IsSymplectic leviSymplectic symplecticJ
  simp [Matrix.fromBlocks_transpose, Matrix.fromBlocks_multiply, hBA, hAtBt]

/-- Classical count `2^(g-1) (2^g + 1)` of even theta characteristics in genus `g`. -/
def evenThetaCount (g : ℕ) : ℕ := 2 ^ (g - 1) * (2 ^ g + 1)

/-- Classical count `2^(g-1) (2^g - 1)` of odd theta characteristics in genus `g`. -/
def oddThetaCount (g : ℕ) : ℕ := 2 ^ (g - 1) * (2 ^ g - 1)

/-- For every genus `g ≥ 1`, even and odd theta characteristics partition all `2^(2g)` spin
structures: `2^(g-1)(2^g + 1) + 2^(g-1)(2^g - 1) = 2^(2g)`. -/
-- Ref: [farkas-kra1992] Ch. VI.3
theorem theta_count_sum_eq_pow_two_mul_genus {g : ℕ} (hg : 1 ≤ g) :
    evenThetaCount g + oddThetaCount g = 2 ^ (2 * g) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hg
  unfold evenThetaCount oddThetaCount
  have hpos : 1 ≤ 2 ^ (k + 1) := Nat.one_le_pow (k + 1) 2 (by decide)
  have hsum : (2 ^ (k + 1) + 1) + (2 ^ (k + 1) - 1) = 2 * 2 ^ (k + 1) := by omega
  calc
    2 ^ (k + 1 - 1) * (2 ^ (k + 1) + 1) + 2 ^ (k + 1 - 1) * (2 ^ (k + 1) - 1)
      = 2 ^ k * ((2 ^ (k + 1) + 1) + (2 ^ (k + 1) - 1)) := by
          simp [Nat.mul_add]
    _ = 2 ^ k * (2 * 2 ^ (k + 1)) := by rw [hsum]
    _ = 2 ^ (2 * (k + 1)) := by ring

/-- At Bring's genus `g = 4`, the general formula evaluates to `136` even + `120` odd = `256`,
matching the kernel-certified `𝔽₂[S₅]` Arf counts of `ThetaSymplectic.even_and_odd_counts_bdh`. -/
-- Ref: [braden-disney-hogg-2022] Cor. 5.7 & Thm. 5.9
theorem bring_genus_four_theta_counts_match_bdh :
    evenThetaCount 4 = 136 ∧
      oddThetaCount 4 = 120 ∧
      evenThetaCount 4 + oddThetaCount 4 = 256 ∧
      (ThetaSymplectic.allB8.filter fun b => !ThetaSymplectic.bArf b).length = evenThetaCount 4 ∧
      (ThetaSymplectic.allB8.filter fun b => ThetaSymplectic.bArf b).length = oddThetaCount 4 := by
  refine ⟨rfl, rfl, rfl, ?_, ?_⟩
  · exact ThetaSymplectic.even_and_odd_counts_bdh.1
  · exact ThetaSymplectic.even_and_odd_counts_bdh.2

/-- `4 × 4` matrix over `𝔽₂` representing `ThetaSymplectic.rho σ` in the standard basis `e4`. -/
def rhoMatF2 (σ : Equiv.Perm (Fin 5)) : Matrix (Fin 4) (Fin 4) (ZMod 2) :=
  fun i j => ThetaSymplectic.rho σ (ThetaSymplectic.e4 j) i

theorem rho_mat_f2_one : rhoMatF2 1 = 1 := by
  ext i j
  simp [rhoMatF2, ThetaSymplectic.e4, Matrix.one_apply]

theorem rho_mat_f2_mul (σ τ : Equiv.Perm (Fin 5)) :
    rhoMatF2 (σ * τ) = rhoMatF2 σ * rhoMatF2 τ := by
  ext i j
  simp only [rhoMatF2, ThetaSymplectic.rho_mul, Matrix.mul_apply]
  conv_lhs => rw [ThetaSymplectic.v4_decomp (ThetaSymplectic.rho τ (ThetaSymplectic.e4 j))]
  simp only [ThetaSymplectic.rho_add, ThetaSymplectic.rho_smul, Pi.add_apply,
    Fin.sum_univ_four]
  ring

/-- Explicit `8 × 8` matrix realization `S₅ → Sp(8, 𝔽₂)` via the Levi embedding of `rhoMatF2`. -/
def phiSymplecticMat (σ : Equiv.Perm (Fin 5)) : Matrix (SympIdx 4) (SympIdx 4) (ZMod 2) :=
  leviSymplectic (rhoMatF2 σ) (rhoMatF2 σ⁻¹)

/-- Every `σ ∈ S₅` maps into `Sp(8, 𝔽₂)` under `phiSymplecticMat`. -/
theorem is_symplectic_phi_symplectic_mat (σ : Equiv.Perm (Fin 5)) :
    IsSymplectic 4 (phiSymplecticMat σ) := by
  apply is_symplectic_levi_symplectic
  rw [← rho_mat_f2_mul, inv_mul_cancel, rho_mat_f2_one]

/-- `phiSymplecticMat` is a group homomorphism `S₅ → Sp(8, 𝔽₂)`. -/
theorem phi_symplectic_mat_mul (σ τ : Equiv.Perm (Fin 5)) :
    phiSymplecticMat (σ * τ) = phiSymplecticMat σ * phiSymplecticMat τ := by
  unfold phiSymplecticMat leviSymplectic
  rw [rho_mat_f2_mul, mul_inv_rev, rho_mat_f2_mul, Matrix.transpose_mul]
  simp [Matrix.fromBlocks_multiply]

/-! ## §2 — Bring's `S₅`-Invariant Homogeneous Newton Ideal & Bring–Jerrard Quintic Reduction -/

/-- `k`-th Newton power sum `p_k(x) = ∑_{i=0}^4 x_i^k` in `5` homogeneous variables over `R`. -/
-- Ref: [braden-disney-hogg-2022] §2.1
def newtonPow {R : Type*} [CommRing R] (k : ℕ) (x : Fin 5 → R) : R :=
  ∑ i : Fin 5, (x i) ^ k

/-- Elementary symmetric polynomial `e₁(x₀,…,x₄)`. -/
def elemSym1 {R : Type*} [CommRing R] (x : Fin 5 → R) : R :=
  x 0 + x 1 + x 2 + x 3 + x 4

/-- Elementary symmetric polynomial `e₂(x₀,…,x₄)` (`10` quadratic monomials). -/
def elemSym2 {R : Type*} [CommRing R] (x : Fin 5 → R) : R :=
  x 0 * x 1 + x 0 * x 2 + x 0 * x 3 + x 0 * x 4 +
  x 1 * x 2 + x 1 * x 3 + x 1 * x 4 +
  x 2 * x 3 + x 2 * x 4 + x 3 * x 4

/-- Elementary symmetric polynomial `e₃(x₀,…,x₄)` (`10` cubic monomials). -/
def elemSym3 {R : Type*} [CommRing R] (x : Fin 5 → R) : R :=
  x 0 * x 1 * x 2 + x 0 * x 1 * x 3 + x 0 * x 1 * x 4 +
  x 0 * x 2 * x 3 + x 0 * x 2 * x 4 + x 0 * x 3 * x 4 +
  x 1 * x 2 * x 3 + x 1 * x 2 * x 4 + x 1 * x 3 * x 4 +
  x 2 * x 3 * x 4

/-- Elementary symmetric polynomial `e₄(x₀,…,x₄)` (`5` quartic monomials). -/
def elemSym4 {R : Type*} [CommRing R] (x : Fin 5 → R) : R :=
  x 0 * x 1 * x 2 * x 3 + x 0 * x 1 * x 2 * x 4 +
  x 0 * x 1 * x 3 * x 4 + x 0 * x 2 * x 3 * x 4 +
  x 1 * x 2 * x 3 * x 4

/-- Elementary symmetric polynomial `e₅(x₀,…,x₄)` (product `x₀ x₁ x₂ x₃ x₄`). -/
def elemSym5 {R : Type*} [CommRing R] (x : Fin 5 → R) : R :=
  x 0 * x 1 * x 2 * x 3 * x 4

/-- Newton power sums are `S₅`-invariant over every `[CommRing R]`. -/
theorem newton_pow_comp_perm {R : Type*} [CommRing R] (k : ℕ)
    (σ : Equiv.Perm (Fin 5)) (x : Fin 5 → R) :
    newtonPow k (x ∘ σ) = newtonPow k x :=
  Equiv.sum_comp σ (fun i => (x i) ^ k)

/-- Vieta's quintic expansion `(X - x₀)⋯(X - x₄) = X⁵ - e₁ X⁴ + e₂ X³ - e₃ X² + e₄ X - e₅`
in `Polynomial R` over arbitrary `[CommRing R]`. -/
theorem vieta_quintic_expansion {R : Type*} [CommRing R] (x : Fin 5 → R) :
    (∏ i : Fin 5, (X - C (x i))) =
      X ^ 5 - C (elemSym1 x) * X ^ 4 + C (elemSym2 x) * X ^ 3 -
        C (elemSym3 x) * X ^ 2 + C (elemSym4 x) * X - C (elemSym5 x) := by
  rw [Fin.prod_univ_five]
  simp only [elemSym1, elemSym2, elemSym3, elemSym4, elemSym5, map_add, map_mul]
  ring

/-- All five elementary symmetric polynomials `e₁..e₅` are `S₅`-invariant over every
`[CommRing R]`, deduced conceptually via coefficient extraction from `vieta_quintic_expansion`. -/
theorem elem_sym_comp_perm {R : Type*} [CommRing R]
    (σ : Equiv.Perm (Fin 5)) (x : Fin 5 → R) :
    elemSym1 (x ∘ σ) = elemSym1 x ∧
      elemSym2 (x ∘ σ) = elemSym2 x ∧
      elemSym3 (x ∘ σ) = elemSym3 x ∧
      elemSym4 (x ∘ σ) = elemSym4 x ∧
      elemSym5 (x ∘ σ) = elemSym5 x := by
  have hprod : (∏ i : Fin 5, (X - C ((x ∘ σ) i))) = ∏ i : Fin 5, (X - C (x i)) :=
    Equiv.prod_comp σ (fun i => X - C (x i))
  rw [vieta_quintic_expansion, vieta_quintic_expansion] at hprod
  have c4 := congrArg (fun p => Polynomial.coeff p 4) hprod
  have c3 := congrArg (fun p => Polynomial.coeff p 3) hprod
  have c2 := congrArg (fun p => Polynomial.coeff p 2) hprod
  have c1 := congrArg (fun p => Polynomial.coeff p 1) hprod
  have c0 := congrArg (fun p => Polynomial.coeff p 0) hprod
  simp only [coeff_add, coeff_sub, coeff_X_pow, coeff_C_mul, coeff_X, coeff_C] at c4 c3 c2 c1 c0
  norm_num at c4 c3 c2 c1 c0
  exact ⟨c4, c3, c2, c1, c0⟩

/-- Denominator-free Newton–Girard identity `p₁ = e₁`. -/
theorem newton_girard_one {R : Type*} [CommRing R] (x : Fin 5 → R) :
    newtonPow 1 x = elemSym1 x := by
  rw [newtonPow, Fin.sum_univ_five, elemSym1]
  ring

/-- Denominator-free Newton–Girard identity `p₂ = e₁² - 2 e₂`. -/
theorem newton_girard_two {R : Type*} [CommRing R] (x : Fin 5 → R) :
    newtonPow 2 x = elemSym1 x ^ 2 - 2 * elemSym2 x := by
  rw [newtonPow, Fin.sum_univ_five, elemSym1, elemSym2]
  ring

/-- Denominator-free Newton–Girard identity `p₃ = e₁³ - 3 e₁ e₂ + 3 e₃`. -/
theorem newton_girard_three {R : Type*} [CommRing R] (x : Fin 5 → R) :
    newtonPow 3 x = elemSym1 x ^ 3 - 3 * elemSym1 x * elemSym2 x + 3 * elemSym3 x := by
  rw [newtonPow, Fin.sum_univ_five, elemSym1, elemSym2, elemSym3]
  ring

/-- Denominator-free Newton–Girard identity `p₄ = e₁⁴ - 4 e₁² e₂ + 2 e₂² + 4 e₁ e₃ - 4 e₄`. -/
theorem newton_girard_four {R : Type*} [CommRing R] (x : Fin 5 → R) :
    newtonPow 4 x =
      elemSym1 x ^ 4 - 4 * elemSym1 x ^ 2 * elemSym2 x +
        2 * elemSym2 x ^ 2 + 4 * elemSym1 x * elemSym3 x - 4 * elemSym4 x := by
  rw [newtonPow, Fin.sum_univ_five, elemSym1, elemSym2, elemSym3, elemSym4]
  ring

/-- Denominator-free Newton–Girard identity
`p₅ = e₁⁵ - 5 e₁³ e₂ + 5 e₁ e₂² + 5 e₁² e₃ - 5 e₂ e₃ - 5 e₁ e₄ + 5 e₅`. -/
theorem newton_girard_five {R : Type*} [CommRing R] (x : Fin 5 → R) :
    newtonPow 5 x =
      elemSym1 x ^ 5 - 5 * elemSym1 x ^ 3 * elemSym2 x +
        5 * elemSym1 x * elemSym2 x ^ 2 + 5 * elemSym1 x ^ 2 * elemSym3 x -
        5 * elemSym2 x * elemSym3 x - 5 * elemSym1 x * elemSym4 x + 5 * elemSym5 x := by
  rw [newtonPow, Fin.sum_univ_five, elemSym1, elemSym2, elemSym3, elemSym4, elemSym5]
  ring

/-- Over **any** `[CommRing R]`, vanishing of `e₁, e₂, e₃` implies Bring's homogeneous equations
`p₁ = p₂ = p₃ = 0` together with the residual relations `p₄ = -4 e₄` and `p₅ = 5 e₅`. -/
-- Ref: [braden-disney-hogg-2022] §2.1 (eq. 2.1)
theorem bring_elem_sym_imp_newton {R : Type*} [CommRing R] {x : Fin 5 → R}
    (he1 : elemSym1 x = 0) (he2 : elemSym2 x = 0) (he3 : elemSym3 x = 0) :
    newtonPow 1 x = 0 ∧
      newtonPow 2 x = 0 ∧
      newtonPow 3 x = 0 ∧
      newtonPow 4 x = -4 * elemSym4 x ∧
      newtonPow 5 x = 5 * elemSym5 x := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [newton_girard_one, he1]
  · rw [newton_girard_two, he1, he2]; ring
  · rw [newton_girard_three, he1, he2, he3]; ring
  · rw [newton_girard_four, he1, he2, he3]; ring
  · rw [newton_girard_five, he1, he2, he3]; ring

/-- Over **any** `[CommRing R]`, Bring's equations `p₁ = p₂ = p₃ = 0` imply the cleared elementary
symmetric equations `e₁ = 0`, `2 e₂ = 0`, and `3 e₃ = 0`. -/
theorem bring_newton_imp_cleared_elem_sym {R : Type*} [CommRing R] {x : Fin 5 → R}
    (hp1 : newtonPow 1 x = 0) (hp2 : newtonPow 2 x = 0) (hp3 : newtonPow 3 x = 0) :
    elemSym1 x = 0 ∧ 2 * elemSym2 x = 0 ∧ 3 * elemSym3 x = 0 := by
  have he1 : elemSym1 x = 0 := by rw [← newton_girard_one]; exact hp1
  have h2 := newton_girard_two x
  have h3 := newton_girard_three x
  rw [hp2, he1] at h2
  rw [hp3, he1] at h3
  refine ⟨he1, ?_, ?_⟩
  · linear_combination h2
  · linear_combination -h3

/-- Whenever `6` is invertible in `[CommRing R]` (e.g. `ℤ[1/6]`, `ℚ`, or `𝔽_p` for `p ≥ 5`),
Bring's Newton locus `p₁ = p₂ = p₃ = 0` is strictly equivalent to `e₁ = e₂ = e₃ = 0`. -/
theorem bring_newton_iff_elem_sym_of_is_unit_six {R : Type*} [CommRing R]
    (h6 : IsUnit (6 : R)) (x : Fin 5 → R) :
    (newtonPow 1 x = 0 ∧ newtonPow 2 x = 0 ∧ newtonPow 3 x = 0) ↔
      (elemSym1 x = 0 ∧ elemSym2 x = 0 ∧ elemSym3 x = 0) := by
  constructor
  · rintro ⟨hp1, hp2, hp3⟩
    obtain ⟨he1, h2e2, h3e3⟩ := bring_newton_imp_cleared_elem_sym hp1 hp2 hp3
    rcases h6 with ⟨u, hu⟩
    have hu_inv : (6 : R) * ↑u⁻¹ = 1 := by
      rw [← hu]
      exact Units.mul_inv u
    refine ⟨he1, ?_, ?_⟩
    · calc
        elemSym2 x = (6 * ↑u⁻¹) * elemSym2 x := by rw [hu_inv, one_mul]
        _ = (3 * ↑u⁻¹) * (2 * elemSym2 x) := by ring
        _ = 0 := by rw [h2e2, mul_zero]
    · calc
        elemSym3 x = (6 * ↑u⁻¹) * elemSym3 x := by rw [hu_inv, one_mul]
        _ = (2 * ↑u⁻¹) * (3 * elemSym3 x) := by ring
        _ = 0 := by rw [h3e3, mul_zero]
  · rintro ⟨he1, he2, he3⟩
    have hb := bring_elem_sym_imp_newton he1 he2 he3
    exact ⟨hb.1, hb.2.1, hb.2.2.1⟩

/-- Over `ℤ` (characteristic zero, torsion-free), `p₁ = p₂ = p₃ = 0 ↔ e₁ = e₂ = e₃ = 0`. -/
theorem bring_newton_iff_elem_sym_int (x : Fin 5 → ℤ) :
    (newtonPow 1 x = 0 ∧ newtonPow 2 x = 0 ∧ newtonPow 3 x = 0) ↔
      (elemSym1 x = 0 ∧ elemSym2 x = 0 ∧ elemSym3 x = 0) := by
  constructor
  · rintro ⟨hp1, hp2, hp3⟩
    obtain ⟨he1, h2e2, h3e3⟩ := bring_newton_imp_cleared_elem_sym hp1 hp2 hp3
    exact ⟨he1, by omega, by omega⟩
  · rintro ⟨he1, he2, he3⟩
    have hb := bring_elem_sym_imp_newton he1 he2 he3
    exact ⟨hb.1, hb.2.1, hb.2.2.1⟩

/-- **Bring–Jerrard quintic reduction (`qou-2eum` Item 2):** on the locus `e₁ = e₂ = e₃ = 0`,
the general quintic `(X - x₀)⋯(X - x₄)` collapses to `X⁵ + e₄ X - e₅` with zero `X⁴, X³, X²`
terms over **every** `[CommRing R]`. -/
-- Ref: [braden-disney-hogg-2022] §2.1
theorem bring_jerrard_quintic_reduction {R : Type*} [CommRing R] {x : Fin 5 → R}
    (he1 : elemSym1 x = 0) (he2 : elemSym2 x = 0) (he3 : elemSym3 x = 0) :
    (∏ i : Fin 5, (X - C (x i))) = X ^ 5 + C (elemSym4 x) * X - C (elemSym5 x) := by
  rw [vieta_quintic_expansion, he1, he2, he3]
  simp only [map_zero, zero_mul, sub_zero, add_zero]

/-- Multivariate `k`-th Newton power sum in `MvPolynomial (Fin 5) R`. -/
noncomputable def mvNewtonPow (R : Type*) [CommRing R] (k : ℕ) : MvPolynomial (Fin 5) R :=
  ∑ i : Fin 5, (MvPolynomial.X i) ^ k

/-- Homogeneous Bring ideal `⟨p₁, p₂, p₃⟩ ◁ R[x₀, x₁, x₂, x₃, x₄]`. -/
noncomputable def bringHomogeneousIdeal (R : Type*) [CommRing R] :
    Ideal (MvPolynomial (Fin 5) R) :=
  Ideal.span ({mvNewtonPow R 1, mvNewtonPow R 2, mvNewtonPow R 3} : Set (MvPolynomial (Fin 5) R))

/-- Commutative homogeneous coordinate ring `R[x₀,…,x₄] / ⟨p₁, p₂, p₃⟩` of Bring's curve. -/
abbrev BringQuotientRing (R : Type*) [CommRing R] : Type _ :=
  MvPolynomial (Fin 5) R ⧸ bringHomogeneousIdeal R

theorem mv_newton_pow_rename (R : Type*) [CommRing R] (k : ℕ) (σ : Equiv.Perm (Fin 5)) :
    MvPolynomial.rename σ (mvNewtonPow R k) = mvNewtonPow R k := by
  unfold mvNewtonPow
  rw [map_sum]
  simp only [map_pow, MvPolynomial.rename_X]
  exact Equiv.sum_comp σ (fun i => (MvPolynomial.X i : MvPolynomial (Fin 5) R) ^ k)

theorem bring_homogeneous_ideal_comap_rename (R : Type*) [CommRing R]
    (σ : Equiv.Perm (Fin 5)) :
    bringHomogeneousIdeal R ≤
      Ideal.comap (MvPolynomial.rename σ).toRingHom (bringHomogeneousIdeal R) := by
  unfold bringHomogeneousIdeal
  rw [Ideal.span_le]
  intro f hf
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hf
  rw [SetLike.mem_coe, Ideal.mem_comap]
  rcases hf with rfl | rfl | rfl
  · change MvPolynomial.rename σ (mvNewtonPow R 1) ∈ _
    rw [mv_newton_pow_rename]
    exact Ideal.subset_span (by simp)
  · change MvPolynomial.rename σ (mvNewtonPow R 2) ∈ _
    rw [mv_newton_pow_rename]
    exact Ideal.subset_span (by simp)
  · change MvPolynomial.rename σ (mvNewtonPow R 3) ∈ _
    rw [mv_newton_pow_rename]
    exact Ideal.subset_span (by simp)

/-- Induced `S₅` ring endomorphism on `BringQuotientRing R`. -/
noncomputable def bringQuotientPermHom (R : Type*) [CommRing R] (σ : Equiv.Perm (Fin 5)) :
    BringQuotientRing R →+* BringQuotientRing R :=
  Ideal.Quotient.lift (bringHomogeneousIdeal R)
    ((Ideal.Quotient.mk (bringHomogeneousIdeal R)).comp (MvPolynomial.rename σ).toRingHom)
    (fun p hp => by
      simp only [RingHom.comp_apply, Ideal.Quotient.eq_zero_iff_mem]
      exact bring_homogeneous_ideal_comap_rename R σ hp)

theorem bring_quotient_perm_hom_one (R : Type*) [CommRing R] :
    bringQuotientPermHom R 1 = RingHom.id (BringQuotientRing R) := by
  apply Ideal.Quotient.ringHom_ext
  apply MvPolynomial.ringHom_ext
  · intro r
    simp [bringQuotientPermHom]
  · intro i
    simp [bringQuotientPermHom]

theorem bring_quotient_perm_hom_mul (R : Type*) [CommRing R] (σ τ : Equiv.Perm (Fin 5)) :
    (bringQuotientPermHom R σ).comp (bringQuotientPermHom R τ) =
      bringQuotientPermHom R (σ * τ) := by
  apply Ideal.Quotient.ringHom_ext
  apply MvPolynomial.ringHom_ext
  · intro r
    simp [bringQuotientPermHom]
  · intro i
    simp [bringQuotientPermHom]

/-- Every `σ ∈ S₅` acts on `BringQuotientRing R = R[x₀,…,x₄]/⟨p₁,p₂,p₃⟩` as a ring automorphism. -/
noncomputable def bringQuotientPermEquiv (R : Type*) [CommRing R] (σ : Equiv.Perm (Fin 5)) :
    BringQuotientRing R ≃+* BringQuotientRing R where
  toFun := bringQuotientPermHom R σ
  invFun := bringQuotientPermHom R σ⁻¹
  left_inv x := by
    have h := congrArg (fun f : BringQuotientRing R →+* BringQuotientRing R => f x)
      ((bring_quotient_perm_hom_mul R σ⁻¹ σ).trans
        (by rw [inv_mul_cancel, bring_quotient_perm_hom_one]))
    exact h
  right_inv x := by
    have h := congrArg (fun f : BringQuotientRing R →+* BringQuotientRing R => f x)
      ((bring_quotient_perm_hom_mul R σ σ⁻¹).trans
        (by rw [mul_inv_cancel, bring_quotient_perm_hom_one]))
    exact h
  map_mul' := (bringQuotientPermHom R σ).map_mul
  map_add' := (bringQuotientPermHom R σ).map_add

/-! ## §3 — Conductor-50 `15`-Isogeny Diamond (`50E ↔ 50H`, `50a` & `50b`) over `ℤ` & `[CommRing R]` -/

/-- General Weierstrass coefficients `(a₁, a₂, a₃, a₄, a₆)` over `[CommRing R]`:
`y² + a₁ x y + a₃ y = x³ + a₂ x² + a₄ x + a₆`. -/
-- Ref: [braden-disney-hogg-2022] §2.2
structure WeierstrassModel (R : Type*) where
  a1 : R
  a2 : R
  a3 : R
  a4 : R
  a6 : R
  deriving DecidableEq, Repr

namespace WeierstrassModel

def b2 {R : Type*} [CommRing R] (W : WeierstrassModel R) : R :=
  W.a1 ^ 2 + 4 * W.a2

def b4 {R : Type*} [CommRing R] (W : WeierstrassModel R) : R :=
  2 * W.a4 + W.a1 * W.a3

def b6 {R : Type*} [CommRing R] (W : WeierstrassModel R) : R :=
  W.a3 ^ 2 + 4 * W.a6

def b8 {R : Type*} [CommRing R] (W : WeierstrassModel R) : R :=
  W.a1 ^ 2 * W.a6 + 4 * W.a2 * W.a6 - W.a1 * W.a3 * W.a4 + W.a2 * W.a3 ^ 2 - W.a4 ^ 2

def c4 {R : Type*} [CommRing R] (W : WeierstrassModel R) : R :=
  W.b2 ^ 2 - 24 * W.b4

def c6 {R : Type*} [CommRing R] (W : WeierstrassModel R) : R :=
  -W.b2 ^ 3 + 36 * W.b2 * W.b4 - 216 * W.b6

def disc {R : Type*} [CommRing R] (W : WeierstrassModel R) : R :=
  -W.b2 ^ 2 * W.b8 - 8 * W.b4 ^ 3 - 27 * W.b6 ^ 2 + 9 * W.b2 * W.b4 * W.b6

/-- Affine Weierstrass equation `y² + a₁ x y + a₃ y - (x³ + a₂ x² + a₄ x + a₆)`. -/
def evalPoly {R : Type*} [CommRing R] (W : WeierstrassModel R) (x y : R) : R :=
  y ^ 2 + W.a1 * x * y + W.a3 * y - (x ^ 3 + W.a2 * x ^ 2 + W.a4 * x + W.a6)

/-- Weighted cleared evaluation `D⁶ · evalPoly W (X / D²) (Y / D³)` in `R`, requiring zero
denominators. -/
def evalCleared {R : Type*} [CommRing R] (W : WeierstrassModel R) (X Y D : R) : R :=
  Y ^ 2 + W.a1 * X * Y * D + W.a3 * Y * D ^ 3 -
    (X ^ 3 + W.a2 * X ^ 2 * D ^ 2 + W.a4 * X * D ^ 4 + W.a6 * D ^ 6)

/-- Universal discriminant syzygy `c₄³ - c₆² = 1728 Δ` over **every** `[CommRing R]`. -/
theorem c4_cubed_sub_c6_sq_eq_1728_disc {R : Type*} [CommRing R] (W : WeierstrassModel R) :
    W.c4 ^ 3 - W.c6 ^ 2 = 1728 * W.disc := by
  unfold c4 c6 disc b2 b4 b6 b8
  ring

end WeierstrassModel

/-- **Birch–Kuyk `50E` / Cremona `50a1`** (`y² + x y + y = x³ - x - 2`): minimal elliptic curve
factor of Bring's Jacobian (`j = -25/2`, `Δ = -1250 = -2 · 5⁴`). -/
def ec50E (R : Type*) [CommRing R] : WeierstrassModel R := ⟨1, 0, 1, -1, -2⟩

/-- **`ec50Tau`** (`y² + x y + y = x³ - 76 x + 298`): `5`-isogenous to `50E` (`j = -121945/32 =
-5 · 29³ / 2⁵`, `Δ = -12500000 = -2⁵ · 5⁸`). -/
def ec50Tau (R : Type*) [CommRing R] : WeierstrassModel R := ⟨1, 0, 1, -76, 298⟩

/-- **`ec50FifteenTau`** (`y² + x y + y = x³ - 126 x - 552`): `3`-isogenous to `50E` (`j =
-349938025/8 = -5² · 241³ / 2³`, `Δ = -5000 = -2³ · 5⁴`). -/
def ec50FifteenTau (R : Type*) [CommRing R] : WeierstrassModel R := ⟨1, 0, 1, -126, -552⟩

/-- **Birch–Kuyk `50H`** (`y² + x y + y = x³ + 549 x - 2202`): `15`-isogenous to `50E` (`j =
46969655/32768 = 5 · 211³ / 2¹⁵`, `Δ = -12800000000 = -2¹⁵ · 5⁸`). -/
def ec50H (R : Type*) [CommRing R] : WeierstrassModel R := ⟨1, 0, 1, 549, -2202⟩

/-- **Conductor-50 twin class `ec50b1`** (`y² + x y + y = x³ + x² - 3 x + 1`, `Δ = -800 =
-2⁵ · 5²`), the `ℚ(√5)`-quadratic twist of `ec50Tau` sharing `j = -121945/32`. -/
def ec50b1 (R : Type*) [CommRing R] : WeierstrassModel R := ⟨1, 1, 1, -3, 1⟩

/-- Exact `(c₄, c₆, Δ)` invariants and cleared `j`-invariant equations for all four curves of the
conductor-50 `15`-isogeny diamond (`50a`) and the `ℚ(√5)`-twist twin `ec50b1` (`50b`). -/
-- Ref: [braden-disney-hogg-2022] §2.2
theorem conductor50_invariants_and_cleared_j :
    (ec50E ℤ).c4 = 25 ∧ (ec50E ℤ).c6 = 1475 ∧ (ec50E ℤ).disc = -1250 ∧
      2 * (ec50E ℤ).c4 ^ 3 = -25 * (ec50E ℤ).disc ∧
    (ec50Tau ℤ).c4 = 3625 ∧ (ec50Tau ℤ).c6 = -263125 ∧ (ec50Tau ℤ).disc = -12500000 ∧
      32 * (ec50Tau ℤ).c4 ^ 3 = -121945 * (ec50Tau ℤ).disc ∧
    (ec50FifteenTau ℤ).c4 = 6025 ∧ (ec50FifteenTau ℤ).c6 = 467675 ∧
      (ec50FifteenTau ℤ).disc = -5000 ∧
      8 * (ec50FifteenTau ℤ).c4 ^ 3 = -349938025 * (ec50FifteenTau ℤ).disc ∧
    (ec50H ℤ).c4 = -26375 ∧ (ec50H ℤ).c6 = 1941875 ∧ (ec50H ℤ).disc = -12800000000 ∧
      32768 * (ec50H ℤ).c4 ^ 3 = 46969655 * (ec50H ℤ).disc ∧
    (ec50b1 ℤ).c4 = 145 ∧ (ec50b1 ℤ).c6 = -2105 ∧ (ec50b1 ℤ).disc = -800 ∧
      32 * (ec50b1 ℤ).c4 ^ 3 = -121945 * (ec50b1 ℤ).disc := by
  decide

/-- Exact `d = 5` (`ℚ(√5)`) quadratic twist scaling between `ec50Tau` (`50a`) and `ec50b1` (`50b`):
`c₄(ec50Tau) = 5² c₄(ec50b1)`, `c₆(ec50Tau) = 5³ c₆(ec50b1)`, and `Δ(ec50Tau) = 5⁶ Δ(ec50b1)`. -/
theorem ec50_tau_quadratic_twist_five_ec50b1 :
    (ec50Tau ℤ).c4 = 5 ^ 2 * (ec50b1 ℤ).c4 ∧
      (ec50Tau ℤ).c6 = 5 ^ 3 * (ec50b1 ℤ).c6 ∧
      (ec50Tau ℤ).disc = 5 ^ 6 * (ec50b1 ℤ).disc := by
  decide

/-- Exact integral `3`-torsion points `(2, 1)` and `(2, -4)` on `50E` over every `[CommRing R]`. -/
theorem ec50e_integral_three_torsion_points {R : Type*} [CommRing R] :
    (ec50E R).evalPoly 2 1 = 0 ∧ (ec50E R).evalPoly 2 (-4) = 0 := by
  constructor <;> (simp [ec50E, WeierstrassModel.evalPoly]; ring)

/-- **Cleared Vélu `3`-isogeny `φ₃ : 50E → ec50FifteenTau`** (kernel `x - 2 = 0`) over arbitrary
`[CommRing R]`. -/
theorem velu3_50e_to_15tau_syzygy {R : Type*} [CommRing R] (x y : R) :
    let D := x - 2
    let Xn := x ^ 3 - 4 * x ^ 2 + 29 * x - 25
    let Yn := x ^ 3 * y - 6 * x ^ 2 * y - 25 * x ^ 2 - 13 * x * y + 25 * x - 8 * y - 25
    let M := x ^ 3 - 6 * x ^ 2 - 13 * x - 8
    (ec50FifteenTau R).evalCleared Xn Yn D = M ^ 2 * (ec50E R).evalPoly x y := by
  dsimp only [ec50FifteenTau, ec50E, WeierstrassModel.evalCleared, WeierstrassModel.evalPoly]
  ring

/-- **Cleared Vélu `5`-isogeny `ψ₅ : 50E → ec50Tau`** (kernel `x² + x - 1 = 0`) over arbitrary
`[CommRing R]`. -/
theorem velu5_50e_to_tau_syzygy {R : Type*} [CommRing R] (x y : R) :
    let D := x ^ 2 + x - 1
    let Xn := x ^ 5 + 2 * x ^ 4 + 14 * x ^ 3 - 17 * x ^ 2 - 19 * x - 20
    let Yn := x ^ 6 * y + 3 * x ^ 5 * y - 15 * x ^ 5 - 15 * x ^ 4 * y + 15 * x ^ 4 +
      40 * x ^ 3 * y + 55 * x ^ 3 + 15 * x ^ 2 * y + 85 * x ^ 2 + 133 * x * y +
      95 * x + 59 * y + 20
    let M := x ^ 6 + 3 * x ^ 5 - 15 * x ^ 4 + 40 * x ^ 3 + 15 * x ^ 2 + 133 * x + 59
    (ec50Tau R).evalCleared Xn Yn D = M ^ 2 * (ec50E R).evalPoly x y := by
  dsimp only [ec50Tau, ec50E, WeierstrassModel.evalCleared, WeierstrassModel.evalPoly]
  ring

/-- **Cleared Vélu `3`-isogeny `φ₃' : ec50Tau → 50H`** (kernel `x - 2 = 0`) over arbitrary
`[CommRing R]`. -/
theorem velu3_tau_to_50h_syzygy {R : Type*} [CommRing R] (x y : R) :
    let D := x - 2
    let Xn := x ^ 3 - 4 * x ^ 2 - 121 * x + 875
    let Yn := x ^ 3 * y - 6 * x ^ 2 * y + 125 * x ^ 2 + 137 * x * y - 1250 * x - 1508 * y + 125
    let M := x ^ 3 - 6 * x ^ 2 + 137 * x - 1508
    (ec50H R).evalCleared Xn Yn D = M ^ 2 * (ec50Tau R).evalPoly x y := by
  dsimp only [ec50H, ec50Tau, WeierstrassModel.evalCleared, WeierstrassModel.evalPoly]
  ring

/-- **Cleared Vélu `5`-isogeny `ψ₅' : ec50FifteenTau → 50H`** (kernel `x² + 11 x + 29 = 0`) over
arbitrary `[CommRing R]`. -/
theorem velu5_15tau_to_50h_syzygy {R : Type*} [CommRing R] (x y : R) :
    let D := x ^ 2 + 11 * x + 29
    let Xn := x ^ 5 + 22 * x ^ 4 + 44 * x ^ 3 - 2077 * x ^ 2 - 17329 * x - 40470
    let Yn := x ^ 6 * y + 33 * x ^ 5 * y + 135 * x ^ 5 + 585 * x ^ 4 * y + 4140 * x ^ 4 +
      7190 * x ^ 3 * y + 49330 * x ^ 3 + 55815 * x ^ 2 * y + 283060 * x ^ 2 +
      232033 * x * y + 769895 * x + 387799 * y + 768520
    let M := x ^ 6 + 33 * x ^ 5 + 585 * x ^ 4 + 7190 * x ^ 3 + 55815 * x ^ 2 + 232033 * x + 387799
    (ec50H R).evalCleared Xn Yn D = M ^ 2 * (ec50FifteenTau R).evalPoly x y := by
  dsimp only [ec50H, ec50FifteenTau, WeierstrassModel.evalCleared, WeierstrassModel.evalPoly]
  ring

/-- **Exact `15`-isogeny diamond commutativity (`φ₃' ∘ ψ₅ = ψ₅' ∘ φ₃ : 50E → 50H`):**
both homogenized `x`-coordinate compositions have identical degree-`15` numerator and identical
squared degree-`7` kernel denominator `((x - 2)(x² + x - 1)(x⁴ + 2x³ + 14x² + 13x + 11))²` over
every `[CommRing R]`. -/
-- Ref: [braden-disney-hogg-2022] §2.2
theorem isogeny15_diamond_x_commutes {R : Type*} [CommRing R] (x : R) :
    let d5 := x ^ 2 + x - 1
    let p5 := x ^ 5 + 2 * x ^ 4 + 14 * x ^ 3 - 17 * x ^ 2 - 19 * x - 20
    let numPath1 := p5 * (p5 - 2 * d5 ^ 2) ^ 2 - 125 * p5 * d5 ^ 4 + 875 * d5 ^ 6
    let denPath1 := d5 ^ 2 * (p5 - 2 * d5 ^ 2) ^ 2
    let d3 := x - 2
    let p3 := x ^ 3 - 4 * x ^ 2 + 29 * x - 25
    let d5p := p3 ^ 2 + 11 * p3 * d3 ^ 2 + 29 * d3 ^ 4
    let numPath2 := p3 ^ 5 + 22 * p3 ^ 4 * d3 ^ 2 + 44 * p3 ^ 3 * d3 ^ 4 -
      2077 * p3 ^ 2 * d3 ^ 6 - 17329 * p3 * d3 ^ 8 - 40470 * d3 ^ 10
    let denPath2 := d3 ^ 2 * d5p ^ 2
    let ker15 := (x - 2) * (x ^ 2 + x - 1) * (x ^ 4 + 2 * x ^ 3 + 14 * x ^ 2 + 13 * x + 11)
    numPath1 = numPath2 ∧ denPath1 = ker15 ^ 2 ∧ denPath2 = ker15 ^ 2 := by
  refine ⟨by ring, by ring, by ring⟩

/-- Projective `#E(𝔽_p)` point count (`1` point at infinity + affine solutions mod `p`). -/
def pointCountModP (W : WeierstrassModel ℤ) (p : ℕ) : ℕ :=
  1 + ((List.range p).map fun x =>
    ((List.range p).filter fun y =>
      (W.evalPoly (x : ℤ) (y : ℤ)) % (p : ℤ) == 0).length).sum

/-- Frobenius trace `a_p(E) = p + 1 - #E(𝔽_p)`. -/
def frobTraceModP (W : WeierstrassModel ℤ) (p : ℕ) : ℤ :=
  (p : ℤ) + 1 - (pointCountModP W p : ℤ)

/-- Kronecker/Legendre character `χ₅(p) = (5 / p)` for primes `p ≠ 5`. -/
def kroneckerFive (p : ℕ) : ℤ :=
  if p % 5 == 1 || p % 5 == 4 then 1 else if p % 5 == 2 || p % 5 == 3 then -1 else 0

/-- Good primes `p ∈ [3, 7, 11, 13, 17, 19]` (`p ∤ 50`) share identical Frobenius traces
`[1, 2, -3, -4, -3, 5]` across all four `15`-isogenous curves (`50E, τ₀, 15τ₀, 50H`), while the
twin curve `ec50b1` satisfies `a_p(ec50b1) = χ₅(p) · a_p(50E)` (`[-1, -2, -3, 4, 3, 5]`). -/
theorem conductor50_frobenius_traces_and_twist :
    let ps : List ℕ := [3, 7, 11, 13, 17, 19]
    ps.map (frobTraceModP (ec50E ℤ)) = [1, 2, -3, -4, -3, 5] ∧
      ps.map (frobTraceModP (ec50Tau ℤ)) = ps.map (frobTraceModP (ec50E ℤ)) ∧
      ps.map (frobTraceModP (ec50FifteenTau ℤ)) = ps.map (frobTraceModP (ec50E ℤ)) ∧
      ps.map (frobTraceModP (ec50H ℤ)) = ps.map (frobTraceModP (ec50E ℤ)) ∧
      ps.map (frobTraceModP (ec50b1 ℤ)) =
        ps.map (fun p => kroneckerFive p * frobTraceModP (ec50E ℤ) p) := by
  decide

/-! ## §4 — Constructive Non-Vacuous `Dic₃` (`|Dic₃| = 12`) Carrier (`Su2Generators`) -/

/-- Explicit 12-element carrier `ZMod 6 × Bool` for the binary dihedral / dicyclic group `Dic₃`:
`(k, false)` represents `α^k` and `(k, true)` represents `α^k β`, with `α⁶ = 1`, `β² = α³`, and
`β α = α⁻¹ β`. -/
-- Ref: [leitner2026] Ch. 4 (`def:su2-generators`)
structure Dic3 where
  /-- Cyclic exponent mod `6`. -/
  k : ZMod 6
  /-- Coset bit (`false` for `⟨α⟩`, `true` for `⟨α⟩ β`). -/
  s : Bool
  deriving DecidableEq

namespace Dic3

@[ext]
theorem ext {x y : Dic3} (hk : x.k = y.k) (hs : x.s = y.s) : x = y := by
  cases x; cases y; subst hk hs; rfl

def equivProd : Dic3 ≃ ZMod 6 × Bool where
  toFun x := (x.k, x.s)
  invFun p := ⟨p.1, p.2⟩
  left_inv x := by cases x; rfl
  right_inv p := by cases p; rfl

instance : Fintype Dic3 := Fintype.ofEquiv (ZMod 6 × Bool) equivProd.symm

/-- Exact group order `|Dic₃| = 12`. -/
theorem card_eq_twelve : Fintype.card Dic3 = 12 := by
  rw [Fintype.card_congr equivProd]
  decide

/-- Multiplication on `Dic₃`: `(a, true) * (b, true) = (a - b + 3, false)` encodes `β² = α³ = -I`
(distinguishing `Dic₃` from the dihedral group `D₆`). -/
def mulOp (x y : Dic3) : Dic3 :=
  match x.s, y.s with
  | false, false => ⟨x.k + y.k, false⟩
  | false, true  => ⟨x.k + y.k, true⟩
  | true,  false => ⟨x.k - y.k, true⟩
  | true,  true  => ⟨x.k - y.k + 3, false⟩

def invOp (x : Dic3) : Dic3 :=
  match x.s with
  | false => ⟨-x.k, false⟩
  | true  => ⟨x.k + 3, true⟩

lemma three_add_three_zmod6 : (3 : ZMod 6) + 3 = 0 := by decide
lemma neg_three_eq_three_zmod6 : (-3 : ZMod 6) = 3 := by decide

theorem mul_op_assoc (x y w : Dic3) : mulOp (mulOp x y) w = mulOp x (mulOp y w) := by
  rcases x with ⟨a, false | true⟩ <;>
    rcases y with ⟨b, false | true⟩ <;>
    rcases w with ⟨c, false | true⟩ <;>
    ext <;> simp only [mulOp]
  · ring
  · ring
  · ring
  · ring
  · ring
  · ring
  · ring
  · calc
      a - b + 3 + c = a - (b - c + 3) + (3 + 3) := by ring
      _ = a - (b - c + 3) := by rw [three_add_three_zmod6, add_zero]

theorem one_mul_op (x : Dic3) : mulOp ⟨0, false⟩ x = x := by
  rcases x with ⟨a, false | true⟩ <;> ext <;> simp [mulOp]

theorem mul_op_one (x : Dic3) : mulOp x ⟨0, false⟩ = x := by
  rcases x with ⟨a, false | true⟩ <;> ext <;> simp [mulOp]

theorem inv_mul_op_cancel (x : Dic3) : mulOp (invOp x) x = ⟨0, false⟩ := by
  rcases x with ⟨a, false | true⟩ <;> ext <;> simp only [invOp, mulOp]
  · ring
  · calc
      a + 3 - a + 3 = (3 : ZMod 6) + 3 := by ring
      _ = 0 := three_add_three_zmod6

instance : Group Dic3 where
  mul := mulOp
  one := ⟨0, false⟩
  inv := invOp
  mul_assoc := mul_op_assoc
  one_mul := one_mul_op
  mul_one := mul_op_one
  inv_mul_cancel := inv_mul_op_cancel

/-- Generator `α = (1, false)` (3-cycle lift of order `6`). -/
def alpha : Dic3 := ⟨1, false⟩

/-- Generator `β = (0, true)` (transposition lift of order `4`). -/
def beta : Dic3 := ⟨0, true⟩

/-- Central involution `z = -I = (3, false)` of order `2`. -/
def center : Dic3 := ⟨3, false⟩

theorem center_central (g : Dic3) : center * g = g * center := by
  rcases g with ⟨b, false | true⟩
  · ext <;> simp only [center, HMul.hMul, Mul.mul, mulOp]; ring
  · ext
    · simp only [center, HMul.hMul, Mul.mul, mulOp]
      calc
        (3 : ZMod 6) + b = b - (-3) := by ring
        _ = b - 3 := by rw [neg_three_eq_three_zmod6]
    · rfl

/-- Constructive `QOU.Su2Generators Dic3` witness on the 12-element binary dihedral group. -/
def su2Generators : QOU.Su2Generators Dic3 where
  α := alpha
  β := beta
  z := center
  z_central := center_central
  z_sq := by decide
  α_cubed := by decide
  β_squared := by decide
  dihedral := by decide

/-- Non-vacuity certificate: `z ≠ 1`, `α` has exact order `6` (`α, α², α³ ≠ 1`), `β` has exact
order `4` (`β, β² ≠ 1, β⁴ = 1`), and `Dic₃` is non-abelian (`α β ≠ β α`). -/
theorem dic3_non_vacuity_and_exact_orders :
    center ≠ (1 : Dic3) ∧
      alpha ≠ 1 ∧ alpha ^ 2 ≠ 1 ∧ alpha ^ 3 ≠ 1 ∧ alpha ^ 6 = 1 ∧
      beta ≠ 1 ∧ beta ^ 2 ≠ 1 ∧ beta ^ 4 = 1 ∧
      alpha * beta ≠ beta * alpha := by
  decide

end Dic3

end QOU.BringsSurface.AlgebraicSlice
