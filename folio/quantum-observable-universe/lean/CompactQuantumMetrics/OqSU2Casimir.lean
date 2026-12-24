import CompactQuantumMetrics.OqSU2PeterWeylStar
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition

/-!
# The quantum Casimir on `O_q(SU(2))`

`E = X₊` and `F = X₋` are the left-invariant fields, and `K` is the torus action
`(α, β, γ, δ) ↦ (q⁻¹α, qβ, q⁻¹γ, qδ)` on columns. The Casimir operator of `U_q(sl₂)` is

`Δ_q = q K⁻¹FE + (q⁻¹K + qK⁻¹ − q − q⁻¹) / (q − q⁻¹)²`.

* `casimir_spinCoeff`: `Δ_q D^n_ij = λ_n D^n_ij`, where
  `λ_n = (q^{n+1} + q^{−n−1} − q − q⁻¹) / (q − q⁻¹)²`;
* `casimirEigenvalue_eq`: at `q = s²`, `λ_n = [n/2]_q [n/2 + 1]_q` with
  `[k/2]_q = (s^k − s^{−k}) / (s² − s^{−2})`;
* `casimir_eigen_iff`: the `λ_n`-eigenspace is spanned by the `D^n_ij`, and `finrank_eigenspace` gives its
  rank `(n+1)²`;
* `casimir_leftInvOp`, `casimir_leftConv`: `Δ_q` commutes with left and right translations;
* `casimir_symmetric`: `h((Δ_q x)* y) = h(x* Δ_q y)`.

The spin is `j = n/2`, so the first two results give the eigenvalue `[j]_q [j+1]_q`.

## Proof

`FE D^n_{i,j+1} = μ_j D^n_{i,j+1}` with `μ_j = step q n j`, and `K D^n_ij = q^{2j−n} D^n_ij`. So
`Δ_q` is diagonal, and the eigenvalue does not depend on `j` because
`q^{n−2j−1} μ_j (q − q⁻¹)² = q^{n+1} + q^{−n−1} − q^{2j+1−n} − q^{n−2j−1}`. For `m ≠ n` the
difference `λ_m − λ_n` is a unit times `(q^{m−n} − 1)(q^{m+n+2} − 1)`, hence a unit.

Base ring: any commutative ring, `q` a unit, `q^k − 1` a unit for `k > 0`.

-- Ref: [klimyk-schmudgen1997] §3.1, §4.2
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2.SpinCorep

open TensorProduct Finset
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.HaarFieldInvarianceFull QOU.FluidDynamics.HaarCoproductInvariance
open QOU.Mass.QuantumSl2.Alg

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "A" => OqSU2 K q
local notation "qi" => (((q⁻¹ : Kˣ) : K))

/-- The Casimir operator `Δ_q = q K⁻¹FE + (q⁻¹K + qK⁻¹ − q − q⁻¹) / (q − q⁻¹)²`. -/
noncomputable def casimir : A →ₗ[K] A :=
  (q : K) • ((torusScaleAlgHom q q q⁻¹).toLinearMap ∘ₗ fieldMinus q ∘ₗ fieldPlus q) +
    Ring.inverse (((q : K) - qi) ^ 2) •
      (qi • (torusScaleAlgHom q q⁻¹ q).toLinearMap + (q : K) • (torusScaleAlgHom q q q⁻¹).toLinearMap -
        ((q : K) + qi) • LinearMap.id)

theorem casimir_apply (x : A) :
    casimir q x = (q : K) • torusScaleAlgHom q q q⁻¹ (fieldMinus q (fieldPlus q x)) +
      Ring.inverse (((q : K) - qi) ^ 2) •
        (qi • torusScaleAlgHom q q⁻¹ q x + (q : K) • torusScaleAlgHom q q q⁻¹ x -
          ((q : K) + qi) • x) := rfl

/-- `λ_n = (q^{n+1} + q^{−n−1} − q − q⁻¹) / (q − q⁻¹)²`. -/
noncomputable def casimirEigenvalue (n : ℕ) : K :=
  Ring.inverse (((q : K) - qi) ^ 2) * ((q : K) ^ (n + 1) + qi ^ (n + 1) - ((q : K) + qi))

