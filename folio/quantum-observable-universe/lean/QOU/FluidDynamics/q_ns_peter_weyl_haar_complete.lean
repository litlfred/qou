/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.FluidDynamics.q_ns_component_haar_biorth
import Mathlib.LinearAlgebra.Basis.Basic

set_option autoImplicit false

open scoped BigOperators

/-!
# Complete Peter–Weyl Step 3 on `O_q(SU(2))`: Unit Haar Pairings & Full 4-Quadrant Basis (`qou-kdh5`)

Closes the remaining obligations of bean `qou-kdh5` over a commutative ring `K` and a
unit `q : Kˣ` with every `(q : K)^n − 1`, `n > 0`, a unit. Over a field this says that `q` is not a
root of unity.

1. **Cartan Reduction & Non-Degeneracy Modulo Every Ideal:**
   - Proves `α^a * δ^a = ev q (weightPolyAD q a)` with `weightPolyAD q a = ∏_{j < a} (1 + q^{2j+1} X) ≠ 0`,
     reducing both `(α^a β^m P(ζ)) * (δ^a γ^m Q(ζ))` and `(α^a γ^m P(ζ)) * (δ^a β^m Q(ζ))` to
     `q^{am} • ev q (weightPolyAD q a * X^m * scalePoly (q^{2a}) P * Q)` inside the Cartan block `K[ζ]`.
   - `coeff_mem_of_weight_pairing_mem`: if every pairing of `P` lies in an ideal, so does every
     coefficient of `P` (`cartan_pairing_nondegenerate` over the quotient ring).

2. **The Diagonal Haar Pairings are Units (`∀ a m n : ℕ`), in Both Orders:** the ideal that a
   diagonal pairing generates contains the leading coefficient, a unit.
   - `haarState_compPoly_compPolyDG_diag_isUnit` & `haarState_compPolyDG_compPoly_diag_isUnit`
   - `haarState_compPolyAG_compPolyDB_diag_isUnit` & `haarState_compPolyDB_compPolyAG_diag_isUnit`
   - Plus reverse-order biorthogonality (`n ≠ n' → h(y_n * x_{n'}) = 0`).

3. **Full 4-Quadrant Peter–Weyl Basis & Haar Coordinate Formula (`peterWeylBasis`):**
   - Proves the boundary coincidences `compPoly q a 0 = compPolyAG q a 0`,
     `compPolyDG q 0 m = compPolyAG q 0 m`, `compPolyDB q 0 m = compPoly q 0 m`, and
     `compPolyDG q a 0 = compPolyDB q a 0`.
   - Assembles the disjoint 4-quadrant family `peterWeylVec q : (ℤ × ℤ × ℕ) → OqSU2 K q`
     into a full `K`-basis `peterWeylBasis q hq : Module.Basis (ℤ × ℤ × ℕ) K (OqSU2 K q)` of
     joint torus / `L = X₊X₋` eigenvectors, proving complete Schur biorthogonality across
     `(ℤ × ℤ × ℕ)²` and the exact Haar Fourier–Peter–Weyl coefficient formula.

-- Ref: [woronowicz1987] S. L. Woronowicz, Commun. Math. Phys. 111 (1987), 613–665.
-- Ref: [klimyk-schmudgen1997] A. Klimyk, K. Schmüdgen, Quantum Groups and Their Representations (1997), §4.3.
-/

namespace QOU.FluidDynamics.ComponentLap

open Polynomial Finset
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.HaarFieldInvariance QOU.FluidDynamics.HaarFieldInvarianceFull

section CartanReductionAndDiagonal

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "qi" => (((q⁻¹ : Kˣ) : K))

/-- Scaling endomorphism `P(X) ↦ P(c X)` on `K[X]`. -/
noncomputable def scalePoly (c : K) : K[X] →ₐ[K] K[X] :=
  aeval (C c * X)

theorem scalePoly_comp (c₁ c₂ : K) (P : K[X]) :
    scalePoly c₁ (scalePoly c₂ P) = scalePoly (c₁ * c₂) P := by
  have h : (scalePoly c₁).comp (scalePoly c₂) = scalePoly (c₁ * c₂) := by
    apply Polynomial.algHom_ext
    simp [scalePoly, map_mul, mul_comm c₁ c₂, mul_assoc]
  exact AlgHom.congr_fun h P

theorem scalePoly_one (P : K[X]) : scalePoly (1 : K) P = P := by
  have h : scalePoly (1 : K) = AlgHom.id K K[X] := by
    apply Polynomial.algHom_ext
    simp [scalePoly]
  exact AlgHom.congr_fun h P

theorem coeff_scalePoly (c : K) (P : K[X]) (j : ℕ) : (scalePoly c P).coeff j = P.coeff j * c ^ j := by
  induction P using Polynomial.induction_on' with
  | add P₁ P₂ h₁ h₂ => rw [map_add, coeff_add, h₁, h₂, coeff_add, add_mul]
  | monomial k a =>
      have h : scalePoly c (monomial k a) = monomial k (a * c ^ k) := by
        rw [← C_mul_X_pow_eq_monomial, ← C_mul_X_pow_eq_monomial]
        simp only [scalePoly, map_mul, map_pow, aeval_C, Polynomial.algebraMap_eq, aeval_X]
        ring
      rw [h, coeff_monomial, coeff_monomial]
      split_ifs with hk
      · rw [hk]
      · rw [zero_mul]

/-- Polynomial weight `W_{AD}(X) = ∏_{j < a} (1 + q^{2j+1} X)` such that `α^a δ^a = W_{AD}(ζ)`. -/
noncomputable def weightPolyAD (a : ℕ) : K[X] :=
  ∏ j ∈ range a, (1 + C ((q : K) ^ (2 * j + 1)) * X)

theorem coeff_zero_weightPolyAD (a : ℕ) : (weightPolyAD q a).coeff 0 = 1 := by
  rw [coeff_zero_eq_eval_zero, weightPolyAD, eval_prod]
  simp

/-- `ζ * δ^a = (q²)^a • (δ^a * ζ)`. -/
theorem zeta_delta_pow (a : ℕ) :
    zetaB (R := K) q * δ q ^ a = (((q : K) * q) ^ a) • (δ q ^ a * zetaB q) :=
  skew_pow_right (zeta_delta q) a

/-- `ζ^k * δ^a = ((q²)^a)^k • (δ^a * ζ^k)`. -/
theorem zeta_pow_delta_pow (a k : ℕ) :
    zetaB (R := K) q ^ k * δ q ^ a = ((((q : K) * q) ^ a) ^ k) • (δ q ^ a * zetaB q ^ k) :=
  skew_pow_left (zeta_delta_pow q a) k

/-- Moving `P(ζ)` past `δ^a` scales `X` by `(q²)^a`. -/
theorem ev_mul_delta_pow (a : ℕ) (P : K[X]) :
    ev q P * δ q ^ a = δ q ^ a * ev q (scalePoly (((q : K) * q) ^ a) P) := by
  induction P using Polynomial.induction_on' with
  | add P₁ P₂ h₁ h₂ =>
      rw [map_add, add_mul, h₁, h₂, map_add, map_add, mul_add]
  | monomial k c =>
      have hsc : scalePoly (((q : K) * q) ^ a) (monomial k c) =
          monomial k (c * (((q : K) * q) ^ a) ^ k) := by
        rw [← C_mul_X_pow_eq_monomial, ← C_mul_X_pow_eq_monomial]
        simp only [scalePoly, map_mul, map_pow, aeval_C, Polynomial.algebraMap_eq, aeval_X]
        ring
      rw [ev_monomial, hsc, ev_monomial, smul_mul_assoc, zeta_pow_delta_pow, mul_smul_comm,
        smul_smul]

theorem ev_mul_gamma_pow (m : ℕ) (P : K[X]) :
    ev q P * γ q ^ m = γ q ^ m * ev q P := by
  induction P using Polynomial.induction_on' with
  | add P₁ P₂ h₁ h₂ => rw [map_add, add_mul, h₁, h₂, mul_add]
  | monomial k c =>
      rw [ev_monomial, smul_mul_assoc, mul_smul_comm]
      congr 1
      exact (((gamma_zeta q).pow_pow m k).eq).symm

theorem ev_mul_beta_pow (m : ℕ) (P : K[X]) :
    ev q P * β q ^ m = β q ^ m * ev q P := by
  induction P using Polynomial.induction_on' with
  | add P₁ P₂ h₁ h₂ => rw [map_add, add_mul, h₁, h₂, mul_add]
  | monomial k c =>
      rw [ev_monomial, smul_mul_assoc, mul_smul_comm]
      congr 1
      exact (beta_pow_zeta_pow q m k).symm

