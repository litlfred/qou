/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.ExteriorAntisymmetryDerivation
import BraidKnotOctonion.TwistedQuantumDimension
import Mathlib.LinearAlgebra.Alternating.Basic
import Mathlib.LinearAlgebra.Dual.Defs
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Quotient
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Fin.VecNotation

/-!
# Pivotal Partial-Trace Ribbon Relation, Spin-1 Hecke Counterexample, `Λ³W ≅ 𝟙 ⟹ Λ²W ≅ Wᘁ` Perfect Wedge Duality, and `Sym²(R²)` vs `Λ²(R²)` Rank Exclusion (`qou-x09d`)

Advances the open gaps recorded in bean `qou-x09d` and
`docs/audits/2026-11-27-deriving-exterior-antisymmetry.md` over an arbitrary commutative ring
`[CommRing R]` (`0 sorry`, `0` custom axioms, zero `[Field]` / `field_simp` binders, zero `Real.*`
or `QOU/Transcendental/` imports):

1. **§1 Open Item 2 (and Item 5 algebraic reconciliation) — Pivotal / Braided Trace Linearity,
   Denominator-Free Ribbon Partial-Trace Identity, & Spin-1 (`V_4 ⊕ V_2 ⊕ V_0`) Counterexample:**
   - Proves categorical `R`-linearity (`qTrWith_add`, `qTrWith_smul`, `qTrWith_two_eigenvalue_decomp`)
     of `QOU.MathlibExt.qTrWith` in any `R`-linear braided monoidal category.
   - Proves over any `[CommRing R]` and `R`-algebra `A` with an `R`-linear trace `tr : A →ₗ[R] R`
     the denominator-free ribbon curl relation `d * theta_V = lam_plus * d_plus + lam_minus * d_minus`
     (`pivotal_partial_trace_ribbon`) and its unit-antisymmetric specialization
     `d * theta_V = lam_plus * (d * d - 1) + lam_minus` (`pivotal_partial_trace_unit_antisym`).
   - Reconciles `qou-x09d` Item 5 algebraically without touching owner-guarded content blocks:
     * in Hecke / `GL_q(2)` normalisation (`λ₊ = q`, `λ₋ = -q⁻¹`, `d = q + q⁻¹`), the ribbon curl
       evaluates to `q² · d` (`pivotal_curl_hecke_glq2`), whose twist `θ_V = q²` has `θ_V² λ₋² = q² ≠ 1`
       because `Λ²V = det_q` is non-trivial in `Rep(GL_q(2))`;
     * in `Rep_Q(SL_2)` normalisation (`λ₊ = Q`, `λ₋ = -Q⁻³`, `d = Q² + Q⁻²`), the ribbon curl
       evaluates to `Q³ · d` (`pivotal_curl_rep_slq2`), giving `θ_V = Q³` with `θ_V² λ₋² = 1` on `Λ²V ≅ 𝟙`.
   - Proves `two_projector_quadratic_hecke` (2-channel orthogonal decomposition implies `(c - λ₊)(c - λ₋) = 0`)
     AND the Vandermonde obstruction `three_channel_vandermonde_zero_of_quadratic` + explicit
     **spin-1 `Rep_q(SL_2)` counterexample** over `LaurentPolynomial ℤ`
     (`spin1_slq2_no_quadratic_hecke`): on `V_2 ⊗ V_2 = V_4 ⊕ V_2 ⊕ V_0` with braiding eigenvalues
     `(q², -1, q⁻⁴)` and twist `θ_{V_2} = q⁴`, balancing `(q⁴)²(q⁻⁴)² = 1` holds on the `V_0 ≅ 𝟙`
     projection, yet **no** quadratic relation `(c - a)(c - b) = 0` holds on `V_2 ⊗ V_2`.

2. **§2 Open Item 3 — Perfect Wedge Pairing `Λ³W ≅ 𝟙 ⟹ Λ²W ≅ Wᘁ` Over `[CommRing R]`:**
   - Constructs `wedgeDualEquiv : AlternatingMap R (Fin 3 → R) R (Fin 2) ≃ₗ[R] Module.Dual R (Fin 3 → R)`
     over any `[CommRing R]` via interior contraction against the 3-form determinant.
   - Proves `wedge_pairing_sl3_invariant`: for every `A : Matrix (Fin 3) (Fin 3) R` with `A.det = 1`
     (`Λ³W ≅ 𝟙`), `det ![A.mulVec w, A.mulVec u, A.mulVec v] = det ![w, u, v]`, making the wedge
     duality `SL_3(R)`-equivariant and discharging the `Λ²W ≅ Wᘁ` hypothesis at any rank-3 free fibre.

3. **§3 Open Item 1 — Universal Quotient Ranks `Sym²(R²) ≃ₗ[R] R³` vs `Λ²(R²) ≃ₗ[R] R¹`:**
   - Constructs the universal symmetric and exterior square quotients `SymSquare2 R` and `ExtSquare2 R`
     of `(Fin 2 → R) ⊗[R] (Fin 2 → R)`, proves `symSquare2EquivFin3 : SymSquare2 R ≃ₗ[R] (Fin 3 → R)`
     (free of `R`-rank `3`) and `extSquare2EquivRing : ExtSquare2 R ≃ₗ[R] R` (free of `R`-rank `1`),
     proves over any nontrivial `[CommRing R]` that `IsEmpty (SymSquare2 R ≃ₗ[R] R)` and
     `IsEmpty (SymSquare2 R ≃ₗ[R] ExtSquare2 R)` (`no_linearEquiv_symSquare2_ring` /
     `no_linearEquiv_symSquare2_extSquare2`), and verifies that `TensorProduct.comm` acts by `-1` on
     `ExtSquare2 R` and `+1` on `SymSquare2 R`.
   - **Honest scope note (`qou-x09d` Item 1):** Rank-1 (`≅ 𝟙`) at a rank-2 fibre strictly excludes
     the rank-3 symmetric quotient `Sym²(R²)`. In a purely abstract braided category without a
     symmetric fibre functor, however, an orthogonal `O_q(2)`-type bosonic bilinear contraction
     `V ⊗ V ↠ 𝟙` with `c = +s⁻¹` also has rank 1; separating `SL_q(2)` (`c = -s⁻¹`) from `O_q(2)`
     (`c = +s⁻¹`) purely categorically requires skew/antisymmetric sign data (`c → -1` as `s → 1`).