/-- `q · μ_j · q^{m−j−1} (q − q⁻¹)²`, for `n = j + m + 1`. -/
theorem step_mul_sq (j m : ℕ) :
    (q : K) * (step q (j + m + 1) j * ((q : K) ^ m * qi ^ (j + 1))) * ((q : K) - qi) ^ 2 =
      (q : K) ^ (j + m + 2) + qi ^ (j + m + 2) - ((q : K) ^ j * qi ^ m + (q : K) ^ m * qi ^ j) := by
  have hqq : (q : K) * qi = 1 := by simp
  have ha : (q : K) ^ j * qi ^ j = 1 := by rw [← mul_pow, hqq, one_pow]
  have hb : (q : K) ^ m * qi ^ m = 1 := by rw [← mul_pow, hqq, one_pow]
  have h1 : jk (qi * qi) (m + 1) * (qi * qi - 1) = (qi * qi) ^ (m + 1) - 1 := geom_sum_mul _ _
  have h2 : jk (qi * qi) (j + 1) * (qi * qi - 1) = (qi * qi) ^ (j + 1) - 1 := geom_sum_mul _ _
  have h3 : ((q : K) - qi) ^ 2 = (q : K) ^ 2 * (qi * qi - 1) ^ 2 := by
    linear_combination (-(q : K) * qi ^ 3 - qi ^ 2 + 2 * (q : K) * qi) * hqq
  have h4 : (q : K) * (step q (j + m + 1) j * ((q : K) ^ m * qi ^ (j + 1))) * ((q : K) - qi) ^ 2 =
      (q : K) ^ j * (q : K) ^ m * (q : K) ^ 2 * ((q : K) ^ j * qi ^ j) * ((q : K) * qi) *
        ((jk (qi * qi) (m + 1) * (qi * qi - 1)) * (jk (qi * qi) (j + 1) * (qi * qi - 1))) := by
    rw [step, show j + m + 1 - j = m + 1 by omega, h3]
    ring
  rw [h4, h1, h2, ha, hqq, mul_one, mul_one, mul_pow, mul_pow, pow_succ qi m, pow_succ qi j,
    show j + m + 2 = j + (m + 2) by omega]
  simp only [pow_add]
  generalize (q : K) ^ j = a at *
  generalize qi ^ j = a' at *
  generalize (q : K) ^ m = b at *
  generalize qi ^ m = b' at *
  generalize qi = p at *
  generalize (q : K) = x at *
  clear h1 h2 h3 h4
  grind

variable (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1))

include hq

theorem isUnit_sq : IsUnit (((q : K) - qi) ^ 2) := by
  have h : (q : K) - qi = qi * ((q : K) ^ 2 - 1) := by
    have hqq : (q : K) * qi = 1 := by simp
    linear_combination (-(q : K)) * hqq
  rw [h]
  exact ((q⁻¹).isUnit.mul (hq 2 (by omega))).pow 2

