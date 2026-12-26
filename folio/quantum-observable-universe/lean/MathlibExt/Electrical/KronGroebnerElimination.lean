/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.RingTheory.Ideal.Span
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Kron Reduction as Commutative Buchberger Elimination of the Kirchhoff Ideal

Formalises the exact algebraic identity between solving linear Kirchhoff circuit equations
by Gaussian / Buchberger elimination and taking the Kron (Schur-complement) reduction of a
network (`prop:kron-groebner-elimination`):

1. **Polynomial KCL ideal & division-free Buchberger `S`-polynomial (`[CommRing R]`):**
   In `MvPolynomial (CircuitVar n) R` (with variables `phi0` for an eliminated internal node,
   `phi i` for kept boundary terminals `i : Fin n`, and `cur i` for boundary current injections),
   let
   * `f₀ = d₀ φ₀ - ∑_j c_{0j} φ_j` (`d₀ = ∑_j c_{0j}`), and
   * `f_i = d_i φ_i - c_{i0} φ₀ - ∑_{j ≠ i} c_{ij} φ_j - I_i` (`d_i = c_{i0} + ∑_{j ≠ i} c_{ij}`).

   Under any elimination order with leading variable `φ₀`, the cleared Buchberger `S`-polynomial
   `S_i = d₀ f_i + c_{i0} f₀` belongs to the KCL ideal (`buchberger_kcl_spoly_mem_ideal`),
   has zero coefficient on every monomial involving `φ₀` (`buchberger_kcl_spoly_eliminates_phi0`),
   and equals the cleared difference-Laplacian Kron generator (`buchberger_kcl_spoly_eq_cleared_kron`):
   `S_i = ∑_{j ≠ i} (d₀ c_{ij} + c_{i0} c_{0j}) (φ_i - φ_j) - d₀ I_i`
   over **every** commutative ring `R`, without division and without assuming `c_{i0} = c_{0i}`
   (hence covering non-reciprocal / gyrator networks as well as symmetric resistor networks).

2. **Normalized reduced Gröbner generator = Kron Schur complement (`[Field K]`):**
   When `d₀ ≠ 0`, `C(d₀⁻¹) * S_i` equals term-for-term the KCL polynomial of the Kron-reduced
   network with conductances `c'_{ij} = c_{ij} + c_{i0} c_{0j} / d₀`
   (`buchberger_kcl_elimination_eq_kron_schur`).

3. **Degree-2 and degree-3 specializations (`[CommRing R]` & `[Field K]`):**
   * Degree `2` (`n = 2`, no direct edge): series conductance `c₁ c₂ / (c₁ + c₂)` and additive
     series resistance `(c'_{01})⁻¹ = c₁⁻¹ + c₂⁻¹` (`buchberger_degree2_series_resistance`).
   * Degree `3` (`n = 3`, no direct edges): star-to-`Δ` conductance `y_a y_b / (y_a + y_b + y_c)`,
     cleared quadratic Ohm–KCL elimination (`ohm_kcl_quadratic_elimination`), and exact Kennelly
     `Δ`-to-`Y` polynomial inversion with `s = x y + y z + z x` (`kennelly_delta_to_star_exact`).

4. **Multi-node block elimination = Dirichlet-to-Neumann Schur complement (`[CommRing R]`):**
   For any finite partition into boundary `B` and interior `U` and any left inverse `M` of the
   interior block `L_{UU}`, eliminating `φ_U` from `L_{UU} φ_U + L_{UB} φ_B = 0` and
   `I_B = L_{BB} φ_B + L_{BU} φ_U` yields `I_B = (L_{BB} - L_{BU} M L_{UB}) φ_B`
   (`block_kcl_elimination_eq_dirichlet_to_neumann`).

Zero `ℝ`/`ℂ` imports, zero `sorry`, zero custom axioms.