-- Ref: [kassel1995] Kassel, Quantum Groups, Springer GTM 155 (1995) Ch. VIII & XIV
-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter (1994)
-- Ref: [joyal1993] Joyal & Street, Braided Tensor Categories, Adv. Math. 102 (1993) 20-78
-/

set_option autoImplicit false

namespace QOU.Core.ExteriorPivotalWedgeDuality

open CategoryTheory MonoidalCategory BraidedCategory QOU.MathlibExt
open scoped TensorProduct

/-! ## §1 Open Item 2: Braided Trace Linearity, Ribbon Partial-Trace Law, & Spin-1 Obstruction -/

section CategoricalBraidedTraceLinearity

universe v u

variable {R : Type*} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  [BraidedCategory C] [Preadditive C] [Linear R C]
  [MonoidalPreadditive C] [MonoidalLinear R C]

/-- `QOU.MathlibExt.qTrWith` is additive on endomorphisms in any preadditive braided category. -/
theorem qTrWith_add (A B : C) [ExactPairing A B] (f g : A ⟶ A) :
    qTrWith A B (f + g) = qTrWith A B f + qTrWith A B g := by
  simp only [qTrWith, MonoidalPreadditive.add_whiskerRight, Preadditive.comp_add,
    Preadditive.add_comp]

/-- `QOU.MathlibExt.qTrWith` is `R`-linear in any `R`-linear braided monoidal category. -/
theorem qTrWith_smul (A B : C) [ExactPairing A B] (r : R) (f : A ⟶ A) :
    qTrWith A B (r • f) = r • qTrWith A B f := by
  simp only [qTrWith, MonoidalLinear.smul_whiskerRight, Linear.comp_smul, Linear.smul_comp]

/-- Categorical two-projector trace expansion of `c = λ₊ • e₊ + λ₋ • e₋` on `V ⊗ V`. -/
theorem qTrWith_two_eigenvalue_decomp (V VV' : C) [ExactPairing (V ⊗ V) VV']
    (c e_plus e_minus : (V ⊗ V) ⟶ (V ⊗ V)) (lam_plus lam_minus : R)
    (hc : c = lam_plus • e_plus + lam_minus • e_minus) :
    qTrWith (V ⊗ V) VV' c =
      lam_plus • qTrWith (V ⊗ V) VV' e_plus + lam_minus • qTrWith (V ⊗ V) VV' e_minus := by
  rw [hc, qTrWith_add, qTrWith_smul, qTrWith_smul]

end CategoricalBraidedTraceLinearity

section AlgebraicPivotalTraceAndHecke

variable {R : Type*} [CommRing R]

/-- **Denominator-Free Pivotal Partial-Trace Dimension Split (`[CommRing R]`):**
For any `R`-algebra `A` (`End_C(V ⊗ V)`), `R`-linear trace `tr : A →ₗ[R] R`, and decomposition
`e_plus + e_minus = 1` with `tr 1 = d * d`, the summand quantum dimensions satisfy
`d_plus + d_minus = d * d`. -/
theorem pivotal_dim_sum_eq_sq {A : Type*} [Ring A] [Algebra R A] (tr : A →ₗ[R] R)
    {e_plus e_minus : A} {d d_plus d_minus : R}
    (heid : e_plus + e_minus = 1) (htr1 : tr 1 = d * d)
    (hp : tr e_plus = d_plus) (hm : tr e_minus = d_minus) :
    d_plus + d_minus = d * d := by
  rw [← hp, ← hm, ← map_add, heid, htr1]

/-- **Denominator-Free Pivotal Partial-Trace Ribbon Relation (`qou-x09d` Item 2):**
Clearing `d` in $\theta_V = \lambda_+ d_+ / d + \lambda_- d_- / d$: if the framing curl gives
`tr c = d * theta_V` and `c = lam_plus • e_plus + lam_minus • e_minus`, then
`d * theta_V = lam_plus * d_plus + lam_minus * d_minus`. -/
theorem pivotal_partial_trace_ribbon {A : Type*} [Ring A] [Algebra R A] (tr : A →ₗ[R] R)
    {c e_plus e_minus : A} {d theta_V lam_plus lam_minus d_plus d_minus : R}
    (hc : c = lam_plus • e_plus + lam_minus • e_minus)
    (hcurl : tr c = d * theta_V) (hp : tr e_plus = d_plus) (hm : tr e_minus = d_minus) :
    d * theta_V = lam_plus * d_plus + lam_minus * d_minus := by
  rw [← hcurl, hc, map_add, map_smul, map_smul, hp, hm, smul_eq_mul, smul_eq_mul]

/-- **Unit-Antisymmetric Specialization (`d_minus = 1` from `Λ²V ≅ 𝟙`):**
Clears denominators in $\theta_V = \lambda_+(d - d^{-1}) + \lambda_- d^{-1}$ over `[CommRing R]`:
$$d \cdot \theta_V = \lambda_+(d^2 - 1) + \lambda_-.$$ -/
theorem pivotal_partial_trace_unit_antisym {A : Type*} [Ring A] [Algebra R A] (tr : A →ₗ[R] R)
    {c e_plus e_minus : A} {d theta_V lam_plus lam_minus d_plus : R}
    (heid : e_plus + e_minus = 1) (hc : c = lam_plus • e_plus + lam_minus • e_minus)
    (htr1 : tr 1 = d * d) (hcurl : tr c = d * theta_V)
    (hp : tr e_plus = d_plus) (hm : tr e_minus = 1) :
    d * theta_V = lam_plus * (d * d - 1) + lam_minus := by
  have hsum : d_plus + 1 = d * d := pivotal_dim_sum_eq_sq tr heid htr1 hp hm
  have hdp : d_plus = d * d - 1 := by linear_combination hsum
  rw [pivotal_partial_trace_ribbon tr hc hcurl hp hm, hdp, mul_one]

/-- **Reconciling `GL_q(2)` vs `Rep_Q(SL_2)` Normalisations (`qou-x09d` Item 5):**
1. In Hecke `GL_q(2)` normalisation (`q * qi = 1`, `d = q + qi`, `λ₊ = q`, `λ₋ = -qi`),
   `λ₊(d² - 1) + λ₋ = q² · d` (so `θ_V = q²`, giving `θ_V² λ₋² = q²` on `Λ²V = det_q ≇ 𝟙`). -/
theorem pivotal_curl_hecke_glq2 (q qi : R) (hq : q * qi = 1) :
    q * ((q + qi) * (q + qi) - 1) + (-qi) = q ^ 2 * (q + qi) := by
  linear_combination (q + qi) * hq