/-- **The matrix coefficients are eigenvectors of the Casimir**: `Δ_q D^n_ij = λ_n D^n_ij`. -/
theorem casimir_spinCoeff {n j : ℕ} (i : ℕ) (hj : j ≤ n) :
    casimir q (spinCoeff q n i j) = casimirEigenvalue q n • spinCoeff q n i j := by
  have hqq : (q : K) * qi = 1 := by simp
  have hu := Ring.inverse_mul_cancel _ (isUnit_sq q hq)
  have w1 : ((wt q⁻¹ q n i j : Kˣ) : K) = qi ^ n * (q : K) ^ (2 * j) := by
    simp only [wt, Units.val_mul, Units.val_pow_eq_pow_val, inv_inv]
    rw [show qi * (q : K) = 1 by rw [mul_comm]; exact hqq, one_pow, mul_one, ← sq, ← pow_mul]
  have w2 : ((wt q q⁻¹ n i j : Kˣ) : K) = (q : K) ^ n * qi ^ (2 * j) := by
    simp only [wt, Units.val_mul, Units.val_pow_eq_pow_val, inv_inv]
    rw [hqq, one_pow, mul_one, ← sq, ← pow_mul]
  rw [casimir_apply, torus_spinCoeff, torus_spinCoeff, w1, w2]
  rcases j with _ | j
  · rw [fieldPlus_spinCoeff_zero, map_zero, map_zero, smul_zero, zero_add, smul_smul, smul_smul,
      ← add_smul, ← sub_smul, smul_smul, casimirEigenvalue]
    congr 1; ring
  · obtain ⟨m, rfl⟩ : ∃ m, n = j + m + 1 := ⟨n - j - 1, by omega⟩
    rw [fieldPlus_spinCoeff, map_smul, fieldMinus_spinCoeff, map_smul, torus_spinCoeff, w2, smul_smul,
      smul_smul, smul_smul, smul_smul, ← add_smul, ← sub_smul, smul_smul, ← add_smul,
      casimirEigenvalue]
    congr 1
    have h := step_mul_sq q j m
    have ha : (q : K) ^ j * qi ^ j = 1 := by rw [← mul_pow, hqq, one_pow]
    have e2 : (q : K) ^ (j + m + 1) * qi ^ (2 * (j + 1)) = (q : K) ^ m * qi ^ (j + 1) := by
      have : (q : K) ^ (j + m + 1) * qi ^ (2 * (j + 1)) =
        ((q : K) ^ j * qi ^ j) * ((q : K) * qi) * ((q : K) ^ m * qi ^ (j + 1)) := by ring
      rw [this, ha, hqq, one_mul, one_mul]
    have e1 : qi ^ (j + m + 1) * (q : K) ^ (2 * (j + 1)) = qi ^ m * (q : K) ^ (j + 1) := by
      have : qi ^ (j + m + 1) * (q : K) ^ (2 * (j + 1)) =
        ((q : K) ^ j * qi ^ j) * ((q : K) * qi) * (qi ^ m * (q : K) ^ (j + 1)) := by ring
      rw [this, ha, hqq, one_mul, one_mul]
    rw [e1, e2]
    have e3 : qi * (qi ^ m * (q : K) ^ (j + 1)) = (q : K) ^ j * qi ^ m := by
      linear_combination (q : K) ^ j * qi ^ m * hqq
    have e4 : (q : K) * ((q : K) ^ m * qi ^ (j + 1)) = (q : K) ^ m * qi ^ j := by
      linear_combination (q : K) ^ m * qi ^ j * hqq
    rw [e3, e4]
    linear_combination Ring.inverse (((q : K) - qi) ^ 2) * h -
      (q : K) * (step q (j + m + 1) j * ((q : K) ^ m * qi ^ (j + 1))) * hu

theorem casimir_spinBasis (x : SpinIdx) :
    casimir q (spinBasis q hq x) = casimirEigenvalue q x.1 • spinBasis q hq x := by
  rw [spinBasis_apply]
  exact casimir_spinCoeff q hq _ (Nat.lt_succ_iff.1 x.2.2.2)

omit hq in
/-- **The eigenvalue is `[j]_q [j+1]_q` at spin `j = n/2`**: at the parameter `q = s²`, with
`[k/2]_q = (s^k − s^{−k}) / (s² − s^{−2})`, `λ_n = [n/2]_q [n/2 + 1]_q`. -/
theorem casimirEigenvalue_eq (s : Kˣ) (n : ℕ) :
    casimirEigenvalue (s ^ 2) n =
      (Ring.inverse ((s : K) ^ 2 - ((s⁻¹ : Kˣ) : K) ^ 2) * ((s : K) ^ n - ((s⁻¹ : Kˣ) : K) ^ n)) *
        (Ring.inverse ((s : K) ^ 2 - ((s⁻¹ : Kˣ) : K) ^ 2) *
          ((s : K) ^ (n + 2) - ((s⁻¹ : Kˣ) : K) ^ (n + 2))) := by
  have hss : (s : K) * ((s⁻¹ : Kˣ) : K) = 1 := by simp
  have hsn : (s : K) ^ n * ((s⁻¹ : Kˣ) : K) ^ n = 1 := by rw [← mul_pow, hss, one_pow]
  have h1 : ((s ^ 2 : Kˣ) : K) = (s : K) ^ 2 := Units.val_pow_eq_pow_val _ _
  have h2 : (((s ^ 2)⁻¹ : Kˣ) : K) = ((s⁻¹ : Kˣ) : K) ^ 2 := by
    rw [← inv_pow, Units.val_pow_eq_pow_val]
  rw [casimirEigenvalue, h1, h2, sq (_ - _), Ring.mul_inverse_rev]
  have h3 : ((s : K) ^ n - ((s⁻¹ : Kˣ) : K) ^ n) * ((s : K) ^ (n + 2) - ((s⁻¹ : Kˣ) : K) ^ (n + 2)) =
      ((s : K) ^ 2) ^ (n + 1) + (((s⁻¹ : Kˣ) : K) ^ 2) ^ (n + 1) -
        ((s : K) ^ 2 + ((s⁻¹ : Kˣ) : K) ^ 2) := by
    linear_combination (-(s : K) ^ 2 - ((s⁻¹ : Kˣ) : K) ^ 2) * hsn
  rw [← h3]
  ring