-- Ref: [buchberger2006] Buchberger, J. Symb. Comput. 41 (2006) 475-511
-- Ref: [dorfler-bullo2013] Dörfler & Bullo, IEEE Trans. Circuits Syst. I 60 (2013) 150-163
-- Ref: [kennelly1899] Kennelly, Elec. World Eng. 34 (1899) 413-414
-- Ref: [lam-pylyavskyy2015] Lam & Pylyavskyy, Algebra Number Theory 9 (2015) 1401-1418
-/

set_option autoImplicit false

namespace MathlibExt.Electrical.KronGroebnerElimination

open Finset MvPolynomial Matrix

/-! ## §1 Indeterminates & KCL Polynomial Generators in `MvPolynomial` -/

/-- Indeterminates for one-vertex circuit elimination with `n` boundary terminals:
* `phi0`: internal node potential `φ₀` (leading variable under lex elimination);
* `phi i`: boundary terminal potential `φ_i`;
* `cur i`: external current `I_i` injected at terminal `i`. -/
inductive CircuitVar (n : ℕ) : Type
  | phi0 : CircuitVar n
  | phi : Fin n → CircuitVar n
  | cur : Fin n → CircuitVar n
  deriving DecidableEq, Repr

section CommRing

variable {R : Type*} [CommRing R]

/-- Total outgoing conductance `d₀ = ∑_j c_{0j}` at the internal vertex `0`. -/
def internalDeg {n : ℕ} (c0 : Fin n → R) : R :=
  ∑ j : Fin n, c0 j

/-- Total outgoing conductance `d_i = c_{i0} + ∑_{j ≠ i} c_{ij}` at boundary terminal `i`. -/
def boundaryDeg {n : ℕ} (ci0 : Fin n → R) (c : Fin n → Fin n → R) (i : Fin n) : R :=
  ci0 i + ∑ j ∈ univ.erase i, c i j

/-- Internal KCL polynomial `f₀ = d₀ φ₀ - ∑_j c_{0j} φ_j` (zero external source at internal `0`). -/
noncomputable def kclInternalPoly {n : ℕ} (c0 : Fin n → R) : MvPolynomial (CircuitVar n) R :=
  C (internalDeg c0) * X (CircuitVar.phi0 : CircuitVar n) -
    ∑ j : Fin n, C (c0 j) * X (CircuitVar.phi j)

/-- Boundary KCL polynomial `f_i = d_i φ_i - c_{i0} φ₀ - ∑_{j ≠ i} c_{ij} φ_j - I_i`. -/
noncomputable def kclBoundaryPoly {n : ℕ} (ci0 : Fin n → R) (c : Fin n → Fin n → R) (i : Fin n) :
    MvPolynomial (CircuitVar n) R :=
  C (boundaryDeg ci0 c i) * X (CircuitVar.phi i)
    - C (ci0 i) * X (CircuitVar.phi0 : CircuitVar n)
    - (∑ j ∈ univ.erase i, C (c i j) * X (CircuitVar.phi j))
    - X (CircuitVar.cur i)

/-- The KCL polynomial ideal generated by `f₀` and `{f_i}_{i : Fin n}`. -/
noncomputable def kclIdeal {n : ℕ} (c0 ci0 : Fin n → R) (c : Fin n → Fin n → R) :
    Ideal (MvPolynomial (CircuitVar n) R) :=
  Ideal.span ({kclInternalPoly c0} ∪ Set.range (kclBoundaryPoly ci0 c))

/-- Cleared Buchberger `S`-polynomial `S(f_i, f₀) := d₀ f_i + c_{i0} f₀` eliminating `X phi0`. -/
noncomputable def buchbergerKclSpoly {n : ℕ} (c0 ci0 : Fin n → R) (c : Fin n → Fin n → R)
    (i : Fin n) : MvPolynomial (CircuitVar n) R :=
  C (internalDeg c0) * kclBoundaryPoly ci0 c i + C (ci0 i) * kclInternalPoly c0