/-- 2. In `Rep_Q(SL_2)` normalisation (`Q * Qi = 1`, `d = Q² + Qi²`, `λ₊ = Q`, `λ₋ = -Qi³`),
   `λ₊(d² - 1) + λ₋ = Q³ · d` AND `(Q³)² · (-Qi³)² = 1` (fully compatible with `Λ²V ≅ 𝟙`). -/
theorem pivotal_curl_rep_slq2 (Q Qi : R) (hQ : Q * Qi = 1) :
    Q * ((Q ^ 2 + Qi ^ 2) * (Q ^ 2 + Qi ^ 2) - 1) + (-Qi ^ 3) = Q ^ 3 * (Q ^ 2 + Qi ^ 2) ∧
      (Q ^ 3) ^ 2 * (-Qi ^ 3) ^ 2 = 1 := by
  refine ⟨?_, ?_⟩
  · linear_combination (Q * (Q * Qi + 1) + Qi ^ 3) * hQ
  · linear_combination (Q ^ 5 * Qi ^ 5 + Q ^ 4 * Qi ^ 4 + Q ^ 3 * Qi ^ 3 +
      Q ^ 2 * Qi ^ 2 + Q * Qi + 1) * hQ

/-- **Two-Projector Sufficiency for the Quadratic Hecke Relation (`[CommRing R]`):**
In any `R`-algebra `A`, if `e_plus + e_minus = 1`, `e_minus * e_plus = 0`, and
`c = lam_plus • e_plus + lam_minus • e_minus`, then `(c - lam_plus)(c - lam_minus) = 0`. -/
theorem two_projector_quadratic_hecke {A : Type*} [Ring A] [Algebra R A]
    {c e_plus e_minus : A} {lam_plus lam_minus : R}
    (heid : e_plus + e_minus = 1) (hmp : e_minus * e_plus = 0)
    (hc : c = lam_plus • e_plus + lam_minus • e_minus) :
    (c - algebraMap R A lam_plus) * (c - algebraMap R A lam_minus) = 0 := by
  have h1 : c - algebraMap R A lam_plus = (lam_minus - lam_plus) • e_minus := by
    rw [sub_smul, Algebra.algebraMap_eq_smul_one, ← heid, smul_add, hc]
    abel
  have h2 : c - algebraMap R A lam_minus = (lam_plus - lam_minus) • e_plus := by
    rw [sub_smul, Algebra.algebraMap_eq_smul_one, ← heid, smul_add, hc]
    abel
  rw [h1, h2, Algebra.smul_mul_assoc, Algebra.mul_smul_comm, hmp, smul_zero, smul_zero]

/-- **Universal Commutative-Ring Vandermonde Obstruction to Quadratic Annihilation:**
Over **every** `[CommRing R]` (zero `IsDomain` assumption!), if three scalars `μ₀, μ₁, μ₂ : R`
all satisfy `(μᵢ - a)(μᵢ - b) = 0` for some `a, b : R`, then their Vandermonde product vanishes:
`(μ₀ - μ₁) * (μ₁ - μ₂) * (μ₂ - μ₀) = 0`. -/
theorem three_channel_vandermonde_zero_of_quadratic {μ₀ μ₁ μ₂ a b : R}
    (h0 : (μ₀ - a) * (μ₀ - b) = 0)
    (h1 : (μ₁ - a) * (μ₁ - b) = 0)
    (h2 : (μ₂ - a) * (μ₂ - b) = 0) :
    (μ₀ - μ₁) * (μ₁ - μ₂) * (μ₂ - μ₀) = 0 := by
  linear_combination (μ₂ - μ₁) * h0 + (μ₀ - μ₂) * h1 + (μ₁ - μ₀) * h2

/-- Diagonal 3-channel endomorphism on `Fin 3 → R` modeling `V_2 ⊗ V_2 = V_4 ⊕ V_2 ⊕ V_0`. -/
def diag3Endo (μ : Fin 3 → R) : Module.End R (Fin 3 → R) where
  toFun v i := μ i * v i
  map_add' x y := by ext i; simp only [Pi.add_apply]; ring
  map_smul' r x := by ext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- If `(diag3Endo μ - a)(diag3Endo μ - b) = 0` in `Module.End R (Fin 3 → R)`, then
`(μ 0 - μ 1) * (μ 1 - μ 2) * (μ 2 - μ 0) = 0` in `R`. -/
theorem diag3Endo_no_quadratic_of_vandermonde_ne_zero (μ : Fin 3 → R)
    (hvand : (μ 0 - μ 1) * (μ 1 - μ 2) * (μ 2 - μ 0) ≠ 0) (a b : R) :
    (diag3Endo μ - algebraMap R (Module.End R (Fin 3 → R)) a) *
      (diag3Endo μ - algebraMap R (Module.End R (Fin 3 → R)) b) ≠ 0 := by
  intro hzero
  have hroot : ∀ i : Fin 3, (μ i - a) * (μ i - b) = 0 := by
    intro i
    let ei : Fin 3 → R := fun j => if j = i then 1 else 0
    have happ := congrFun (LinearMap.congr_fun hzero ei) i
    change ((diag3Endo μ - a • (LinearMap.id : Module.End R (Fin 3 → R)))
      ((diag3Endo μ - b • (LinearMap.id : Module.End R (Fin 3 → R))) ei)) i = 0 at happ
    simp only [LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply,
      diag3Endo, LinearMap.coe_mk, AddHom.coe_mk, Pi.sub_apply, Pi.smul_apply,
      smul_eq_mul, ei, ↓reduceIte, mul_one] at happ
    linear_combination happ
  exact hvand (three_channel_vandermonde_zero_of_quadratic (hroot 0) (hroot 1) (hroot 2))

/-- Spin-1 (`V_2`) `Rep_q(SL_2)` braiding eigenvalues `(q², -1, q⁻⁴)` in `LaurentPolynomial ℤ`
on the three irreducible summands `V_4 ⊕ V_2 ⊕ V_0` of `V_2 ⊗ V_2`. -/
noncomputable def spin1Slq2Eigenvalues : Fin 3 → LaurentPolynomial ℤ :=
  ![LaurentPolynomial.T 2, -1, LaurentPolynomial.T (-4)]