/-- The eigenvalues of different spins differ by a unit. -/
theorem isUnit_eigenvalue_sub {m n : ℕ} (h : n < m) :
    IsUnit (casimirEigenvalue q m - casimirEigenvalue q n) := by
  have hqq : (q : K) * qi = 1 := by simp
  obtain ⟨d, rfl⟩ : ∃ d, m = n + d := ⟨m - n, by omega⟩
  have e : casimirEigenvalue q (n + d) - casimirEigenvalue q n =
      Ring.inverse (((q : K) - qi) ^ 2) *
        (qi ^ (n + d + 1) * (((q : K) ^ d - 1) * ((q : K) ^ (n + d + n + 2) - 1))) := by
    have ha : (q : K) ^ (n + 1) * qi ^ (n + 1) = 1 := by rw [← mul_pow, hqq, one_pow]
    have hb : (q : K) ^ d * qi ^ d = 1 := by rw [← mul_pow, hqq, one_pow]
    rw [casimirEigenvalue, casimirEigenvalue, ← mul_sub]
    congr 1
    rw [show n + d + 1 = (n + 1) + d by omega, show n + d + n + 2 = (n + 1) + (n + 1) + d by omega]
    simp only [pow_add _ (n + 1) d, pow_add _ (n + 1 + (n + 1)) d, pow_add _ (n + 1) (n + 1)]
    generalize (q : K) ^ (n + 1) = a at *
    generalize qi ^ (n + 1) = a' at *
    generalize (q : K) ^ d = b at *
    generalize qi ^ d = b' at *
    grind
  rw [e]
  exact (isUnit_sq q hq).ringInverse.mul (((q⁻¹).isUnit.pow _).mul
    ((hq d (by omega)).mul (hq _ (by omega))))

/-- **The `λ_n`-eigenspace of the Casimir is spanned by the spin-`n/2` matrix coefficients.** -/
theorem casimir_eigen_iff (n : ℕ) (x : A) :
    casimir q x = casimirEigenvalue q n • x ↔
      x ∈ Submodule.span K (Set.range fun p : Fin (n + 1) × Fin (n + 1) =>
        spinCoeff q n p.1 p.2) := by
  constructor
  · intro h
    set B := spinBasis q hq with hB
    have hr : ∀ I : SpinIdx, B.repr (casimir q x) I = casimirEigenvalue q I.1 * B.repr x I := by
      intro I
      conv_lhs => rw [← B.linearCombination_repr x, Finsupp.linearCombination_apply, Finsupp.sum]
      simp only [map_sum, map_smul, hB, casimir_spinBasis, Module.Basis.repr_self]
      rw [Finsupp.finset_sum_apply, Finset.sum_eq_single I]
      · simp [mul_comm]
      · intro J _ hJ
        simp [hJ]
      · intro hI
        rw [Finsupp.notMem_support_iff.1 hI]
        simp
    rw [← B.linearCombination_repr x, Finsupp.linearCombination_apply, Finsupp.sum]
    refine Submodule.sum_mem _ fun I _ => ?_
    by_cases hI : I.1 = n
    · obtain ⟨m, p⟩ := I
      simp only at hI
      subst hI
      refine Submodule.smul_mem _ _ (Submodule.subset_span ⟨p, ?_⟩)
      rw [hB, spinBasis_apply]
    · have h1 := hr I
      rw [h, map_smul, Finsupp.smul_apply, smul_eq_mul] at h1
      have h0 : B.repr x I = 0 := by
        rcases Nat.lt_or_gt_of_ne hI with hlt | hlt
        · refine (isUnit_eigenvalue_sub q hq hlt).mul_left_cancel ?_
          linear_combination h1
        · refine (isUnit_eigenvalue_sub q hq hlt).mul_left_cancel ?_
          linear_combination -h1
      rw [h0, zero_smul]
      exact Submodule.zero_mem _
  · intro h
    have hle : Submodule.span K (Set.range fun p : Fin (n + 1) × Fin (n + 1) =>
        spinCoeff q n p.1 p.2) ≤ LinearMap.ker (casimir q - casimirEigenvalue q n • LinearMap.id) := by
      rw [Submodule.span_le]
      rintro _ ⟨p, rfl⟩
      rw [SetLike.mem_coe, LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.smul_apply,
        LinearMap.id_apply, sub_eq_zero]
      exact casimir_spinCoeff q hq _ (Nat.lt_succ_iff.1 p.2.2)
    have := hle h
    rwa [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply,
      sub_eq_zero] at this