/-- Cleared Kron-reduced KCL polynomial at terminal `i`:
`∑_{j ≠ i} (d₀ c_{ij} + c_{i0} c_{0j}) (φ_i - φ_j) - d₀ I_i`. -/
noncomputable def clearedKronPoly {n : ℕ} (c0 ci0 : Fin n → R) (c : Fin n → Fin n → R)
    (i : Fin n) : MvPolynomial (CircuitVar n) R :=
  (∑ j ∈ univ.erase i, C (internalDeg c0 * c i j + ci0 i * c0 j) *
      (X (CircuitVar.phi i) - X (CircuitVar.phi j)))
    - C (internalDeg c0) * X (CircuitVar.cur i)

/-- Every cleared Buchberger `S`-polynomial `S(f_i, f₀)` lies in `kclIdeal`. -/
theorem buchberger_kcl_spoly_mem_ideal {n : ℕ} (c0 ci0 : Fin n → R) (c : Fin n → Fin n → R)
    (i : Fin n) :
    buchbergerKclSpoly c0 ci0 c i ∈ kclIdeal c0 ci0 c := by
  unfold buchbergerKclSpoly kclIdeal
  refine Ideal.add_mem _ ?_ ?_
  · exact Ideal.mul_mem_left _ _ (Ideal.subset_span (Or.inr ⟨i, rfl⟩))
  · exact Ideal.mul_mem_left _ _ (Ideal.subset_span (Or.inl rfl))

/-- Degree conservation identity (valid even when `c_{i0} ≠ c_{0i}`):
`d₀ d_i - c_{i0} c_{0i} = ∑_{j ≠ i} (d₀ c_{ij} + c_{i0} c_{0j})`. -/
theorem cleared_kron_degree_identity {n : ℕ} (c0 ci0 : Fin n → R) (c : Fin n → Fin n → R)
    (i : Fin n) :
    internalDeg c0 * boundaryDeg ci0 c i - ci0 i * c0 i =
      ∑ j ∈ univ.erase i, (internalDeg c0 * c i j + ci0 i * c0 j) := by
  have hd0 : internalDeg c0 = c0 i + ∑ j ∈ univ.erase i, c0 j := by
    unfold internalDeg
    exact (add_sum_erase univ c0 (mem_univ i)).symm
  unfold boundaryDeg
  rw [hd0]
  simp only [sum_add_distrib, ← mul_sum]
  ring

/-- **Division-free Buchberger–Kron theorem (`[CommRing R]`):**
The Buchberger `S`-polynomial `d₀ f_i + c_{i0} f₀` eliminates `X phi0` identically and equals
the cleared difference-Laplacian Kron generator `clearedKronPoly`. -/
theorem buchberger_kcl_spoly_eq_cleared_kron {n : ℕ} (c0 ci0 : Fin n → R)
    (c : Fin n → Fin n → R) (i : Fin n) :
    buchbergerKclSpoly c0 ci0 c i = clearedKronPoly c0 ci0 c i := by
  unfold buchbergerKclSpoly kclBoundaryPoly kclInternalPoly clearedKronPoly
  have split_c0 : ∑ j : Fin n, C (c0 j) * X (CircuitVar.phi j) =
      C (c0 i) * X (CircuitVar.phi i) +
        ∑ j ∈ univ.erase i, C (c0 j) * X (CircuitVar.phi j) :=
    (add_sum_erase univ (fun j => C (c0 j) * X (CircuitVar.phi j)) (mem_univ i)).symm
  have hdeg := congrArg (C : R →+* MvPolynomial (CircuitVar n) R)
    (cleared_kron_degree_identity c0 ci0 c i)
  simp only [map_sub, map_mul, map_sum] at hdeg
  rw [split_c0]
  have hdiff : ∑ j ∈ univ.erase i,
        C (internalDeg c0 * c i j + ci0 i * c0 j) *
          (X (CircuitVar.phi i) - X (CircuitVar.phi j)) =
      (∑ j ∈ univ.erase i, C (internalDeg c0 * c i j + ci0 i * c0 j)) * X (CircuitVar.phi i) -
        ∑ j ∈ univ.erase i,
          (C (internalDeg c0) * (C (c i j) * X (CircuitVar.phi j)) +
            C (ci0 i) * (C (c0 j) * X (CircuitVar.phi j))) := by
    simp only [mul_sub, sum_sub_distrib, ← sum_mul, map_add, map_mul]
    congr 1
    refine sum_congr rfl fun j _ => ?_
    ring
  rw [hdiff, ← hdeg, sum_add_distrib, ← mul_sum, ← mul_sum]
  ring