/-- **Explicit Spin-1 `Rep_q(SL_2)` Counterexample (`qou-x09d` Item 2):**
In `R_q = LaurentPolynomial ℤ`, the spin-1 braiding eigenvalues `μ = (q², -1, q⁻⁴)` and twist
`θ_{V_2} = q⁴` satisfy the unit-summand balancing equation `θ_{V_2}² · μ₂² = (q⁴)² · (q⁻⁴)² = 1`
on `V_0 ≅ 𝟙`, yet **no** quadratic Hecke polynomial `(c - a)(c - b) = 0` annihilates `diag3Endo μ`! -/
theorem spin1_slq2_no_quadratic_hecke :
    (LaurentPolynomial.T 4 : LaurentPolynomial ℤ) ^ 2 * (spin1Slq2Eigenvalues 2) ^ 2 = 1 ∧
      ∀ a b : LaurentPolynomial ℤ,
        (diag3Endo spin1Slq2Eigenvalues -
            algebraMap _ (Module.End (LaurentPolynomial ℤ) (Fin 3 → LaurentPolynomial ℤ)) a) *
          (diag3Endo spin1Slq2Eigenvalues -
            algebraMap _ (Module.End (LaurentPolynomial ℤ) (Fin 3 → LaurentPolynomial ℤ)) b) ≠ 0 := by
  refine ⟨?_, fun a b => diag3Endo_no_quadratic_of_vandermonde_ne_zero spin1Slq2Eigenvalues ?_ a b⟩
  · have hval : spin1Slq2Eigenvalues 2 = LaurentPolynomial.T (-4) := rfl
    rw [hval, sq, sq, ← LaurentPolynomial.T_add, ← LaurentPolynomial.T_add,
      ← LaurentPolynomial.T_add]
    norm_num
  · intro hvand
    have h0 : spin1Slq2Eigenvalues 0 = LaurentPolynomial.T 2 := rfl
    have h1 : spin1Slq2Eigenvalues 1 = -1 := rfl
    have h2 : spin1Slq2Eigenvalues 2 = LaurentPolynomial.T (-4) := rfl
    rw [h0, h1, h2] at hvand
    have hpoly : ∀ x y : LaurentPolynomial ℤ,
        (x - (-1)) * (-1 - y) * (y - x) =
          x * x + x * (x * y) + x - y - (x * y) * y - y * y := fun x y => by ring
    rw [hpoly] at hvand
    rw [← LaurentPolynomial.T_add, ← LaurentPolynomial.T_add, ← LaurentPolynomial.T_add,
      ← LaurentPolynomial.T_add, ← LaurentPolynomial.T_add] at hvand
    have hc4 := congrArg (fun f : LaurentPolynomial ℤ => f.toFun 4) hvand
    change (Finsupp.single (2 + 2 : ℤ) (1 : ℤ) 4 +
        Finsupp.single (2 + (2 + -4) : ℤ) (1 : ℤ) 4 +
        Finsupp.single (2 : ℤ) (1 : ℤ) 4 -
        Finsupp.single (-4 : ℤ) (1 : ℤ) 4 -
        Finsupp.single (2 + -4 + -4 : ℤ) (1 : ℤ) 4 -
        Finsupp.single (-4 + -4 : ℤ) (1 : ℤ) 4) = 0 at hc4
    simp only [Finsupp.single_apply] at hc4
    omega

end AlgebraicPivotalTraceAndHecke

/-! ## §2 Open Item 3: Perfect Wedge Pairing `Λ³W ≅ 𝟙 ⟹ Λ²W ≅ Wᘁ` Over `[CommRing R]` -/

section PerfectWedgePairingRankThree

variable {R : Type*} [CommRing R]

/-- Standard basis vectors `e₀, e₁, e₂` of `W = Fin 3 → R`. -/
def stdBasis3 (i : Fin 3) : Fin 3 → R :=
  fun j => if j = i then 1 else 0

theorem vec3_decomp (w : Fin 3 → R) :
    w = w 0 • stdBasis3 0 + w 1 • stdBasis3 1 + w 2 • stdBasis3 2 := by
  ext j
  match j with
  | 0 => simp [stdBasis3]
  | 1 => simp [stdBasis3]
  | 2 => simp [stdBasis3]

/-- Constructive alternating 2-form on `Fin 3 → R` from a linear functional `φ : Dual R (Fin 3 → R)`
via interior contraction with the standard volume 3-form `e₀ ∧ e₁ ∧ e₂`. -/
def dualToAlt2 (φ : Module.Dual R (Fin 3 → R)) :
    AlternatingMap R (Fin 3 → R) R (Fin 2) :=
  AlternatingMap.mk
    (MultilinearMap.mk
      (fun m =>
        φ (stdBasis3 0) * (m 0 1 * m 1 2 - m 0 2 * m 1 1) +
        φ (stdBasis3 1) * (m 0 2 * m 1 0 - m 0 0 * m 1 2) +
        φ (stdBasis3 2) * (m 0 0 * m 1 1 - m 0 1 * m 1 0))
      (fun m i x y => by
        have h10 : (1 : Fin 2) ≠ 0 := fun h => absurd (congrArg Fin.val h) (by decide)
        match i with
        | 0 =>
          have h0 : ∀ z, Function.update m 0 z 0 = z := fun _ => Function.update_self 0 _ m
          have h1 : ∀ z, Function.update m 0 z 1 = m 1 := fun _ =>
            Function.update_of_ne h10 _ m
          simp only [h0, h1, Pi.add_apply]
          ring
        | 1 =>
          have h0 : ∀ z, Function.update m 1 z 0 = m 0 := fun _ =>
            Function.update_of_ne h10.symm _ m
          have h1 : ∀ z, Function.update m 1 z 1 = z := fun _ => Function.update_self 1 _ m
          simp only [h0, h1, Pi.add_apply]
          ring)
      (fun m i c x => by
        have h10 : (1 : Fin 2) ≠ 0 := fun h => absurd (congrArg Fin.val h) (by decide)
        match i with
        | 0 =>
          have h0 : ∀ z, Function.update m 0 z 0 = z := fun _ => Function.update_self 0 _ m
          have h1 : ∀ z, Function.update m 0 z 1 = m 1 := fun _ =>
            Function.update_of_ne h10 _ m
          simp only [h0, h1, Pi.smul_apply, smul_eq_mul]
          ring
        | 1 =>
          have h0 : ∀ z, Function.update m 1 z 0 = m 0 := fun _ =>
            Function.update_of_ne h10.symm _ m
          have h1 : ∀ z, Function.update m 1 z 1 = z := fun _ => Function.update_self 1 _ m
          simp only [h0, h1, Pi.smul_apply, smul_eq_mul]
          ring))
    (fun m i j h_eq h_ne => by
      match i, j with
      | 0, 0 => exact absurd rfl h_ne
      | 0, 1 =>
        dsimp only
        have hm0 : m 0 0 = m 1 0 := congrFun h_eq 0
        have hm1 : m 0 1 = m 1 1 := congrFun h_eq 1
        have hm2 : m 0 2 = m 1 2 := congrFun h_eq 2
        rw [hm0, hm1, hm2]; ring
      | 1, 0 =>
        dsimp only
        have hm0 : m 1 0 = m 0 0 := congrFun h_eq 0
        have hm1 : m 1 1 = m 0 1 := congrFun h_eq 1
        have hm2 : m 1 2 = m 0 2 := congrFun h_eq 2
        rw [hm0, hm1, hm2]; ring
      | 1, 1 => exact absurd rfl h_ne)