/-- The `λ_n`-eigenspace is free of rank `(n+1)²`, that is `(2j+1)²` at spin `j = n/2`. -/
theorem finrank_eigenspace [Nontrivial K] (n : ℕ) :
    Module.finrank K (Submodule.span K (Set.range fun p : Fin (n + 1) × Fin (n + 1) =>
      spinCoeff q n p.1 p.2)) = (n + 1) ^ 2 := by
  have hi : LinearIndependent K fun p : Fin (n + 1) × Fin (n + 1) => spinCoeff q n p.1 p.2 :=
    (linearIndependent_spinFamily q hq).comp (fun p => (⟨n, p⟩ : SpinIdx)) fun p p' h => by
      simpa using h
  rw [finrank_span_eq_card hi, Fintype.card_prod, Fintype.card_fin, sq]

/-! ## Invariance -/

theorem leftInvOp_spinCoeff (φ : A →ₗ[K] K) {n : ℕ} (i j : Fin (n + 1)) :
    leftInvOp q φ (spinCoeff q n i j) =
      ∑ k : Fin (n + 1), φ (spinCoeff q n k j) • spinCoeff q n i k := by
  rw [leftInvOp_apply', (isCorep q hq n).coprod_eq i j, map_sum]
  exact Finset.sum_congr rfl fun k _ => conv_tmul ..

theorem leftConv_spinCoeff (φ : A →ₗ[K] K) {n : ℕ} (i j : Fin (n + 1)) :
    leftConv q φ (spinCoeff q n i j) =
      ∑ k : Fin (n + 1), φ (spinCoeff q n i k) • spinCoeff q n k j := by
  rw [leftConv_apply, (isCorep q hq n).coprod_eq i j, map_sum]
  exact Finset.sum_congr rfl fun k _ => convL_tmul ..

/-- `Δ_q` commutes with every operator `(id ⊗ φ)Δ`. -/
theorem casimir_leftInvOp (φ : A →ₗ[K] K) (x : A) :
    casimir q (leftInvOp q φ x) = leftInvOp q φ (casimir q x) := by
  refine LinearMap.congr_fun (f := casimir q ∘ₗ leftInvOp q φ) (g := leftInvOp q φ ∘ₗ casimir q)
    ((spinBasis q hq).ext fun ⟨n, i, j⟩ => ?_) x
  rw [LinearMap.comp_apply, LinearMap.comp_apply, casimir_spinBasis, map_smul, spinBasis_apply,
    leftInvOp_spinCoeff q hq, map_sum, Finset.smul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [map_smul, casimir_spinCoeff q hq _ (Nat.lt_succ_iff.1 k.2), smul_comm]

/-- `Δ_q` commutes with every operator `(φ ⊗ id)Δ`. -/
theorem casimir_leftConv (φ : A →ₗ[K] K) (x : A) :
    casimir q (leftConv q φ x) = leftConv q φ (casimir q x) := by
  refine LinearMap.congr_fun (f := casimir q ∘ₗ leftConv q φ) (g := leftConv q φ ∘ₗ casimir q)
    ((spinBasis q hq).ext fun ⟨n, i, j⟩ => ?_) x
  rw [LinearMap.comp_apply, LinearMap.comp_apply, casimir_spinBasis, map_smul, spinBasis_apply,
    leftConv_spinCoeff q hq, map_sum, Finset.smul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [map_smul, casimir_spinCoeff q hq _ (Nat.lt_succ_iff.1 j.2), smul_comm]

/-- `Δ_q` is symmetric for the Haar form: `h((Δ_q x)* y) = h(x* Δ_q y)`. -/
theorem casimir_symmetric (x y : A) :
    haarState q (compactStar q (casimir q x) * y) = haarState q (compactStar q x * casimir q y) := by
  let L : A →ₗ[K] A →ₗ[K] K :=
    ((LinearMap.mul K A).compr₂ (haarState q)) ∘ₗ compactStar q ∘ₗ casimir q
  let R : A →ₗ[K] A →ₗ[K] K :=
    ((LinearMap.mul K A).compl₂ (casimir q)).compr₂ (haarState q) ∘ₗ compactStar q
  have : L = R := by
    refine (spinBasis q hq).ext fun I => (spinBasis q hq).ext fun J => ?_
    show haarState q (compactStar q (casimir q (spinBasis q hq I)) * spinBasis q hq J) =
      haarState q (compactStar q (spinBasis q hq I) * casimir q (spinBasis q hq J))
    rw [casimir_spinBasis, casimir_spinBasis, map_smul, smul_mul_assoc, mul_smul_comm, map_smul,
      map_smul, haarState_star_spinBasis]
    split_ifs with h
    · rw [h]
    · rw [smul_zero, smul_zero]
  exact LinearMap.congr_fun (LinearMap.congr_fun this x) y

omit hq in
/-- **The spectrum of the Casimir on `O_q(SU(2))`.** Take `q = s²` as the parameter,
`[x] = (s^{2x} − s^{−2x}) / (s² − s^{−2})` and `j = n/2`. Every matrix coefficient of spin `j` satisfies `Δ_q D = [j][j+1] D`, the
`[j][j+1]`-eigenspace is the span of these coefficients, and it is free of rank `(2j+1)²`.
`Δ_q` commutes with left and right translations and is symmetric for `h(x* y)`. -/
theorem casimir_spectrum [Nontrivial K] (s : Kˣ)
    (hs : ∀ k : ℕ, 0 < k → IsUnit (((s ^ 2 : Kˣ) : K) ^ k - 1)) (n : ℕ) :
    let br : ℕ → K := fun k => Ring.inverse ((s : K) ^ 2 - ((s⁻¹ : Kˣ) : K) ^ 2) *
      ((s : K) ^ k - ((s⁻¹ : Kˣ) : K) ^ k)
    let W := Submodule.span K (Set.range fun p : Fin (n + 1) × Fin (n + 1) =>
      spinCoeff (s ^ 2) n p.1 p.2)
    (∀ i j : Fin (n + 1),
      casimir (s ^ 2) (spinCoeff (s ^ 2) n i j) = (br n * br (n + 2)) • spinCoeff (s ^ 2) n i j) ∧
    (∀ x, casimir (s ^ 2) x = (br n * br (n + 2)) • x ↔ x ∈ W) ∧
    Module.finrank K W = (n + 1) ^ 2 ∧
    (∀ (φ : OqSU2 K (s ^ 2) →ₗ[K] K) (x : OqSU2 K (s ^ 2)),
      casimir (s ^ 2) (leftInvOp (s ^ 2) φ x) = leftInvOp (s ^ 2) φ (casimir (s ^ 2) x) ∧
      casimir (s ^ 2) (leftConv (s ^ 2) φ x) = leftConv (s ^ 2) φ (casimir (s ^ 2) x)) ∧
    (∀ x y, haarState (s ^ 2) (compactStar (s ^ 2) (casimir (s ^ 2) x) * y) =
      haarState (s ^ 2) (compactStar (s ^ 2) x * casimir (s ^ 2) y)) := by
  intro br W
  have h : br n * br (n + 2) = casimirEigenvalue (s ^ 2) n := (casimirEigenvalue_eq s n).symm
  rw [h]
  exact ⟨fun i j => casimir_spinCoeff (s ^ 2) hs _ (Nat.lt_succ_iff.1 j.2),
    casimir_eigen_iff (s ^ 2) hs n,
    finrank_eigenspace (s ^ 2) hs n, fun φ x =>
      ⟨casimir_leftInvOp (s ^ 2) hs φ x, casimir_leftConv (s ^ 2) hs φ x⟩,
    casimir_symmetric (s ^ 2) hs⟩

end QOU.AlgebraicSubstrate.OqSU2.SpinCorep