/-- **Closed Cartan polynomial formula for `α^a * δ^a`.** -/
theorem alpha_pow_mul_delta_pow_ev (a : ℕ) :
    α (R := K) q ^ a * δ q ^ a = ev q (weightPolyAD q a) := by
  induction a with
  | zero =>
      simp [weightPolyAD]
  | succ a ih =>
      have had : α (R := K) q * δ q = 1 + (q : K) • zetaB q := alpha_delta q
      have hw_succ : weightPolyAD q (a + 1) =
          weightPolyAD q a * (1 + C ((q : K) ^ (2 * a + 1)) * X) := by
        unfold weightPolyAD
        exact prod_range_succ _ a
      calc α q ^ (a + 1) * δ q ^ (a + 1)
          = α q ^ a * ((α q * δ q) * δ q ^ a) := by
              rw [pow_succ, pow_succ']; simp only [mul_assoc]
        _ = α q ^ a * (δ q ^ a + ((q : K) * ((q : K) * q) ^ a) • (δ q ^ a * zetaB q)) := by
              rw [had, add_mul, one_mul, smul_mul_assoc, zeta_delta_pow, smul_smul]
        _ = (α q ^ a * δ q ^ a) * (1 + ((q : K) ^ (2 * a + 1)) • zetaB q) := by
              rw [mul_add, mul_add, mul_one, mul_smul_comm, mul_smul_comm]
              congr 1
              rw [← mul_assoc (α q ^ a) (δ q ^ a) (zetaB q)]
              congr 1
              ring
        _ = ev q (weightPolyAD q (a + 1)) := by
              rw [ih, hw_succ, ← Polynomial.smul_eq_C_mul, map_mul, map_add, map_one, map_smul,
                ← pow_one (X : K[X]), ev_X_pow, pow_one]

theorem beta_pow_mul_gamma_pow_eq_zeta_pow (m : ℕ) :
    β (R := K) q ^ m * γ q ^ m = zetaB q ^ m := by
  unfold zetaB
  exact (((show Commute (β (R := K) q) (γ q) from rel_bg q).mul_pow m)).symm

theorem gamma_pow_mul_beta_pow_eq_zeta_pow (m : ℕ) :
    γ (R := K) q ^ m * β q ^ m = zetaB q ^ m := by
  rw [((show Commute (β (R := K) q) (γ q) from rel_bg q).pow_pow m m).eq.symm,
    beta_pow_mul_gamma_pow_eq_zeta_pow]

theorem beta_pow_mul_delta_pow (a m : ℕ) :
    β (R := K) q ^ m * δ q ^ a = (q : K) ^ (a * m) • (δ q ^ a * β q ^ m) := by
  have h1 : β (R := K) q * δ q ^ a = (q : K) ^ a • (δ q ^ a * β q) :=
    skew_pow_right (rel_bd q) a
  have h2 := skew_pow_left h1 m
  rwa [← pow_mul] at h2

theorem gamma_pow_mul_delta_pow (a m : ℕ) :
    γ (R := K) q ^ m * δ q ^ a = (q : K) ^ (a * m) • (δ q ^ a * γ q ^ m) := by
  have h1 : γ (R := K) q * δ q ^ a = (q : K) ^ a • (δ q ^ a * γ q) :=
    skew_pow_right (rel_gd q) a
  have h2 := skew_pow_left h1 m
  rwa [← pow_mul] at h2

/-- **Reduction of `(α^a β^m P(ζ)) * (δ^a γ^m Q(ζ))` to the Cartan block `K[ζ]`.** -/
theorem dualProduct_AB_DG_eq_ev (a m : ℕ) (P Q : K[X]) :
    (α (R := K) q ^ a * β q ^ m * ev q P) * (δ q ^ a * γ q ^ m * ev q Q) =
      (q : K) ^ (a * m) •
        ev q (weightPolyAD q a * X ^ m * scalePoly (((q : K) * q) ^ a) P * Q) := by
  have hmove : ev q P * (δ q ^ a * γ q ^ m) =
      (δ q ^ a * γ q ^ m) * ev q (scalePoly (((q : K) * q) ^ a) P) := by
    rw [← mul_assoc, ev_mul_delta_pow, mul_assoc, ev_mul_gamma_pow, mul_assoc]
  have hhead : (α (R := K) q ^ a * β q ^ m) * (δ q ^ a * γ q ^ m) =
      (q : K) ^ (a * m) • ev q (weightPolyAD q a * X ^ m) := by
    calc (α q ^ a * β q ^ m) * (δ q ^ a * γ q ^ m)
        = α q ^ a * ((β q ^ m * δ q ^ a) * γ q ^ m) := by simp only [mul_assoc]
      _ = (q : K) ^ (a * m) • ((α q ^ a * δ q ^ a) * (β q ^ m * γ q ^ m)) := by
            rw [beta_pow_mul_delta_pow, smul_mul_assoc, mul_smul_comm]; simp only [mul_assoc]
      _ = (q : K) ^ (a * m) • ev q (weightPolyAD q a * X ^ m) := by
            rw [alpha_pow_mul_delta_pow_ev, beta_pow_mul_gamma_pow_eq_zeta_pow, ← ev_X_pow,
              ← map_mul]
  calc (α q ^ a * β q ^ m * ev q P) * (δ q ^ a * γ q ^ m * ev q Q)
      = (α q ^ a * β q ^ m) * (ev q P * (δ q ^ a * γ q ^ m)) * ev q Q := by
          simp only [mul_assoc]
    _ = ((α q ^ a * β q ^ m) * (δ q ^ a * γ q ^ m)) *
          ev q (scalePoly (((q : K) * q) ^ a) P) * ev q Q := by
          rw [hmove]; simp only [mul_assoc]
    _ = (q : K) ^ (a * m) •
          ev q (weightPolyAD q a * X ^ m * scalePoly (((q : K) * q) ^ a) P * Q) := by
          rw [hhead, smul_mul_assoc, smul_mul_assoc, ← map_mul, ← map_mul]

/-- **Reduction of `(α^a γ^m P(ζ)) * (δ^a β^m Q(ζ))` to the Cartan block `K[ζ]`.** -/
theorem dualProduct_AG_DB_eq_ev (a m : ℕ) (P Q : K[X]) :
    (α (R := K) q ^ a * γ q ^ m * ev q P) * (δ q ^ a * β q ^ m * ev q Q) =
      (q : K) ^ (a * m) •
        ev q (weightPolyAD q a * X ^ m * scalePoly (((q : K) * q) ^ a) P * Q) := by
  have hmove : ev q P * (δ q ^ a * β q ^ m) =
      (δ q ^ a * β q ^ m) * ev q (scalePoly (((q : K) * q) ^ a) P) := by
    rw [← mul_assoc, ev_mul_delta_pow, mul_assoc, ev_mul_beta_pow, mul_assoc]
  have hhead : (α (R := K) q ^ a * γ q ^ m) * (δ q ^ a * β q ^ m) =
      (q : K) ^ (a * m) • ev q (weightPolyAD q a * X ^ m) := by
    calc (α q ^ a * γ q ^ m) * (δ q ^ a * β q ^ m)
        = α q ^ a * ((γ q ^ m * δ q ^ a) * β q ^ m) := by simp only [mul_assoc]
      _ = (q : K) ^ (a * m) • ((α q ^ a * δ q ^ a) * (γ q ^ m * β q ^ m)) := by
            rw [gamma_pow_mul_delta_pow, smul_mul_assoc, mul_smul_comm]; simp only [mul_assoc]
      _ = (q : K) ^ (a * m) • ev q (weightPolyAD q a * X ^ m) := by
            rw [alpha_pow_mul_delta_pow_ev, gamma_pow_mul_beta_pow_eq_zeta_pow, ← ev_X_pow,
              ← map_mul]
  calc (α q ^ a * γ q ^ m * ev q P) * (δ q ^ a * β q ^ m * ev q Q)
      = (α q ^ a * γ q ^ m) * (ev q P * (δ q ^ a * β q ^ m)) * ev q Q := by
          simp only [mul_assoc]
    _ = ((α q ^ a * γ q ^ m) * (δ q ^ a * β q ^ m)) *
          ev q (scalePoly (((q : K) * q) ^ a) P) * ev q Q := by
          rw [hmove]; simp only [mul_assoc]
    _ = (q : K) ^ (a * m) •
          ev q (weightPolyAD q a * X ^ m * scalePoly (((q : K) * q) ^ a) P * Q) := by
          rw [hhead, smul_mul_assoc, smul_mul_assoc, ← map_mul, ← map_mul]

/-- If `h` maps `W_a X^m P(cX) Q` into an ideal for every `Q`, with `c` a unit, then the
coefficients of `P` lie in that ideal: `W_a` has constant coefficient `1`. -/
theorem coeff_mem_of_weight_pairing_mem (hu : ∀ m : ℕ, IsUnit (1 - ((q : K) * q) ^ (m + 1)))
    (I : Ideal K) (a m : ℕ) (P : K[X])
    (h : ∀ Q : K[X], haarState q
      (ev q (weightPolyAD q a * X ^ m * scalePoly (((q : K) * q) ^ a) P * Q)) ∈ I) (j : ℕ) :
    P.coeff j ∈ I := by
  have h1 := coeff_mem_of_haarState_mem q hu I
    (weightPolyAD q a * X ^ m * scalePoly (((q : K) * q) ^ a) P) fun i => by
      simpa [ev, map_mul, map_pow] using h (X ^ i)
  have h2 := coeff_mem_of_mul_mem I (W := weightPolyAD q a * X ^ m) (n := m)
    (fun k hk => by rw [coeff_mul_X_pow', if_neg (by omega)])
    (by simp [coeff_mul_X_pow', coeff_zero_weightPolyAD])
    (P := scalePoly (((q : K) * q) ^ a) P) (fun k => by rw [mul_comm]; exact h1 k) j
  rw [coeff_scalePoly] at h2
  exact (Ideal.mul_unit_mem_iff_mem I (((q.isUnit.mul q.isUnit).pow a).pow j)).1 h2

/-- Torus invariance of `ev q P`. -/
theorem torus_ev (u v : Kˣ) (P : K[X]) :
    torusScaleAlgHom q u v (ev q P) = ev q P := by
  induction P using Polynomial.induction_on' with
  | add P₁ P₂ h₁ h₂ => rw [map_add, map_add, h₁, h₂]
  | monomial k c =>
      rw [ev_monomial, map_smul, map_pow, torus_zeta]

/-- Modular automorphism action on `α^a β^m P(ζ)` (`σ(x) = (q⁻²)^a • x`). -/
theorem modularAut_ab_ev (a m : ℕ) (P : K[X]) :
    modularAut q (α (R := K) q ^ a * β q ^ m * ev q P) =
      (((q⁻¹ ^ 2 : Kˣ) : K) ^ a) • (α q ^ a * β q ^ m * ev q P) := by
  unfold modularAut
  rw [map_mul, map_mul, map_pow, map_pow, torus_ev]
  simp [torusScaleAlgHom, smul_pow]

/-- Modular automorphism action on `α^a γ^m P(ζ)` (`σ(x) = (q⁻²)^a • x`). -/
theorem modularAut_ag_ev (a m : ℕ) (P : K[X]) :
    modularAut q (α (R := K) q ^ a * γ q ^ m * ev q P) =
      (((q⁻¹ ^ 2 : Kˣ) : K) ^ a) • (α q ^ a * γ q ^ m * ev q P) := by
  unfold modularAut
  rw [map_mul, map_mul, map_pow, map_pow, torus_ev]
  simp [torusScaleAlgHom, smul_pow]

section UnitDiagonal

variable (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1))
include hq

/-- Every `1 − q^{2(m+1)}` is a unit. -/
theorem one_sub_sq_pow_isUnit (m : ℕ) : IsUnit (1 - ((q : K) * q) ^ (m + 1)) := by
  have h := (hq (2 * (m + 1)) (by omega)).neg
  rwa [neg_sub, pow_mul, pow_two] at h

/-- **Modular swap identity for `AB ↔ DG`:** reversing multiplication order multiplies `haarState`
by the unit `(q²)^a`. -/
theorem haarState_AB_DG_comm (a m : ℕ) (P Q : K[X]) :
    haarState q ((α q ^ a * β q ^ m * ev q P) * (δ q ^ a * γ q ^ m * ev q Q)) =
      (((q⁻¹ ^ 2 : Kˣ) : K) ^ a) *
        haarState q ((δ q ^ a * γ q ^ m * ev q Q) * (α q ^ a * β q ^ m * ev q P)) := by
  have hmod := haarState_modular q
    (qSqNum_isUnit_of_not_root q hq)
    (α q ^ a * β q ^ m * ev q P) (δ q ^ a * γ q ^ m * ev q Q)
  rw [modularAut_ab_ev, mul_smul_comm, map_smul, smul_eq_mul] at hmod
  exact hmod

/-- **Modular swap identity for `AG ↔ DB`.** -/
theorem haarState_AG_DB_comm (a m : ℕ) (P Q : K[X]) :
    haarState q ((α q ^ a * γ q ^ m * ev q P) * (δ q ^ a * β q ^ m * ev q Q)) =
      (((q⁻¹ ^ 2 : Kˣ) : K) ^ a) *
        haarState q ((δ q ^ a * β q ^ m * ev q Q) * (α q ^ a * γ q ^ m * ev q P)) := by
  have hmod := haarState_modular q
    (qSqNum_isUnit_of_not_root q hq)
    (α q ^ a * γ q ^ m * ev q P) (δ q ^ a * β q ^ m * ev q Q)
  rw [modularAut_ag_ev, mul_smul_comm, map_smul, smul_eq_mul] at hmod
  exact hmod

/-- **Reverse-order Haar biorthogonality, `δ^a γ^m ↔ α^a β^m` (`n ≠ n'`).** -/
theorem haarState_compPolyDG_compPoly (a m : ℕ) {n n' : ℕ} (hnn : n ≠ n') :
    haarState q ((δ q ^ a * γ q ^ m * ev q (compPolyDG q a m n)) *
      (α q ^ a * β q ^ m * ev q (compPoly q a m n'))) = 0 := by
  have hcomm := haarState_AB_DG_comm q hq a m (compPoly q a m n') (compPolyDG q a m n)
  rw [haarState_compPoly_compPolyDG q hq a m hnn] at hcomm
  exact ((q⁻¹ ^ 2 : Kˣ).isUnit.pow a).mul_right_eq_zero.1 hcomm.symm

/-- **Reverse-order Haar biorthogonality, `δ^a β^m ↔ α^a γ^m` (`n ≠ n'`).** -/
theorem haarState_compPolyDB_compPolyAG (a m : ℕ) {n n' : ℕ} (hnn : n ≠ n') :
    haarState q ((δ q ^ a * β q ^ m * ev q (compPolyDB q a m n)) *
      (α q ^ a * γ q ^ m * ev q (compPolyAG q a m n'))) = 0 := by
  have hcomm := haarState_AG_DB_comm q hq a m (compPolyAG q a m n') (compPolyDB q a m n)
  rw [haarState_compPolyAG_compPolyDB q hq a m hnn] at hcomm
  exact ((q⁻¹ ^ 2 : Kˣ).isUnit.pow a).mul_right_eq_zero.1 hcomm.symm

/-- **Unit diagonal Haar pairing, `α^a β^m ↔ δ^a γ^m`, for ALL `a, m, n : ℕ` (`qou-kdh5`).** -/
theorem haarState_compPoly_compPolyDG_diag_isUnit (a m n : ℕ) :
    IsUnit (haarState q ((α q ^ a * β q ^ m * ev q (compPoly q a m n)) *
      (δ q ^ a * γ q ^ m * ev q (compPolyDG q a m n)))) := by
  refine isUnit_of_forall_ideal fun I h0 => ?_
  have hall : ∀ Q : K[X],
      haarState q ((α q ^ a * β q ^ m * ev q (compPoly q a m n)) *
        (δ q ^ a * γ q ^ m * ev q Q)) ∈ I := by
    intro Q
    have hQ : Q ∈ Submodule.span K (Set.range (compPolyDG q a m)) := by
      rw [compPolyDG_span q (jk_sq_isUnit q hq) a m]; trivial
    induction hQ using Submodule.span_induction with
    | mem x hx =>
        obtain ⟨k, rfl⟩ := hx
        by_cases hkn : k = n
        · subst hkn; exact h0
        · rw [haarState_compPoly_compPolyDG q hq a m hkn]; exact I.zero_mem
    | zero => simp
    | add x y _ _ hx hy => rw [map_add, mul_add, mul_add, map_add]; exact I.add_mem hx hy
    | smul c x _ hx => rw [map_smul, mul_smul_comm, mul_smul_comm, map_smul]; exact I.mul_mem_left c hx
  have hmem := coeff_mem_of_weight_pairing_mem q (one_sub_sq_pow_isUnit q hq) I a m (compPoly q a m n)
    (fun Q => by
      have hQ := hall Q
      rw [dualProduct_AB_DG_eq_ev, map_smul, smul_eq_mul] at hQ
      exact (Ideal.unit_mul_mem_iff_mem I (q.isUnit.pow _)).1 hQ) n
  exact ⟨_, hmem, coeff_compPoly_isUnit q (jk_sq_isUnit q hq) a m n⟩

/-- **Unit reverse-order diagonal Haar pairing, `δ^a γ^m ↔ α^a β^m`, for ALL `a, m, n : ℕ`.** -/
theorem haarState_compPolyDG_compPoly_diag_isUnit (a m n : ℕ) :
    IsUnit (haarState q ((δ q ^ a * γ q ^ m * ev q (compPolyDG q a m n)) *
      (α q ^ a * β q ^ m * ev q (compPoly q a m n)))) := by
  refine isUnit_of_mul_isUnit_right (x := ((q⁻¹ ^ 2 : Kˣ) : K) ^ a) ?_
  rw [← haarState_AB_DG_comm q hq]
  exact haarState_compPoly_compPolyDG_diag_isUnit q hq a m n

/-- **Unit diagonal Haar pairing, `α^a γ^m ↔ δ^a β^m`, for ALL `a, m, n : ℕ` (`qou-kdh5`).** -/
theorem haarState_compPolyAG_compPolyDB_diag_isUnit (a m n : ℕ) :
    IsUnit (haarState q ((α q ^ a * γ q ^ m * ev q (compPolyAG q a m n)) *
      (δ q ^ a * β q ^ m * ev q (compPolyDB q a m n)))) := by
  refine isUnit_of_forall_ideal fun I h0 => ?_
  have hall : ∀ Q : K[X],
      haarState q ((α q ^ a * γ q ^ m * ev q (compPolyAG q a m n)) *
        (δ q ^ a * β q ^ m * ev q Q)) ∈ I := by
    intro Q
    have hQ : Q ∈ Submodule.span K (Set.range (compPolyDB q a m)) := by
      rw [compPolyDB_span q (jk_sq_isUnit q hq) a m]; trivial
    induction hQ using Submodule.span_induction with
    | mem x hx =>
        obtain ⟨k, rfl⟩ := hx
        by_cases hkn : k = n
        · subst hkn; exact h0
        · rw [haarState_compPolyAG_compPolyDB q hq a m hkn]; exact I.zero_mem
    | zero => simp
    | add x y _ _ hx hy => rw [map_add, mul_add, mul_add, map_add]; exact I.add_mem hx hy
    | smul c x _ hx => rw [map_smul, mul_smul_comm, mul_smul_comm, map_smul]; exact I.mul_mem_left c hx
  have hmem := coeff_mem_of_weight_pairing_mem q (one_sub_sq_pow_isUnit q hq) I a m (compPolyAG q a m n)
    (fun Q => by
      have hQ := hall Q
      rw [dualProduct_AG_DB_eq_ev, map_smul, smul_eq_mul] at hQ
      exact (Ideal.unit_mul_mem_iff_mem I (q.isUnit.pow _)).1 hQ) n
  exact ⟨_, hmem, coeff_compPolyAG_isUnit q (jk_sq_isUnit q hq) a m n⟩

/-- **Unit reverse-order diagonal Haar pairing, `δ^a β^m ↔ α^a γ^m`, for ALL `a, m, n : ℕ`.** -/
theorem haarState_compPolyDB_compPolyAG_diag_isUnit (a m n : ℕ) :
    IsUnit (haarState q ((δ q ^ a * β q ^ m * ev q (compPolyDB q a m n)) *
      (α q ^ a * γ q ^ m * ev q (compPolyAG q a m n)))) := by
  refine isUnit_of_mul_isUnit_right (x := ((q⁻¹ ^ 2 : Kˣ) : K) ^ a) ?_
  rw [← haarState_AG_DB_comm q hq]
  exact haarState_compPolyAG_compPolyDB_diag_isUnit q hq a m n

end UnitDiagonal

/-! ## Boundary Coincidences & Full 4-Quadrant Peter–Weyl Basis Assembly (`qou-kdh5`) -/

theorem compPoly_eq_compPolyAG_zero (a n : ℕ) :
    compPoly q a 0 n = compPolyAG q a 0 n := by
  have hd : cdiag q (a + 0) 0 = cdiag q a 0 := by funext k; simp
  have hL : LcAG q a 0 = Lc q a 0 := by
    apply LinearMap.ext
    intro P
    induction P using Polynomial.induction_on' with
    | add P₁ P₂ h₁ h₂ => rw [map_add, map_add, h₁, h₂]
    | monomial k c =>
        rw [LcAG, bidiag_monomial, Lc_monomial]
        cases k with
        | zero => simp [clapX, bidiagX]
        | succ j => simp [clapX, bidiagX, csub, csubAG]
  simp only [compPoly, compPolyAG, hL, hd]

theorem compPolyDG_eq_compPolyAG_zero (m n : ℕ) :
    compPolyDG q 0 m n = compPolyAG q 0 m n := by
  have hd : cdiag q (0 + m) 0 = cdiag q m 0 := by funext k; simp
  have hL : LcAG q 0 m = LcDG q 0 m := by simp [LcAG, LcDG]
  simp only [compPolyDG, compPolyAG, hL, hd]

theorem compPolyDB_eq_compPoly_zero (m n : ℕ) :
    compPolyDB q 0 m n = compPoly q 0 m n := by
  have hd : cdiag q 0 (0 + m) = cdiag q 0 m := by funext k; simp
  have hL : LcDB q 0 m = Lc q 0 m := by
    apply LinearMap.ext
    intro P
    induction P using Polynomial.induction_on' with
    | add P₁ P₂ h₁ h₂ => rw [map_add, map_add, h₁, h₂]
    | monomial k c =>
        rw [LcDB, bidiag_monomial, Lc_monomial]
        cases k with
        | zero => simp [clapX, bidiagX]
        | succ j => simp [clapX, bidiagX]
  simp only [compPolyDB, compPoly, hL, hd]

theorem compPolyDG_eq_compPolyDB_zero (a n : ℕ) :
    compPolyDG q a 0 n = compPolyDB q a 0 n := by
  have hd : cdiag q 0 (a + 0) = cdiag q 0 a := by funext k; simp
  have hs : csubAG q 0 = csub q 0 := by funext k; simp [csub, csubAG]
  have hL : LcDG q a 0 = LcDB q a 0 := by simp [LcDG, LcDB, hs]
  simp only [compPolyDG, compPolyDB, hL, hd]

/-- Full Peter–Weyl index `(w₁, w₂, n) ∈ ℤ × ℤ × ℕ` labeling torus weights `(w₁, w₂)` and
radial Casimir degree `n`. -/
abbrev PWIdx : Type := ℤ × ℤ × ℕ

/-- Dual Peter–Weyl index `(-w₁, -w₂, n)` carrying opposite torus weights and matching radial `n`. -/
def peterWeylDualIdx (idx : PWIdx) : PWIdx :=
  (-idx.1, -idx.2.1, idx.2.2)

/-- Disjoint 4-quadrant Peter–Weyl eigenvector `ψ_{(w₁, w₂, n)} ∈ O_q(SU(2))`:
- `0 ≤ w₁, 0 ≤ w₂`: `α^{w₁} β^{w₂} p^{(w₁, w₂)}_n(ζ)`;
- `0 ≤ w₁, w₂ < 0`: `α^{w₁} γ^{-w₂} p^{(w₁, -w₂), γ}_n(ζ)`;
- `w₁ < 0, 0 ≤ w₂`: `δ^{-w₁} β^{w₂} p^{(-w₁, w₂), δβ}_n(ζ)`;
- `w₁ < 0, w₂ < 0`: `δ^{-w₁} γ^{-w₂} p^{(-w₁, -w₂), δγ}_n(ζ)`. -/
noncomputable def peterWeylVec (idx : PWIdx) : OqSU2 K q :=
  let w₁ := idx.1
  let w₂ := idx.2.1
  let n := idx.2.2
  if 0 ≤ w₁ then
    if 0 ≤ w₂ then
      α q ^ w₁.natAbs * β q ^ w₂.natAbs * ev q (compPoly q w₁.natAbs w₂.natAbs n)
    else
      α q ^ w₁.natAbs * γ q ^ w₂.natAbs * ev q (compPolyAG q w₁.natAbs w₂.natAbs n)
  else
    if 0 ≤ w₂ then
      δ q ^ w₁.natAbs * β q ^ w₂.natAbs * ev q (compPolyDB q w₁.natAbs w₂.natAbs n)
    else
      δ q ^ w₁.natAbs * γ q ^ w₂.natAbs * ev q (compPolyDG q w₁.natAbs w₂.natAbs n)

/-- Eigenvalue of `L = X₊X₋` on `peterWeylVec q idx`. -/
noncomputable def peterWeylEigen (idx : PWIdx) : K :=
  let w₁ := idx.1
  let w₂ := idx.2.1
  let n := idx.2.2
  if 0 ≤ w₁ then
    if 0 ≤ w₂ then cdiag q w₁.natAbs w₂.natAbs n
    else cdiag q (w₁.natAbs + w₂.natAbs) 0 n
  else
    if 0 ≤ w₂ then cdiag q 0 (w₁.natAbs + w₂.natAbs) n
    else cdiag q w₂.natAbs w₁.natAbs n

/-- **Every `peterWeylVec q idx` is an `L = X₊X₋` eigenvector.** -/
theorem lap_peterWeylVec (idx : PWIdx) :
    lap q (peterWeylVec q idx) = peterWeylEigen q idx • peterWeylVec q idx := by
  rcases idx with ⟨w₁, w₂, n⟩
  unfold peterWeylVec peterWeylEigen
  dsimp only
  split_ifs
  · exact lap_compPoly q _ _ _
  · exact lap_compPolyAG q _ _ _
  · exact lap_compPolyDB q _ _ _
  · exact lap_compPolyDG q _ _ _

/-- **Exact torus covariance `θ_{u,v}(ψ_{(w₁,w₂,n)}) = (u^{w₁} v^{w₂}) • ψ_{(w₁,w₂,n)}`.** -/
theorem torus_peterWeylVec (u v : Kˣ) (idx : PWIdx) :
    torusScaleAlgHom q u v (peterWeylVec q idx) =
      ((u ^ idx.1 * v ^ idx.2.1 : Kˣ) : K) • peterWeylVec q idx := by
  rcases idx with ⟨w₁, w₂, n⟩
  unfold peterWeylVec
  dsimp only
  split_ifs with hw₁ hw₂ hw₂'
  · have e₁ : (u ^ w₁ : Kˣ) = u ^ w₁.natAbs := by
      rw [← zpow_natCast, Int.natAbs_of_nonneg hw₁]
    have e₂ : (v ^ w₂ : Kˣ) = v ^ w₂.natAbs := by
      rw [← zpow_natCast, Int.natAbs_of_nonneg hw₂]
    rw [map_mul, map_mul, map_pow, map_pow, torus_ev, e₁, e₂]
    simp [torusScaleAlgHom, smul_pow]
    rw [smul_smul, mul_comm]
  · have e₁ : (u ^ w₁ : Kˣ) = u ^ w₁.natAbs := by
      rw [← zpow_natCast, Int.natAbs_of_nonneg hw₁]
    have e₂ : (v ^ w₂ : Kˣ) = (v⁻¹) ^ w₂.natAbs := by
      have hw : w₂ = -(w₂.natAbs : ℤ) := by omega
      conv_lhs => rw [hw, zpow_neg, zpow_natCast, ← inv_pow]
    rw [map_mul, map_mul, map_pow, map_pow, torus_ev, e₁, e₂]
    simp [torusScaleAlgHom, smul_pow]
    rw [smul_smul, mul_comm]
  · have e₁ : (u ^ w₁ : Kˣ) = (u⁻¹) ^ w₁.natAbs := by
      have hw : w₁ = -(w₁.natAbs : ℤ) := by omega
      conv_lhs => rw [hw, zpow_neg, zpow_natCast, ← inv_pow]
    have e₂ : (v ^ w₂ : Kˣ) = v ^ w₂.natAbs := by
      rw [← zpow_natCast, Int.natAbs_of_nonneg hw₂']
    rw [map_mul, map_mul, map_pow, map_pow, torus_ev, e₁, e₂]
    simp [torusScaleAlgHom, smul_pow]
    rw [smul_smul, mul_comm]
  · have e₁ : (u ^ w₁ : Kˣ) = (u⁻¹) ^ w₁.natAbs := by
      have hw : w₁ = -(w₁.natAbs : ℤ) := by omega
      conv_lhs => rw [hw, zpow_neg, zpow_natCast, ← inv_pow]
    have e₂ : (v ^ w₂ : Kˣ) = (v⁻¹) ^ w₂.natAbs := by
      have hw : w₂ = -(w₂.natAbs : ℤ) := by omega
      conv_lhs => rw [hw, zpow_neg, zpow_natCast, ← inv_pow]
    rw [map_mul, map_mul, map_pow, map_pow, torus_ev, e₁, e₂]
    simp [torusScaleAlgHom, smul_pow]
    rw [smul_smul, mul_comm]

private lemma peterWeylVec_dual_cases (w₁ w₂ : ℤ) (n' : ℕ) :
    (0 ≤ w₁ ∧ 0 ≤ w₂ →
      peterWeylVec q (-w₁, -w₂, n') =
        δ q ^ w₁.natAbs * γ q ^ w₂.natAbs * ev q (compPolyDG q w₁.natAbs w₂.natAbs n')) ∧
    (0 ≤ w₁ ∧ w₂ < 0 →
      peterWeylVec q (-w₁, -w₂, n') =
        δ q ^ w₁.natAbs * β q ^ w₂.natAbs * ev q (compPolyDB q w₁.natAbs w₂.natAbs n')) ∧
    (w₁ < 0 ∧ 0 ≤ w₂ →
      peterWeylVec q (-w₁, -w₂, n') =
        α q ^ w₁.natAbs * γ q ^ w₂.natAbs * ev q (compPolyAG q w₁.natAbs w₂.natAbs n')) ∧
    (w₁ < 0 ∧ w₂ < 0 →
      peterWeylVec q (-w₁, -w₂, n') =
        α q ^ w₁.natAbs * β q ^ w₂.natAbs * ev q (compPoly q w₁.natAbs w₂.natAbs n')) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rintro ⟨hw₁, hw₂⟩
    rcases eq_or_lt_of_le hw₁ with rfl | hw₁pos <;> rcases eq_or_lt_of_le hw₂ with rfl | hw₂pos
    · unfold peterWeylVec
      simp [compPolyDG_eq_compPolyDB_zero, compPolyDB_eq_compPoly_zero]
    · have h1 : (0 : ℤ) ≤ -(0 : ℤ) := by omega
      have h2 : ¬(0 ≤ -w₂) := by omega
      unfold peterWeylVec; dsimp only
      simp only [if_pos h1, if_neg h2, Int.natAbs_neg, Int.natAbs_zero, pow_zero, one_mul,
        compPolyDG_eq_compPolyAG_zero]
    · have h1 : ¬(0 ≤ -w₁) := by omega
      have h2 : (0 : ℤ) ≤ -(0 : ℤ) := by omega
      unfold peterWeylVec; dsimp only
      simp only [if_neg h1, if_pos h2, Int.natAbs_neg, Int.natAbs_zero, pow_zero, mul_one,
        compPolyDG_eq_compPolyDB_zero]
    · have h1 : ¬(0 ≤ -w₁) := by omega
      have h2 : ¬(0 ≤ -w₂) := by omega
      unfold peterWeylVec; dsimp only
      simp only [if_neg h1, if_neg h2, Int.natAbs_neg]
  · rintro ⟨hw₁, hw₂⟩
    have h2 : 0 ≤ -w₂ := by omega
    rcases eq_or_lt_of_le hw₁ with rfl | hw₁pos
    · have h1 : (0 : ℤ) ≤ -(0 : ℤ) := by omega
      unfold peterWeylVec; dsimp only
      simp only [if_pos h1, if_pos h2, Int.natAbs_neg, Int.natAbs_zero, pow_zero, one_mul,
        compPolyDB_eq_compPoly_zero]
    · have h1 : ¬(0 ≤ -w₁) := by omega
      unfold peterWeylVec; dsimp only
      simp only [if_neg h1, if_pos h2, Int.natAbs_neg]
  · rintro ⟨hw₁, hw₂⟩
    have h1 : 0 ≤ -w₁ := by omega
    rcases eq_or_lt_of_le hw₂ with rfl | hw₂pos
    · have h2 : (0 : ℤ) ≤ -(0 : ℤ) := by omega
      unfold peterWeylVec; dsimp only
      simp only [if_pos h1, if_pos h2, Int.natAbs_neg, Int.natAbs_zero, pow_zero, mul_one,
        compPoly_eq_compPolyAG_zero]
    · have h2 : ¬(0 ≤ -w₂) := by omega
      unfold peterWeylVec; dsimp only
      simp only [if_pos h1, if_neg h2, Int.natAbs_neg]
  · rintro ⟨hw₁, hw₂⟩
    have h1 : 0 ≤ -w₁ := by omega
    have h2 : 0 ≤ -w₂ := by omega
    unfold peterWeylVec; dsimp only
    simp only [if_pos h1, if_pos h2, Int.natAbs_neg]

private lemma mul_ev_mem_peterWeyl_span {u : OqSU2 K q} {F : ℕ → K[X]}
    (hspan : Submodule.span K (Set.range F) = ⊤)
    (hmem : ∀ n : ℕ, u * ev q (F n) ∈ Submodule.span K (Set.range (peterWeylVec q)))
    (P : K[X]) :
    u * ev q P ∈ Submodule.span K (Set.range (peterWeylVec q)) := by
  have hP : P ∈ Submodule.span K (Set.range F) := by rw [hspan]; trivial
  induction hP using Submodule.span_induction with
  | mem x hx =>
      obtain ⟨n, rfl⟩ := hx
      exact hmem n
  | zero => simp
  | add x y _ _ hx hy =>
      rw [map_add, mul_add]
      exact Submodule.add_mem _ hx hy
  | smul c x _ hx =>
      rw [map_smul, mul_smul_comm]
      exact Submodule.smul_mem _ c hx

section FullPeterWeylAssembly

variable (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1))
include hq

/-- **Full Peter–Weyl Schur Biorthogonality (`idx' ≠ peterWeylDualIdx idx`):**
any two `peterWeylVec` modes that are not exact duals (`(-w₁, -w₂, n)`) have zero Haar product. -/
theorem haarState_peterWeylVec_eq_zero_of_ne_dual {idx idx' : PWIdx}
    (hne : idx' ≠ peterWeylDualIdx idx) :
    haarState q (peterWeylVec q idx * peterWeylVec q idx') = 0 := by
  rcases idx with ⟨w₁, w₂, n⟩
  rcases idx' with ⟨w₁', w₂', n'⟩
  by_cases hw₁_sum : w₁ + w₁' ≠ 0
  · have ht := haarState_torus q q 1 (peterWeylVec q (w₁, w₂, n) * peterWeylVec q (w₁', w₂', n'))
    rw [map_mul, torus_peterWeylVec, torus_peterWeylVec, smul_mul_smul_comm, map_smul,
      smul_eq_mul] at ht
    simp only [one_zpow, mul_one, ← Units.val_mul, ← zpow_add] at ht
    have hlin : (((q ^ (w₁ + w₁') : Kˣ) : K) - 1) *
        haarState q (peterWeylVec q (w₁, w₂, n) * peterWeylVec q (w₁', w₂', n')) = 0 := by
      linear_combination ht
    exact (zpow_sub_one_isUnit q hq hw₁_sum).mul_right_eq_zero.1 hlin
  · push_neg at hw₁_sum
    by_cases hw₂_sum : w₂ + w₂' ≠ 0
    · have ht := haarState_torus q 1 q (peterWeylVec q (w₁, w₂, n) * peterWeylVec q (w₁', w₂', n'))
      rw [map_mul, torus_peterWeylVec, torus_peterWeylVec, smul_mul_smul_comm, map_smul,
        smul_eq_mul] at ht
      simp only [one_zpow, one_mul, ← Units.val_mul, ← zpow_add] at ht
      have hlin : (((q ^ (w₂ + w₂') : Kˣ) : K) - 1) *
          haarState q (peterWeylVec q (w₁, w₂, n) * peterWeylVec q (w₁', w₂', n')) = 0 := by
        linear_combination ht
      exact (zpow_sub_one_isUnit q hq hw₂_sum).mul_right_eq_zero.1 hlin
    · push_neg at hw₂_sum
      have hw₁_eq : w₁' = -w₁ := by omega
      have hw₂_eq : w₂' = -w₂ := by omega
      subst hw₁_eq; subst hw₂_eq
      have hnn : n' ≠ n := by
        intro heq
        apply hne
        simp [peterWeylDualIdx, heq]
      rcases peterWeylVec_dual_cases q w₁ w₂ n' with ⟨c1, c2, c3, c4⟩
      by_cases h1 : 0 ≤ w₁ <;> by_cases h2 : 0 ≤ w₂
      · rw [c1 ⟨h1, h2⟩]
        unfold peterWeylVec; simp only [if_pos h1, if_pos h2]
        exact haarState_compPoly_compPolyDG q hq w₁.natAbs w₂.natAbs hnn
      · have h2lt : w₂ < 0 := not_le.mp h2
        rw [c2 ⟨h1, h2lt⟩]
        unfold peterWeylVec; simp only [if_pos h1, if_neg h2]
        exact haarState_compPolyAG_compPolyDB q hq w₁.natAbs w₂.natAbs hnn
      · have h1lt : w₁ < 0 := not_le.mp h1
        rw [c3 ⟨h1lt, h2⟩]
        unfold peterWeylVec; simp only [if_neg h1, if_pos h2]
        exact haarState_compPolyDB_compPolyAG q hq w₁.natAbs w₂.natAbs hnn.symm
      · have h1lt : w₁ < 0 := not_le.mp h1
        have h2lt : w₂ < 0 := not_le.mp h2
        rw [c4 ⟨h1lt, h2lt⟩]
        unfold peterWeylVec; simp only [if_neg h1, if_neg h2]
        exact haarState_compPolyDG_compPoly q hq w₁.natAbs w₂.natAbs hnn.symm

/-- **Full Peter–Weyl Diagonal Pairings are Units (`∀ idx : PWIdx`):**
every `peterWeylVec q idx` has a unit Haar pairing with `peterWeylVec q (peterWeylDualIdx idx)`. -/
theorem haarState_peterWeylVec_dual_isUnit (idx : PWIdx) :
    IsUnit (haarState q (peterWeylVec q idx * peterWeylVec q (peterWeylDualIdx idx))) := by
  rcases idx with ⟨w₁, w₂, n⟩
  unfold peterWeylDualIdx; dsimp only
  rcases peterWeylVec_dual_cases q w₁ w₂ n with ⟨c1, c2, c3, c4⟩
  by_cases h1 : 0 ≤ w₁ <;> by_cases h2 : 0 ≤ w₂
  · rw [c1 ⟨h1, h2⟩]
    unfold peterWeylVec; simp only [if_pos h1, if_pos h2]
    exact haarState_compPoly_compPolyDG_diag_isUnit q hq w₁.natAbs w₂.natAbs n
  · have h2lt : w₂ < 0 := not_le.mp h2
    rw [c2 ⟨h1, h2lt⟩]
    unfold peterWeylVec; simp only [if_pos h1, if_neg h2]
    exact haarState_compPolyAG_compPolyDB_diag_isUnit q hq w₁.natAbs w₂.natAbs n
  · have h1lt : w₁ < 0 := not_le.mp h1
    rw [c3 ⟨h1lt, h2⟩]
    unfold peterWeylVec; simp only [if_neg h1, if_pos h2]
    exact haarState_compPolyDB_compPolyAG_diag_isUnit q hq w₁.natAbs w₂.natAbs n
  · have h1lt : w₁ < 0 := not_le.mp h1
    have h2lt : w₂ < 0 := not_le.mp h2
    rw [c4 ⟨h1lt, h2lt⟩]
    unfold peterWeylVec; simp only [if_neg h1, if_neg h2]
    exact haarState_compPolyDG_compPoly_diag_isUnit q hq w₁.natAbs w₂.natAbs n

/-- **Linear independence of the full 4-quadrant Peter–Weyl family**, proved directly from
Haar Schur biorthogonality and the unit diagonal pairings. -/
theorem peterWeyl_linearIndependent :
    LinearIndependent K (peterWeylVec q) := by
  rw [linearIndependent_iff']
  intro s c hsum i hi
  have hpair := congrArg (fun x => haarState q (x * peterWeylVec q (peterWeylDualIdx i))) hsum
  simp only [sum_mul, map_sum, smul_mul_assoc, map_smul, smul_eq_mul, zero_mul, map_zero] at hpair
  rw [sum_eq_single i] at hpair
  · exact (haarState_peterWeylVec_dual_isUnit q hq i).mul_left_eq_zero.1 hpair
  · intro j _ hji
    have hne : peterWeylDualIdx i ≠ peterWeylDualIdx j := by
      intro heq
      apply hji
      rcases i with ⟨w₁, w₂, n⟩
      rcases j with ⟨w₁', w₂', n'⟩
      simp only [peterWeylDualIdx, Prod.mk.injEq, neg_inj] at heq
      rcases heq with ⟨rfl, rfl, rfl⟩
      rfl
    rw [haarState_peterWeylVec_eq_zero_of_ne_dual q hq hne, mul_zero]
  · intro hnotmem
    exact absurd hi hnotmem

/-- **Spanning of `O_q(SU(2))` by the full 4-quadrant Peter–Weyl family (`peterWeyl_span`).** -/
theorem peterWeyl_span :
    Submodule.span K (Set.range (peterWeylVec q)) = ⊤ := by
  have hp := jk_sq_isUnit q hq
  rw [eq_top_iff, ← pbwMono_span (R := K) q, Submodule.span_le]
  rintro _ ⟨⟨a_int, b, c⟩, rfl⟩
  rw [SetLike.mem_coe]
  rcases le_or_gt 0 a_int with ha | ha <;> rcases le_or_gt c b with hbc | hbc
  · obtain ⟨a, rfl⟩ := Int.eq_ofNat_of_zero_le ha
    obtain ⟨m, rfl⟩ : ∃ m, b = m + c := ⟨b - c, by omega⟩
    have hmono : pbwMono (R := K) q ((a : ℤ), m + c, c) = α q ^ a * β q ^ m * ev q (X ^ c) := by
      rw [pbwMono_nat, monoA, monoY, pow_add, mul_assoc (β q ^ m),
        beta_pow_mul_gamma_pow_eq_zeta_pow, ev_X_pow, mul_assoc]
    rw [hmono]
    refine mul_ev_mem_peterWeyl_span q (compPoly_span q hp a m) (fun n => ?_) (X ^ c)
    refine Submodule.subset_span ⟨((a : ℤ), (m : ℤ), n), ?_⟩
    unfold peterWeylVec; simp
  · obtain ⟨a, rfl⟩ := Int.eq_ofNat_of_zero_le ha
    obtain ⟨m, rfl⟩ : ∃ m, c = (m + 1) + b := ⟨c - b - 1, by omega⟩
    have hmono : pbwMono (R := K) q ((a : ℤ), b, (m + 1) + b) =
        α q ^ a * γ q ^ (m + 1) * ev q (X ^ b) := by
      rw [pbwMono_nat, monoA, monoY, add_comm (m + 1) b, pow_add,
        ← mul_assoc (β q ^ b), beta_pow_mul_gamma_pow_eq_zeta_pow, ev_X_pow]
      have hcomm : zetaB (R := K) q ^ b * γ q ^ (m + 1) = γ q ^ (m + 1) * zetaB q ^ b :=
        (((gamma_zeta q).pow_pow (m + 1) b).eq).symm
      rw [hcomm, mul_assoc]
    rw [hmono]
    refine mul_ev_mem_peterWeyl_span q (compPolyAG_span q hp a (m + 1)) (fun n => ?_) (X ^ b)
    refine Submodule.subset_span ⟨((a : ℤ), -((m + 1 : ℕ) : ℤ), n), ?_⟩
    have hneg : ¬(0 ≤ -((m + 1 : ℕ) : ℤ)) := by omega
    unfold peterWeylVec; dsimp only
    simp only [Nat.cast_nonneg, if_pos, if_neg hneg, Int.natAbs_neg, Int.natAbs_natCast]
  · obtain ⟨a, ha_eq⟩ : ∃ a, a_int = -((a + 1 : ℕ) : ℤ) := ⟨(-a_int).toNat - 1, by omega⟩
    subst ha_eq
    obtain ⟨m, rfl⟩ : ∃ m, b = m + c := ⟨b - c, by omega⟩
    have hmono : pbwMono (R := K) q (-((a + 1 : ℕ) : ℤ), m + c, c) =
        δ q ^ (a + 1) * β q ^ m * ev q (X ^ c) := by
      rw [pbwMono_neg_nat, monoD, monoY, pow_add (β q) m c, mul_assoc (β q ^ m) (β q ^ c) (γ q ^ c),
        beta_pow_mul_gamma_pow_eq_zeta_pow, ev_X_pow, ← mul_assoc (δ q ^ (a + 1))]
    rw [hmono]
    refine mul_ev_mem_peterWeyl_span q (compPolyDB_span q hp (a + 1) m) (fun n => ?_) (X ^ c)
    refine Submodule.subset_span ⟨(-((a + 1 : ℕ) : ℤ), (m : ℤ), n), ?_⟩
    have hneg : ¬(0 ≤ -((a + 1 : ℕ) : ℤ)) := by omega
    unfold peterWeylVec; dsimp only
    simp only [if_neg hneg, Nat.cast_nonneg, if_pos, Int.natAbs_neg, Int.natAbs_natCast]
  · obtain ⟨a, ha_eq⟩ : ∃ a, a_int = -((a + 1 : ℕ) : ℤ) := ⟨(-a_int).toNat - 1, by omega⟩
    subst ha_eq
    obtain ⟨m, rfl⟩ : ∃ m, c = (m + 1) + b := ⟨c - b - 1, by omega⟩
    have hmono : pbwMono (R := K) q (-((a + 1 : ℕ) : ℤ), b, (m + 1) + b) =
        δ q ^ (a + 1) * γ q ^ (m + 1) * ev q (X ^ b) := by
      rw [pbwMono_neg_nat, monoD, monoY, add_comm (m + 1) b, pow_add (γ q) b (m + 1),
        ← mul_assoc (β q ^ b) (γ q ^ b) (γ q ^ (m + 1)), beta_pow_mul_gamma_pow_eq_zeta_pow, ev_X_pow]
      have hcomm : zetaB (R := K) q ^ b * γ q ^ (m + 1) = γ q ^ (m + 1) * zetaB q ^ b :=
        (((gamma_zeta q).pow_pow (m + 1) b).eq).symm
      rw [hcomm, ← mul_assoc (δ q ^ (a + 1))]
    rw [hmono]
    refine mul_ev_mem_peterWeyl_span q (compPolyDG_span q hp (a + 1) (m + 1)) (fun n => ?_) (X ^ b)
    refine Submodule.subset_span ⟨(-((a + 1 : ℕ) : ℤ), -((m + 1 : ℕ) : ℤ), n), ?_⟩
    have hneg1 : ¬(0 ≤ -((a + 1 : ℕ) : ℤ)) := by omega
    have hneg2 : ¬(0 ≤ -((m + 1 : ℕ) : ℤ)) := by omega
    unfold peterWeylVec; dsimp only
    simp only [if_neg hneg1, if_neg hneg2, Int.natAbs_neg, Int.natAbs_natCast]

/-- **Full Peter–Weyl Basis of `O_q(SU(2))` (`qou-kdh5`):**
the disjoint 4-quadrant `L`-eigenbasis `peterWeylVec q` forms a `K`-basis of `O_q(SU(2))`. -/
noncomputable def peterWeylBasis : Module.Basis PWIdx K (OqSU2 K q) :=
  Module.Basis.mk (peterWeyl_linearIndependent q hq) (by rw [peterWeyl_span q hq])

@[simp]
theorem peterWeylBasis_apply (idx : PWIdx) :
    peterWeylBasis q hq idx = peterWeylVec q idx :=
  Module.Basis.mk_apply _ _ idx

/-- **Explicit Haar Fourier–Peter–Weyl Coordinate Projection Formula:**
every element `f ∈ O_q(SU(2))` expands in `peterWeylBasis` with `idx`-th coordinate equal to
`h(f * ψ_{dual(idx)}) · h(ψ_{idx} * ψ_{dual(idx)})⁻¹`. -/
theorem peterWeylBasis_repr_apply (f : OqSU2 K q) (idx : PWIdx) :
    (peterWeylBasis q hq).repr f idx =
      haarState q (f * peterWeylVec q (peterWeylDualIdx idx)) *
        Ring.inverse (haarState q (peterWeylVec q idx * peterWeylVec q (peterWeylDualIdx idx))) := by
  have hrepr : ∑ i ∈ ((peterWeylBasis q hq).repr f).support,
      (peterWeylBasis q hq).repr f i • peterWeylVec q i = f := by
    have h := (peterWeylBasis q hq).linearCombination_repr f
    rw [Finsupp.linearCombination_apply, Finsupp.sum] at h
    simpa only [peterWeylBasis_apply] using h
  have hpair := congrArg (fun x => haarState q (x * peterWeylVec q (peterWeylDualIdx idx))) hrepr.symm
  simp only [sum_mul, map_sum, smul_mul_assoc, map_smul, smul_eq_mul] at hpair
  by_cases hmem : idx ∈ ((peterWeylBasis q hq).repr f).support
  · rw [sum_eq_single idx] at hpair
    · rw [hpair, Ring.mul_inverse_cancel_right _ _ (haarState_peterWeylVec_dual_isUnit q hq idx)]
    · intro j _ hji
      have hne : peterWeylDualIdx idx ≠ peterWeylDualIdx j := by
        intro heq
        apply hji
        rcases idx with ⟨w₁, w₂, n⟩
        rcases j with ⟨w₁', w₂', n'⟩
        simp only [peterWeylDualIdx, Prod.mk.injEq, neg_inj] at heq
        rcases heq with ⟨rfl, rfl, rfl⟩
        rfl
      rw [haarState_peterWeylVec_eq_zero_of_ne_dual q hq hne, mul_zero]
    · intro hnot; exact absurd hmem hnot
  · have hzero : (peterWeylBasis q hq).repr f idx = 0 := Finsupp.notMem_support_iff.mp hmem
    have hsum0 : ∑ j ∈ ((peterWeylBasis q hq).repr f).support,
        (peterWeylBasis q hq).repr f j *
          haarState q (peterWeylVec q j * peterWeylVec q (peterWeylDualIdx idx)) = 0 := by
      apply sum_eq_zero
      intro j hj
      have hji : j ≠ idx := fun heq => hmem (heq ▸ hj)
      have hne : peterWeylDualIdx idx ≠ peterWeylDualIdx j := by
        intro heq
        apply hji
        rcases idx with ⟨w₁, w₂, n⟩
        rcases j with ⟨w₁', w₂', n'⟩
        simp only [peterWeylDualIdx, Prod.mk.injEq, neg_inj] at heq
        rcases heq with ⟨rfl, rfl, rfl⟩
        rfl
      rw [haarState_peterWeylVec_eq_zero_of_ne_dual q hq hne, mul_zero]
    rw [hsum0] at hpair
    rw [hzero, hpair, zero_mul]

end FullPeterWeylAssembly

/-- **Every item of the eigenbasis page.** Let every `qⁿ − 1`, `n ≥ 1`, be a unit. For each
`(w₁, w₂, n)` there is a polynomial `p` of degree `n` with a unit as top coefficient such that the
vector `v = f p(ζ)` is an eigenvector of `L` with the stated eigenvalue, and the torus scales it by
`u^{w₁} v^{w₂}`. The vectors form a basis; the Haar functional pairs each with its dual only, by a
unit; and every element is the sum of its Haar coefficients times the basis vectors. -/
theorem peterWeyl_every_item (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1)) :
    (∀ (w₁ w₂ : ℤ) (n : ℕ), ∃ p : K[X], p.degree ≤ n ∧ IsUnit (p.coeff n) ∧
      peterWeylVec q (w₁, w₂, n) =
        (if 0 ≤ w₁ then α q ^ w₁.natAbs else δ q ^ w₁.natAbs) *
          (if 0 ≤ w₂ then β q ^ w₂.natAbs else γ q ^ w₂.natAbs) * ev q p) ∧
    (∀ (w₁ w₂ : ℤ) (n : ℕ), lap q (peterWeylVec q (w₁, w₂, n)) =
      (if 0 ≤ w₁ then
        if 0 ≤ w₂ then
          (∑ i ∈ range (w₁.natAbs + n), (qi * qi) ^ i) *
            ∑ i ∈ range (w₂.natAbs + n + 1), ((q : K) * q) ^ i
        else (∑ i ∈ range (w₁.natAbs + w₂.natAbs + n), (qi * qi) ^ i) *
            ∑ i ∈ range (n + 1), ((q : K) * q) ^ i
      else
        if 0 ≤ w₂ then
          (∑ i ∈ range n, (qi * qi) ^ i) *
            ∑ i ∈ range (w₁.natAbs + w₂.natAbs + n + 1), ((q : K) * q) ^ i
        else (∑ i ∈ range (w₂.natAbs + n), (qi * qi) ^ i) *
            ∑ i ∈ range (w₁.natAbs + n + 1), ((q : K) * q) ^ i) •
        peterWeylVec q (w₁, w₂, n)) ∧
    (∀ (u v : Kˣ) (w₁ w₂ : ℤ) (n : ℕ), torusScaleAlgHom q u v (peterWeylVec q (w₁, w₂, n)) =
      ((u ^ w₁ * v ^ w₂ : Kˣ) : K) • peterWeylVec q (w₁, w₂, n)) ∧
    (∃ b : Module.Basis (ℤ × ℤ × ℕ) K (OqSU2 K q), ∀ i, b i = peterWeylVec q i) ∧
    (∀ (w₁ w₂ : ℤ) (n : ℕ) (k : ℤ × ℤ × ℕ), k ≠ (-w₁, -w₂, n) →
      haarState q (peterWeylVec q (w₁, w₂, n) * peterWeylVec q k) = 0) ∧
    (∀ (w₁ w₂ : ℤ) (n : ℕ),
      IsUnit (haarState q (peterWeylVec q (w₁, w₂, n) * peterWeylVec q (-w₁, -w₂, n)))) ∧
    (∀ x : OqSU2 K q, x = ∑ᶠ i : ℤ × ℤ × ℕ,
      (haarState q (x * peterWeylVec q (-i.1, -i.2.1, i.2.2)) *
        Ring.inverse (haarState q (peterWeylVec q i * peterWeylVec q (-i.1, -i.2.1, i.2.2)))) •
          peterWeylVec q i) := by
  have hu : ∀ n : ℕ, IsUnit (jk ((q : K) * q) (n + 1)) := jk_sq_isUnit q hq
  refine ⟨fun w₁ w₂ n => ?_, fun w₁ w₂ n => ?_, fun u v w₁ w₂ n => torus_peterWeylVec q u v _,
    ⟨peterWeylBasis q hq, peterWeylBasis_apply q hq⟩,
    fun w₁ w₂ n k hk => haarState_peterWeylVec_eq_zero_of_ne_dual q hq hk,
    fun w₁ w₂ n => haarState_peterWeylVec_dual_isUnit q hq (w₁, w₂, n), fun x => ?_⟩
  · have deg : ∀ {p : K[X]}, p ∈ degreeLT K (n + 1) → p.degree ≤ n := fun {p} h =>
      degree_le_iff_coeff_zero _ _ |>.2 fun m hm => coeff_eq_zero_of_degree_lt
        ((mem_degreeLT.1 h).trans_le (by exact_mod_cast hm))
    unfold peterWeylVec
    dsimp only
    split_ifs
    · exact ⟨_, deg (compPoly_mem q _ _ n), coeff_compPoly_isUnit q hu _ _ n, rfl⟩
    · exact ⟨_, deg (compPolyAG_mem q _ _ n), coeff_compPolyAG_isUnit q hu _ _ n, rfl⟩
    · exact ⟨_, deg (compPolyDB_mem q _ _ n), coeff_compPolyDB_isUnit q hu _ _ n, rfl⟩
    · exact ⟨_, deg (compPolyDG_mem q _ _ n), coeff_compPolyDG_isUnit q hu _ _ n, rfl⟩
  · rw [lap_peterWeylVec]
    congr 1
    unfold peterWeylEigen cdiag
    simp only [jk, zero_add]
  · have h := (peterWeylBasis q hq).linearCombination_repr x
    rw [Finsupp.linearCombination_apply] at h
    conv_lhs => rw [← h]
    rw [Finsupp.sum, finsum_eq_sum_of_support_subset (s := ((peterWeylBasis q hq).repr x).support)]
    · refine sum_congr rfl fun i _ => ?_
      rw [peterWeylBasis_repr_apply, peterWeylBasis_apply]; rfl
    · intro i hi
      rw [Finset.mem_coe, Finsupp.mem_support_iff, peterWeylBasis_repr_apply]
      intro h0
      exact hi (by
        change (_ * Ring.inverse _) • _ = (0 : OqSU2 K q)
        have : haarState q (x * peterWeylVec q (-i.1, -i.2.1, i.2.2)) * Ring.inverse (haarState q
          (peterWeylVec q i * peterWeylVec q (-i.1, -i.2.1, i.2.2))) = 0 := h0
        rw [this, zero_smul])

end CartanReductionAndDiagonal

end QOU.FluidDynamics.ComponentLap