/-- Plücker expansion of any alternating 2-form `ω : AlternatingMap R (Fin 3 → R) R (Fin 2)` over
an arbitrary `[CommRing R]`. -/
theorem alt2_plucker_expansion (ω : AlternatingMap R (Fin 3 → R) R (Fin 2))
    (m : Fin 2 → (Fin 3 → R)) :
    ω m =
      ω ![stdBasis3 1, stdBasis3 2] * (m 0 1 * m 1 2 - m 0 2 * m 1 1) +
      ω ![stdBasis3 2, stdBasis3 0] * (m 0 2 * m 1 0 - m 0 0 * m 1 2) +
      ω ![stdBasis3 0, stdBasis3 1] * (m 0 0 * m 1 1 - m 0 1 * m 1 0) := by
  have hm : m = ![m 0, m 1] := by
    ext i j; match i with | 0 => rfl | 1 => rfl
  conv_lhs =>
    rw [hm, vec3_decomp (m 0), vec3_decomp (m 1)]
  have hupd0 : ∀ (x y z : Fin 3 → R), Function.update ![x, y] 0 z = ![z, y] := by
    intro x y z; ext k; match k with | 0 => rfl | 1 => rfl
  have hupd1 : ∀ (x y z : Fin 3 → R), Function.update ![x, y] 1 z = ![x, z] := by
    intro x y z; ext k; match k with | 0 => rfl | 1 => rfl
  have hadd0 : ∀ (a b c v : Fin 3 → R),
      ω ![a + b + c, v] = ω ![a, v] + ω ![b, v] + ω ![c, v] := by
    intro a b c v
    have h1 := ω.map_update_add ![a, v] 0 (a + b) c
    rw [hupd0, hupd0, hupd0] at h1
    have h2 := ω.map_update_add ![a, v] 0 a b
    rw [hupd0, hupd0, hupd0] at h2
    rw [h1, h2]
  have hadd1 : ∀ (u a b c : Fin 3 → R),
      ω ![u, a + b + c] = ω ![u, a] + ω ![u, b] + ω ![u, c] := by
    intro u a b c
    have h1 := ω.map_update_add ![u, a] 1 (a + b) c
    rw [hupd1, hupd1, hupd1] at h1
    have h2 := ω.map_update_add ![u, a] 1 a b
    rw [hupd1, hupd1, hupd1] at h2
    rw [h1, h2]
  have hsmul0 : ∀ (r : R) (u v : Fin 3 → R), ω ![r • u, v] = r * ω ![u, v] := by
    intro r u v
    have hs := ω.map_update_smul ![u, v] 0 r u
    rw [hupd0, hupd0, smul_eq_mul] at hs
    exact hs
  have hsmul1 : ∀ (r : R) (u v : Fin 3 → R), ω ![u, r • v] = r * ω ![u, v] := by
    intro r u v
    have hs := ω.map_update_smul ![u, v] 1 r v
    rw [hupd1, hupd1, smul_eq_mul] at hs
    exact hs
  have hdiag : ∀ i : Fin 3, ω ![stdBasis3 i, stdBasis3 i] = 0 := fun i =>
    ω.map_eq_zero_of_eq ![stdBasis3 i, stdBasis3 i] (i := 0) (j := 1) rfl (by decide)
  have hswap : ∀ (u v : Fin 3 → R), ω ![v, u] = -ω ![u, v] := by
    intro u v
    have hs := ω.map_swap ![u, v] (by decide : (0 : Fin 2) ≠ 1)
    have hvu : (![u, v] ∘ Equiv.swap (0 : Fin 2) 1) = ![v, u] := by
      ext k; match k with | 0 => rfl | 1 => rfl
    rwa [hvu] at hs
  rw [hadd0]
  simp only [hsmul0, hadd1, hsmul1, hdiag 0, hdiag 1, hdiag 2,
    hswap (stdBasis3 0) (stdBasis3 1),
    hswap (stdBasis3 2) (stdBasis3 0),
    hswap (stdBasis3 1) (stdBasis3 2)]
  ring

/-- **Perfect Wedge Pairing Isomorphism `Λ²W ≅ Wᘁ` (`qou-x09d` Item 3, `[CommRing R]`):**
Explicit `R`-linear equivalence between alternating 2-forms on `W = Fin 3 → R` and the dual
module `Module.Dual R (Fin 3 → R)` induced by the unimodular volume 3-form on `W`. -/
def wedgeDualEquiv :
    AlternatingMap R (Fin 3 → R) R (Fin 2) ≃ₗ[R] Module.Dual R (Fin 3 → R) where
  toFun ω :=
    { toFun := fun w =>
        w 0 * ω ![stdBasis3 1, stdBasis3 2] +
        w 1 * ω ![stdBasis3 2, stdBasis3 0] +
        w 2 * ω ![stdBasis3 0, stdBasis3 1]
      map_add' := fun x y => by simp only [Pi.add_apply]; ring
      map_smul' := fun c x => by
        simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring }
  map_add' ω₁ ω₂ := by
    apply LinearMap.ext
    intro w
    simp only [AlternatingMap.add_apply, LinearMap.add_apply, LinearMap.coe_mk, AddHom.coe_mk]
    ring
  map_smul' c ω := by
    apply LinearMap.ext
    intro w
    simp only [AlternatingMap.smul_apply, LinearMap.smul_apply, LinearMap.coe_mk, AddHom.coe_mk,
      smul_eq_mul, RingHom.id_apply]
    ring
  invFun := dualToAlt2
  left_inv ω := by
    ext m
    change dualToAlt2 _ m = ω m
    rw [alt2_plucker_expansion ω m]
    unfold dualToAlt2
    simp [stdBasis3]
  right_inv φ := by
    apply LinearMap.ext
    intro w
    have hw := vec3_decomp w
    conv_rhs => rw [hw]
    simp only [map_add, map_smul, smul_eq_mul, LinearMap.coe_mk, AddHom.coe_mk]
    unfold dualToAlt2
    simp [stdBasis3]