private lemma coeff_X_eq_zero_of_phi0_pos {n : ℕ} {m : CircuitVar n →₀ ℕ}
    (hm : m CircuitVar.phi0 ≠ 0) {v : CircuitVar n} (hv : v ≠ CircuitVar.phi0) :
    coeff m (X v : MvPolynomial (CircuitVar n) R) = 0 := by
  rw [coeff_X']
  split_ifs with heq
  · exfalso
    apply hm
    rw [← heq, Finsupp.single_eq_of_ne hv.symm]
  · rfl

/-- **Exact variable elimination (`[CommRing R]`):**
Every monomial `m` with positive `phi0`-exponent has coefficient `0` in `buchbergerKclSpoly`. -/
theorem buchberger_kcl_spoly_eliminates_phi0 {n : ℕ} (c0 ci0 : Fin n → R)
    (c : Fin n → Fin n → R) (i : Fin n)
    (m : CircuitVar n →₀ ℕ) (hm : m CircuitVar.phi0 ≠ 0) :
    coeff m (buchbergerKclSpoly c0 ci0 c i) = 0 := by
  rw [buchberger_kcl_spoly_eq_cleared_kron]
  unfold clearedKronPoly
  rw [coeff_sub, coeff_sum, coeff_C_mul,
    coeff_X_eq_zero_of_phi0_pos hm (by simp), mul_zero, sub_zero]
  apply sum_eq_zero
  intro j _
  rw [coeff_C_mul, coeff_sub,
    coeff_X_eq_zero_of_phi0_pos hm (by simp),
    coeff_X_eq_zero_of_phi0_pos hm (by simp), sub_self, mul_zero]

/-! ## §2 Quadratic Ohm–KCL Elimination & Cleared Kennelly `Δ`–`Y` Identity (`[CommRing R]`) -/

/-- Eliminating internal potential `φ₀` from two branch Ohm polynomials `J₁ - c₁(φ₁ - φ₀)` and
`J₂ - c₂(φ₀ - φ₂)` alongside KCL `J₁ - J₂` produces `(c₁ + c₂) J₁ - c₁ c₂ (φ₁ - φ₂)` over any
commutative ring `R` (cleared series-conductance law). -/
theorem ohm_kcl_series_elimination (c1 c2 phi0 phi1 phi2 J1 J2 : R) :
    c2 * (J1 - c1 * (phi1 - phi0)) + c1 * (J2 - c2 * (phi0 - phi2)) + c1 * (J1 - J2) =
      (c1 + c2) * J1 - c1 * c2 * (phi1 - phi2) := by
  ring

/-- Quadratic Ohm–KCL star elimination at a degree-3 node `0`: combining the three branch Ohm
relations `r_k = J_k - y_k (φ_k - φ₀)` with internal KCL `J_a + J_b + J_c` eliminates `φ₀, J_b, J_c`
and expresses `(y_a + y_b + y_c) J_a` purely as the `Δ`-branch sum
`y_a y_b (φ_a - φ_b) + y_a y_c (φ_a - φ_c)`. -/
theorem ohm_kcl_quadratic_elimination (ya yb yc phi0 phia phib phic Ja Jb Jc : R) :
    (yb + yc) * (Ja - ya * (phia - phi0))
      - ya * (Jb - yb * (phib - phi0))
      - ya * (Jc - yc * (phic - phi0))
      + ya * (Ja + Jb + Jc) =
    (ya + yb + yc) * Ja - (ya * yb * (phia - phib) + ya * yc * (phia - phic)) := by
  ring

/-- Cleared Kennelly `Δ`–`Y` polynomial identity over `[CommRing R]`: with
`s = x * y + y * z + z * x` and cleared star numerators `(s * x, s * y, s * z)` over common
denominator `x * y * z`, the cleared star sum equals `s²`, yielding exact cancellation back to `x`. -/
theorem kennelly_cleared_spoly (x y z : R) :
    let s := x * y + y * z + z * x
    (s * z) * (s * y) * x = x * (y * z * s ^ 2) ∧
      s * (x * z + x * y + y * z) = s ^ 2 := by
  dsimp only
  constructor <;> ring

/-! ## §3 Multi-Node Block Elimination = Dirichlet-to-Neumann Schur Complement (`[CommRing R]`) -/

/-- **Multi-vertex block KCL elimination (`[CommRing R]`):**
Given boundary vertices `B`, interior vertices `U`, block Laplacian matrices `L_BB, L_BU, L_UB, L_UU`,
and any left inverse `M` of `L_UU` (`M * L_UU = 1`), if the interior KCL equations
`L_UU *ᵥ φ_U + L_UB *ᵥ φ_B = 0` hold and `I_B = L_BB *ᵥ φ_B + L_BU *ᵥ φ_U`, then `φ_U = -(M * L_UB) *ᵥ φ_B`
and the boundary response is governed by the Schur-complement Dirichlet-to-Neumann matrix
`Λ_G = L_BB - L_BU * M * L_UB`. -/
theorem block_kcl_elimination_eq_dirichlet_to_neumann
    {B U : Type*} [Fintype B] [DecidableEq B] [Fintype U] [DecidableEq U]
    (L_BB : Matrix B B R) (L_BU : Matrix B U R)
    (L_UB : Matrix U B R) (L_UU M : Matrix U U R)
    (hM : M * L_UU = 1) (phiB : B → R) (phiU : U → R)
    (hInt : L_UU *ᵥ phiU + L_UB *ᵥ phiB = 0) :
    L_BB *ᵥ phiB + L_BU *ᵥ phiU = (L_BB - L_BU * M * L_UB) *ᵥ phiB := by
  have hmul : M *ᵥ (L_UU *ᵥ phiU + L_UB *ᵥ phiB) = 0 := by
    rw [hInt, mulVec_zero]
  rw [mulVec_add, mulVec_mulVec, hM, one_mulVec] at hmul
  have hphiU : phiU = -(M *ᵥ (L_UB *ᵥ phiB)) := eq_neg_of_add_eq_zero_left hmul
  rw [hphiU, mulVec_neg, sub_mulVec, mulVec_mulVec, mulVec_mulVec]
  abel

end CommRing

/-! ## §4 Normalized Gröbner Generators & Conductance Laws Over `[Field K]` -/

section Field

variable {K : Type*} [Field K]

/-- Kron-reduced conductance `c'_{ij} = c_{ij} + c_{i0} c_{0j} / d₀`. -/
def kronConductance {n : ℕ} (c0 ci0 : Fin n → K) (c : Fin n → Fin n → K) (i j : Fin n) : K :=
  c i j + ci0 i * c0 j / internalDeg c0

/-- Normalized KCL polynomial of the Kron-reduced network at terminal `i`. -/
noncomputable def normalizedKronPoly {n : ℕ} (c0 ci0 : Fin n → K) (c : Fin n → Fin n → K)
    (i : Fin n) : MvPolynomial (CircuitVar n) K :=
  (∑ j ∈ univ.erase i, C (kronConductance c0 ci0 c i j) *
      (X (CircuitVar.phi i) - X (CircuitVar.phi j)))
    - X (CircuitVar.cur i)

/-- **Normalized Buchberger–Kron theorem (`[Field K]`):**
Dividing the Buchberger `S`-polynomial `S(f_i, f₀)` by `d₀ ≠ 0` yields the exact KCL generator
of the Kron-reduced network with conductances `c'_{ij} = c_{ij} + c_{i0} c_{0j} / d₀`. -/
theorem buchberger_kcl_elimination_eq_kron_schur {n : ℕ} (c0 ci0 : Fin n → K)
    (c : Fin n → Fin n → K) (hd0 : internalDeg c0 ≠ 0) (i : Fin n) :
    C (internalDeg c0)⁻¹ * buchbergerKclSpoly c0 ci0 c i = normalizedKronPoly c0 ci0 c i := by
  rw [buchberger_kcl_spoly_eq_cleared_kron]
  unfold clearedKronPoly normalizedKronPoly kronConductance
  rw [mul_sub, mul_sum, ← mul_assoc, ← C.map_mul, inv_mul_cancel₀ hd0, map_one, one_mul]
  congr 1
  refine sum_congr rfl fun j _ => ?_
  rw [← mul_assoc, ← C.map_mul]
  congr 1
  have hscalar : (internalDeg c0)⁻¹ * (internalDeg c0 * c i j + ci0 i * c0 j) =
      c i j + ci0 i * c0 j / internalDeg c0 := by
    linear_combination (c i j) * inv_mul_cancel₀ hd0
  rw [hscalar]

/-- **Degree-2 specialization = Series conductance & additive resistance law:**
When `0` joins only terminals `0` and `1` with conductances `c₁, c₂` and no direct edge (`0`),
Kron/Buchberger elimination produces `c' = c₁ c₂ / (c₁ + c₂)`, whose reciprocal resistance is
`c₁⁻¹ + c₂⁻¹`. -/
theorem buchberger_degree2_series_resistance {c1 c2 : K}
    (hc1 : c1 ≠ 0) (hc2 : c2 ≠ 0) :
    kronConductance ![c1, c2] ![c1, c2] (fun _ _ => 0) 0 1 = c1 * c2 / (c1 + c2) ∧
      (c1 * c2 / (c1 + c2))⁻¹ = c1⁻¹ + c2⁻¹ := by
  have hd : internalDeg ![c1, c2] = c1 + c2 := by
    simp [internalDeg, Fin.sum_univ_two]
  refine ⟨?_, ?_⟩
  · simp [kronConductance, hd]
  · rw [inv_div]
    linear_combination c2⁻¹ * mul_inv_cancel₀ hc1 + c1⁻¹ * mul_inv_cancel₀ hc2

/-- **Degree-3 specialization = Kennelly `Y`–`Δ` transform (both directions):**
Eliminating a degree-3 star `(y_a, y_b, y_c)` with no direct boundary edges yields
`c'_{ab} = y_a y_b / (y_a + y_b + y_c)`, and substituting Kennelly's `Δ → Y` map
`y_a = s / y, y_b = s / z, y_c = s / x` (`s = x y + y z + z x`) recovers `x` identically. -/
theorem kennelly_delta_to_star_exact {x y z : K}
    (hx : x ≠ 0) (hy : y ≠ 0) (hz : z ≠ 0)
    (hs : x * y + y * z + z * x ≠ 0) :
    let s := x * y + y * z + z * x
    let yVec : Fin 3 → K := ![s / y, s / z, s / x]
    kronConductance yVec yVec (fun _ _ => 0) 0 1 = x := by
  intro s yVec
  have hs' : s ≠ 0 := hs
  have hd : internalDeg yVec = s / y + s / z + s / x := by
    simp [internalDeg, yVec, Fin.sum_univ_three]
  have hden : s / y + s / z + s / x = s ^ 2 / (x * y * z) := by
    have hexpand : s / y + s / z + s / x = s * (x * z + x * y + y * z) / (x * y * z) := by
      linear_combination (-y⁻¹ * s - z⁻¹ * s) * mul_inv_cancel₀ hx
        + (-x⁻¹ * z⁻¹ * s * x - x⁻¹ * s) * mul_inv_cancel₀ hy
        + (-x⁻¹ * y⁻¹ * s * x - x⁻¹ * y⁻¹ * s * y) * mul_inv_cancel₀ hz
    rw [hexpand]
    congr 1
    dsimp [s]
    ring
  simp only [kronConductance, yVec, Matrix.cons_val_zero, Matrix.cons_val_one,
    zero_add, hd, hden]
  clear_value yVec s
  simp only [div_eq_mul_inv, mul_inv, inv_inv]
  linear_combination (s⁻¹ * s * x + x) * mul_inv_cancel₀ hs' + (s⁻¹ ^ 2 * s ^ 2 * x) * mul_inv_cancel₀ hy
    + (y⁻¹ * s⁻¹ ^ 2 * s ^ 2 * x * y) * mul_inv_cancel₀ hz

/-- **Master package for `prop:kron-groebner-elimination`:**
Combines (1) exact `φ₀`-elimination and cleared Kron equality in `MvPolynomial`, (2) normalized
Kron Schur-complement equality over `K`, (3) degree-2 series resistance additivity, and
(4) degree-3 Kennelly `Y`–`Δ` inversion. -/
theorem kron_groebner_elimination_package {n : ℕ} (c0 ci0 : Fin n → K)
    (c : Fin n → Fin n → K) (hd0 : internalDeg c0 ≠ 0) (i : Fin n)
    {c1 c2 x y z : K} (hc1 : c1 ≠ 0) (hc2 : c2 ≠ 0)
    (hx : x ≠ 0) (hy : y ≠ 0) (hz : z ≠ 0) (hs : x * y + y * z + z * x ≠ 0) :
    (∀ m : CircuitVar n →₀ ℕ, m CircuitVar.phi0 ≠ 0 →
        coeff m (buchbergerKclSpoly c0 ci0 c i) = 0) ∧
      C (internalDeg c0)⁻¹ * buchbergerKclSpoly c0 ci0 c i = normalizedKronPoly c0 ci0 c i ∧
      (c1 * c2 / (c1 + c2))⁻¹ = c1⁻¹ + c2⁻¹ ∧
      kronConductance ![ (x * y + y * z + z * x) / y,
                         (x * y + y * z + z * x) / z,
                         (x * y + y * z + z * x) / x ]
                      ![ (x * y + y * z + z * x) / y,
                         (x * y + y * z + z * x) / z,
                         (x * y + y * z + z * x) / x ]
                      (fun _ _ => 0) 0 1 = x :=
  ⟨buchberger_kcl_spoly_eliminates_phi0 c0 ci0 c i,
   buchberger_kcl_elimination_eq_kron_schur c0 ci0 c hd0 i,
   (buchberger_degree2_series_resistance hc1 hc2).2,
   kennelly_delta_to_star_exact hx hy hz hs⟩

/-! ## §5 The full statement, item by item

`kron_groebner_elimination_package` keeps one clause per item over a field. The theorem below
states every clause of `prop:kron-groebner-elimination` in the generality the proposition asserts:
items 1, 3 (cleared forms) and 4 over every commutative ring `R`, items 2 and 3 (divided forms)
over every field `K` (the section variable). -/

/-- **`prop:kron-groebner-elimination`, all four items.** -/
theorem kron_groebner_elimination_full (R : Type*) [CommRing R] :
    -- Item 1: the cleared S-polynomial is in the ideal, has no `φ₀`, and is the cleared Kron form
    (∀ {n : ℕ} (c0 ci0 : Fin n → R) (c : Fin n → Fin n → R) (i : Fin n),
        buchbergerKclSpoly c0 ci0 c i ∈ kclIdeal c0 ci0 c ∧
        (∀ m : CircuitVar n →₀ ℕ, m CircuitVar.phi0 ≠ 0 →
          coeff m (buchbergerKclSpoly c0 ci0 c i) = 0) ∧
        buchbergerKclSpoly c0 ci0 c i = clearedKronPoly c0 ci0 c i ∧
        internalDeg c0 * boundaryDeg ci0 c i - ci0 i * c0 i =
          ∑ j ∈ univ.erase i, (internalDeg c0 * c i j + ci0 i * c0 j)) ∧
    -- Item 2: normalising by `d₀` gives the Kron-reduced KCL polynomial
    (∀ {n : ℕ} (c0 ci0 : Fin n → K) (c : Fin n → Fin n → K), internalDeg c0 ≠ 0 →
        ∀ i : Fin n,
        C (internalDeg c0)⁻¹ * buchbergerKclSpoly c0 ci0 c i = normalizedKronPoly c0 ci0 c i) ∧
    -- Item 3: series and star–triangle laws
    (∀ c1 c2 phi0 phi1 phi2 J1 J2 : R,
        c2 * (J1 - c1 * (phi1 - phi0)) + c1 * (J2 - c2 * (phi0 - phi2)) + c1 * (J1 - J2) =
          (c1 + c2) * J1 - c1 * c2 * (phi1 - phi2)) ∧
    (∀ c1 c2 : K, c1 ≠ 0 → c2 ≠ 0 →
        kronConductance ![c1, c2] ![c1, c2] (fun _ _ => 0) 0 1 = c1 * c2 / (c1 + c2) ∧
          (c1 * c2 / (c1 + c2))⁻¹ = c1⁻¹ + c2⁻¹) ∧
    (∀ ya yb yc phi0 phia phib phic Ja Jb Jc : R,
        (yb + yc) * (Ja - ya * (phia - phi0)) - ya * (Jb - yb * (phib - phi0))
          - ya * (Jc - yc * (phic - phi0)) + ya * (Ja + Jb + Jc) =
        (ya + yb + yc) * Ja - (ya * yb * (phia - phib) + ya * yc * (phia - phic))) ∧
    (∀ x y z : K, x ≠ 0 → y ≠ 0 → z ≠ 0 → x * y + y * z + z * x ≠ 0 →
        kronConductance ![(x * y + y * z + z * x) / y, (x * y + y * z + z * x) / z,
            (x * y + y * z + z * x) / x]
          ![(x * y + y * z + z * x) / y, (x * y + y * z + z * x) / z,
            (x * y + y * z + z * x) / x] (fun _ _ => 0) 0 1 = x) ∧
    -- Item 4: block elimination is the Dirichlet-to-Neumann Schur complement
    (∀ {B U : Type} [Fintype B] [DecidableEq B] [Fintype U] [DecidableEq U]
        (L_BB : Matrix B B R) (L_BU : Matrix B U R) (L_UB : Matrix U B R) (L_UU M : Matrix U U R),
        M * L_UU = 1 → ∀ (phiB : B → R) (phiU : U → R),
        L_UU *ᵥ phiU + L_UB *ᵥ phiB = 0 →
        L_BB *ᵥ phiB + L_BU *ᵥ phiU = (L_BB - L_BU * M * L_UB) *ᵥ phiB) :=
  ⟨fun c0 ci0 c i => ⟨buchberger_kcl_spoly_mem_ideal c0 ci0 c i,
      buchberger_kcl_spoly_eliminates_phi0 c0 ci0 c i,
      buchberger_kcl_spoly_eq_cleared_kron c0 ci0 c i, cleared_kron_degree_identity c0 ci0 c i⟩,
    fun c0 ci0 c hd0 i => buchberger_kcl_elimination_eq_kron_schur c0 ci0 c hd0 i,
    ohm_kcl_series_elimination, fun _ _ h1 h2 => buchberger_degree2_series_resistance h1 h2,
    ohm_kcl_quadratic_elimination, fun _ _ _ hx hy hz hs => kennelly_delta_to_star_exact hx hy hz hs,
    fun L_BB L_BU L_UB L_UU M hM phiB phiU hInt =>
      block_kcl_elimination_eq_dirichlet_to_neumann L_BB L_BU L_UB L_UU M hM phiB phiU hInt⟩

end Field

end MathlibExt.Electrical.KronGroebnerElimination