/-- **`SL_3(R)` Equivariance of the Wedge Pairing (`Λ³W ≅ 𝟙`, `[CommRing R]`):**
Whenever `A : Matrix (Fin 3) (Fin 3) R` acts unimodularly on `Λ³W` (`A.det = 1`), the 3-form
determinant pairing `(w, u, v) ↦ det ![w, u, v]` is invariant under simultaneous action of `A`
on `W = Fin 3 → R`. -/
theorem wedge_pairing_sl3_invariant (A : Matrix (Fin 3) (Fin 3) R) (hdet : A.det = 1)
    (w u v : Fin 3 → R) :
    Matrix.det (Matrix.of ![A.mulVec w, A.mulVec u, A.mulVec v]) =
      Matrix.det (Matrix.of ![w, u, v]) := by
  have hmul : Matrix.of ![A.mulVec w, A.mulVec u, A.mulVec v] =
      Matrix.of ![w, u, v] * A.transpose := by
    ext i j
    match i with
    | 0 => simp [Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_three, mul_comm]
    | 1 => simp [Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_three, mul_comm]
    | 2 => simp [Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_three, mul_comm]
  rw [hmul, Matrix.det_mul, Matrix.det_transpose, hdet, mul_one]

end PerfectWedgePairingRankThree

/-! ## §3 Open Item 1: Universal `Sym²(R²)` vs `Λ²(R²)` Rank Exclusion Over Nontrivial `[CommRing R]` -/

section SymmetricVsExteriorRankExclusion

variable (R : Type*) [CommRing R]

/-- Relation submodule generating `Sym²(R²)` inside `(Fin 2 → R) ⊗[R] (Fin 2 → R)`. -/
def symRel2 : Submodule R ((Fin 2 → R) ⊗[R] (Fin 2 → R)) :=
  Submodule.span R {x | ∃ u v : Fin 2 → R, x = u ⊗ₜ[R] v - v ⊗ₜ[R] u}

/-- Universal symmetric square `Sym²(R²)` over `[CommRing R]`. -/
abbrev SymSquare2 : Type _ :=
  ((Fin 2 → R) ⊗[R] (Fin 2 → R)) ⧸ symRel2 R

/-- Relation submodule generating `Λ²(R²)` inside `(Fin 2 → R) ⊗[R] (Fin 2 → R)`. -/
def extRel2 : Submodule R ((Fin 2 → R) ⊗[R] (Fin 2 → R)) :=
  Submodule.span R {x | ∃ u : Fin 2 → R, x = u ⊗ₜ[R] u}

/-- Universal exterior square `Λ²(R²)` over `[CommRing R]`. -/
abbrev ExtSquare2 : Type _ :=
  ((Fin 2 → R) ⊗[R] (Fin 2 → R)) ⧸ extRel2 R

section BasisHelpers

variable {R}

/-- Standard basis vectors `e₀, e₁` of `Fin 2 → R`. -/
def stdBasis2 (i : Fin 2) : Fin 2 → R :=
  fun j => if j = i then 1 else 0

theorem vec2_decomp (u : Fin 2 → R) :
    u = u 0 • stdBasis2 0 + u 1 • stdBasis2 1 := by
  ext j
  match j with
  | 0 => simp [stdBasis2]
  | 1 => simp [stdBasis2]

/-- Symmetric bilinear map `(u, v) ↦ ![u₀v₀, u₀v₁ + u₁v₀, u₁v₁]` lifted to `R² ⊗ R²`. -/
def sym2RawMap : ((Fin 2 → R) ⊗[R] (Fin 2 → R)) →ₗ[R] (Fin 3 → R) :=
  TensorProduct.lift
    { toFun := fun u =>
        { toFun := fun v => ![u 0 * v 0, u 0 * v 1 + u 1 * v 0, u 1 * v 1]
          map_add' := fun v w => by
            ext k; match k with
            | 0 => simp; ring
            | 1 => simp; ring
            | 2 => simp; ring
          map_smul' := fun c v => by
            ext k; match k with
            | 0 => simp [smul_eq_mul]; ring
            | 1 => simp [smul_eq_mul]; ring
            | 2 => simp [smul_eq_mul]; ring }
      map_add' := fun u₁ u₂ => by
        apply LinearMap.ext; intro v; ext k; match k with
        | 0 => simp; ring
        | 1 => simp; ring
        | 2 => simp; ring
      map_smul' := fun c u => by
        apply LinearMap.ext; intro v; ext k; match k with
        | 0 => simp [smul_eq_mul]; ring
        | 1 => simp [smul_eq_mul]; ring
        | 2 => simp [smul_eq_mul]; ring }

/-- Alternating determinant bilinear map `(u, v) ↦ u₀v₁ - u₁v₀` lifted to `R² ⊗ R²`. -/
def ext2RawMap : ((Fin 2 → R) ⊗[R] (Fin 2 → R)) →ₗ[R] R :=
  TensorProduct.lift
    { toFun := fun u =>
        { toFun := fun v => u 0 * v 1 - u 1 * v 0
          map_add' := fun v w => by simp only [Pi.add_apply]; ring
          map_smul' := fun c v => by
            simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring }
      map_add' := fun u₁ u₂ => by
        apply LinearMap.ext; intro v
        simp only [Pi.add_apply, LinearMap.add_apply, LinearMap.coe_mk, AddHom.coe_mk]
        ring
      map_smul' := fun c u => by
        apply LinearMap.ext; intro v
        simp only [Pi.smul_apply, LinearMap.smul_apply, LinearMap.coe_mk, AddHom.coe_mk,
          smul_eq_mul, RingHom.id_apply]
        ring }

theorem symRel2_le_ker_sym2RawMap : symRel2 R ≤ LinearMap.ker (sym2RawMap (R := R)) := by
  rw [symRel2, Submodule.span_le]
  rintro x ⟨u, v, rfl⟩
  rw [SetLike.mem_coe, LinearMap.mem_ker, map_sub]
  ext k
  match k with
  | 0 => simp [sym2RawMap]; ring
  | 1 => simp [sym2RawMap]; ring
  | 2 => simp [sym2RawMap]; ring

theorem extRel2_le_ker_ext2RawMap : extRel2 R ≤ LinearMap.ker (ext2RawMap (R := R)) := by
  rw [extRel2, Submodule.span_le]
  rintro x ⟨u, rfl⟩
  rw [SetLike.mem_coe, LinearMap.mem_ker]
  simp only [ext2RawMap, TensorProduct.lift.tmul, LinearMap.coe_mk, AddHom.coe_mk]
  ring

end BasisHelpers

/-- **Universal Symmetric Square Isomorphism `Sym²(R²) ≃ₗ[R] (Fin 3 → R)` (`[CommRing R]`):** -/
def symSquare2EquivFin3 : SymSquare2 R ≃ₗ[R] (Fin 3 → R) :=
  LinearEquiv.ofLinear
    (Submodule.liftQ (symRel2 R) sym2RawMap symRel2_le_ker_sym2RawMap)
    { toFun := fun c =>
        Submodule.mkQ (symRel2 R)
          (c 0 • (stdBasis2 0 ⊗ₜ[R] stdBasis2 0) +
           c 1 • (stdBasis2 0 ⊗ₜ[R] stdBasis2 1) +
           c 2 • (stdBasis2 1 ⊗ₜ[R] stdBasis2 1))
      map_add' := fun a b => by
        simp only [Pi.add_apply, add_smul, ← map_add]
        congr 1; abel
      map_smul' := fun r a => by
        simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, ← smul_smul, ← smul_add,
          LinearMap.map_smul] }
    (by
      apply LinearMap.ext; intro c; ext k
      match k with
      | 0 => simp [sym2RawMap, stdBasis2]
      | 1 => simp [sym2RawMap, stdBasis2]
      | 2 => simp [sym2RawMap, stdBasis2])
    (by
      apply LinearMap.ext
      intro q
      refine Submodule.Quotient.induction_on (symRel2 R) q fun t => ?_
      refine TensorProduct.induction_on t ?_ ?_ ?_
      · rw [← Submodule.mkQ_apply, map_zero, map_zero]; rfl
      · intro u v
        have hswap_eq :
            Submodule.mkQ (symRel2 R) (stdBasis2 (R := R) 1 ⊗ₜ[R] stdBasis2 0) =
              Submodule.mkQ (symRel2 R) (stdBasis2 0 ⊗ₜ[R] stdBasis2 1) := by
          rw [← sub_eq_zero, ← map_sub, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
          exact Submodule.subset_span ⟨stdBasis2 1, stdBasis2 0, rfl⟩
        change Submodule.mkQ (symRel2 R)
            ((sym2RawMap (u ⊗ₜ[R] v) 0) • (stdBasis2 0 ⊗ₜ[R] stdBasis2 0) +
             (sym2RawMap (u ⊗ₜ[R] v) 1) • (stdBasis2 0 ⊗ₜ[R] stdBasis2 1) +
             (sym2RawMap (u ⊗ₜ[R] v) 2) • (stdBasis2 1 ⊗ₜ[R] stdBasis2 1)) =
          Submodule.mkQ (symRel2 R) (u ⊗ₜ[R] v)
        have hc0 : sym2RawMap (u ⊗ₜ[R] v) 0 = u 0 * v 0 := rfl
        have hc1 : sym2RawMap (u ⊗ₜ[R] v) 1 = u 0 * v 1 + u 1 * v 0 := rfl
        have hc2 : sym2RawMap (u ⊗ₜ[R] v) 2 = u 1 * v 1 := rfl
        rw [hc0, hc1, hc2]
        conv_rhs => rw [vec2_decomp u, vec2_decomp v]
        simp only [TensorProduct.add_tmul, TensorProduct.tmul_add, TensorProduct.smul_tmul,
          TensorProduct.tmul_smul, map_add, map_smul, hswap_eq, add_smul, smul_add, smul_smul]
        rw [mul_comm (v 0) (u 0), mul_comm (v 0) (u 1), mul_comm (v 1) (u 0), mul_comm (v 1) (u 1)]
        abel
      · intro x y hx hy
        rw [← Submodule.mkQ_apply, map_add]
        rw [← Submodule.mkQ_apply] at hx hy
        rw [map_add, map_add, hx, hy])

/-- **Universal Exterior Square Isomorphism `Λ²(R²) ≃ₗ[R] R` (`[CommRing R]`):** -/
def extSquare2EquivRing : ExtSquare2 R ≃ₗ[R] R :=
  LinearEquiv.ofLinear
    (Submodule.liftQ (extRel2 R) ext2RawMap extRel2_le_ker_ext2RawMap)
    { toFun := fun r =>
        Submodule.mkQ (extRel2 R) (r • (stdBasis2 (R := R) 0 ⊗ₜ[R] stdBasis2 1))
      map_add' := fun a b => by simp only [add_smul, map_add]
      map_smul' := fun c a => by
        simp only [smul_eq_mul, RingHom.id_apply, ← smul_smul, LinearMap.map_smul] }
    (by
      apply LinearMap.ext; intro r
      simp [ext2RawMap, stdBasis2])
    (by
      apply LinearMap.ext
      intro q
      refine Submodule.Quotient.induction_on (extRel2 R) q fun t => ?_
      refine TensorProduct.induction_on t ?_ ?_ ?_
      · rw [← Submodule.mkQ_apply, map_zero, map_zero]; rfl
      · intro u v
        have h00 : Submodule.mkQ (extRel2 R) (stdBasis2 (R := R) 0 ⊗ₜ[R] stdBasis2 0) = 0 := by
          rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
          exact Submodule.subset_span ⟨stdBasis2 0, rfl⟩
        have h11 : Submodule.mkQ (extRel2 R) (stdBasis2 (R := R) 1 ⊗ₜ[R] stdBasis2 1) = 0 := by
          rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
          exact Submodule.subset_span ⟨stdBasis2 1, rfl⟩
        have h10 : Submodule.mkQ (extRel2 R) (stdBasis2 (R := R) 1 ⊗ₜ[R] stdBasis2 0) =
            -Submodule.mkQ (extRel2 R) (stdBasis2 0 ⊗ₜ[R] stdBasis2 1) := by
          have hsum0 : Submodule.mkQ (extRel2 R)
              ((stdBasis2 (R := R) 0 + stdBasis2 1) ⊗ₜ[R] (stdBasis2 0 + stdBasis2 1)) = 0 := by
            rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
            exact Submodule.subset_span ⟨stdBasis2 0 + stdBasis2 1, rfl⟩
          simp only [TensorProduct.add_tmul, TensorProduct.tmul_add, map_add, h00, h11,
            zero_add, add_zero] at hsum0
          exact eq_neg_of_add_eq_zero_left hsum0
        change Submodule.mkQ (extRel2 R)
            ((u 0 * v 1 - u 1 * v 0) • (stdBasis2 0 ⊗ₜ[R] stdBasis2 1)) =
          Submodule.mkQ (extRel2 R) (u ⊗ₜ[R] v)
        conv_rhs => rw [vec2_decomp u, vec2_decomp v]
        simp only [TensorProduct.add_tmul, TensorProduct.tmul_add, TensorProduct.smul_tmul,
          TensorProduct.tmul_smul, map_add, map_smul, h00, h11, h10,
          smul_zero, smul_neg, zero_add, add_zero, sub_smul, smul_add, smul_smul]
        rw [mul_comm (v 0) (u 1), mul_comm (v 1) (u 0)]
        abel
      · intro x y hx hy
        rw [← Submodule.mkQ_apply, map_add]
        rw [← Submodule.mkQ_apply] at hx hy
        rw [map_add, map_add, hx, hy])

/-- Over any nontrivial commutative ring `R`, no `R`-linear equivalence `(Fin 3 → R) ≃ₗ[R] R`
exists: for any injective linear `f : (Fin 3 → R) →ₗ[R] R`, `f(f(e₁)·e₀ - f(e₀)·e₁) = 0`
forces `f(e₀) = f(e₁) = 0`, contradicting `e₀ ≠ 0`. -/
theorem no_linearEquiv_fin3_ring [Nontrivial R] :
    IsEmpty ((Fin 3 → R) ≃ₗ[R] R) := by
  refine ⟨fun f => ?_⟩
  let a : R := f (stdBasis3 0)
  let b : R := f (stdBasis3 1)
  have hker : f (b • stdBasis3 0 - a • stdBasis3 1) = f 0 := by
    rw [map_sub, map_smul, map_smul, map_zero, smul_eq_mul, smul_eq_mul]
    change b * a - a * b = 0
    ring
  have hv0 : b • stdBasis3 (R := R) 0 - a • stdBasis3 1 = 0 := f.injective hker
  have ha0 : a = 0 := by
    have h := congrFun hv0 1
    simp only [Pi.sub_apply, Pi.smul_apply, Pi.zero_apply, stdBasis3,
      show (1 : Fin 3) ≠ 0 by decide, ↓reduceIte, smul_eq_mul, mul_one] at h
    linear_combination -h
  have he0 : stdBasis3 (R := R) 0 = 0 := f.injective (by rw [map_zero]; exact ha0)
  have h10 := congrFun he0 0
  simp only [stdBasis3, ↓reduceIte, Pi.zero_apply] at h10
  exact one_ne_zero h10

/-- **Rank-1 Quotient Exclusion of `Sym²(R²)` (`qou-x09d` Item 1, `[CommRing R] [Nontrivial R]`):**
No `R`-linear isomorphism `SymSquare2 R ≃ₗ[R] R` exists over any nontrivial commutative ring `R`,
separating the rank-1 exterior determinant channel from the rank-3 symmetric channel. -/
theorem no_linearEquiv_symSquare2_ring [Nontrivial R] :
    IsEmpty (SymSquare2 R ≃ₗ[R] R) :=
  ⟨fun e => (no_linearEquiv_fin3_ring R).false ((symSquare2EquivFin3 R).symm.trans e)⟩

/-- Likewise, `Sym²(R²)` and `Λ²(R²)` are non-isomorphic as `R`-modules over every nontrivial `R`. -/
theorem no_linearEquiv_symSquare2_extSquare2 [Nontrivial R] :
    IsEmpty (SymSquare2 R ≃ₗ[R] ExtSquare2 R) :=
  ⟨fun e => (no_linearEquiv_symSquare2_ring R).false (e.trans (extSquare2EquivRing R))⟩

/-- Classical swap braiding `TensorProduct.comm` acts by `-1` on the exterior generator of
`ExtSquare2 R` and by `+1` on every element of `SymSquare2 R`. -/
theorem swap_sign_separation_ext_vs_sym :
    Submodule.mkQ (extRel2 R)
        ((TensorProduct.comm R (Fin 2 → R) (Fin 2 → R))
          (stdBasis2 (R := R) 0 ⊗ₜ[R] stdBasis2 1)) =
      -Submodule.mkQ (extRel2 R) (stdBasis2 (R := R) 0 ⊗ₜ[R] stdBasis2 1) ∧
    ∀ u v : Fin 2 → R,
      Submodule.mkQ (symRel2 R)
          ((TensorProduct.comm R (Fin 2 → R) (Fin 2 → R)) (u ⊗ₜ[R] v)) =
        Submodule.mkQ (symRel2 R) (u ⊗ₜ[R] v) := by
  refine ⟨?_, fun u v => ?_⟩
  · simp only [TensorProduct.comm_tmul]
    have hsum0 : Submodule.mkQ (extRel2 R)
        ((stdBasis2 (R := R) 0 + stdBasis2 1) ⊗ₜ[R] (stdBasis2 0 + stdBasis2 1)) = 0 := by
      rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
      exact Submodule.subset_span ⟨stdBasis2 0 + stdBasis2 1, rfl⟩
    have h00 : Submodule.mkQ (extRel2 R) (stdBasis2 (R := R) 0 ⊗ₜ[R] stdBasis2 0) = 0 := by
      rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
      exact Submodule.subset_span ⟨stdBasis2 0, rfl⟩
    have h11 : Submodule.mkQ (extRel2 R) (stdBasis2 (R := R) 1 ⊗ₜ[R] stdBasis2 1) = 0 := by
      rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
      exact Submodule.subset_span ⟨stdBasis2 1, rfl⟩
    simp only [TensorProduct.add_tmul, TensorProduct.tmul_add, map_add, h00, h11,
      zero_add, add_zero] at hsum0
    exact eq_neg_of_add_eq_zero_left hsum0
  · simp only [TensorProduct.comm_tmul]
    rw [← sub_eq_zero, ← map_sub, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
    exact Submodule.subset_span ⟨v, u, rfl⟩

end SymmetricVsExteriorRankExclusion

end QOU.Core.ExteriorPivotalWedgeDuality
