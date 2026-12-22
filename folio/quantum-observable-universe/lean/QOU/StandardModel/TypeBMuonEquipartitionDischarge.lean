/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.MassTheory.MuonN5ConnectorAndFrechet
import QOU.Nuclear.TypeBHiggsPoleSplit

set_option autoImplicit false

/-!
# Conditional Stage-`T2` `[CommRing R]` Discharge of the Type-B `(2, 1)` Boundary-Pole Muon Counterterm (`qou-w5l6`)

Self-contained Stage-`T2` (`[CommRing R]`, `0` `sorry`, `0` custom axioms, `0` coordinate-matrix
or module/linear-map types, `0` field classes, `0` `field_simp`, `0` `classical`, `0` `ℝ`)
formalization of the two-dimensional `(2, 1)` Type-B reflection defect, the six-element Coxeter
normal-form algebra `H_3(R, h)` and its explicit denominator-free two-dimensional representation
`ρ_{(2,1)} : H_3(R, h) →+* Mat2 R`, the three-strand canonical Ocneanu–Markov Wedderburn
projection onto `(2, 1)`, the four-strand Type-B Markov boundary factorization, and `ℤ/3ℤ`
color-singlet valence equipartition across the `N_c = 3` quark legs of the proton:

1. **§1 Type-B `(2, 1)` Reflection Operator `Mat2 R`, Defect Trace `1 - q⁻²`, and Annular Blob Idempotents:**
   - `typeBReflectionDefectTrace`, `typeB_defect_equals_balanced_skein`, and
     `color_singlet_equipartition_forces_third_shift`: exact `[CommRing R]` defect trace
     `tr(I₂ - T₀⁻¹) = (1 - q⁻²) + (1 - 1) = 1 - q⁻² = q⁻¹(q - q⁻¹)` and `ℤ/3ℤ` color-singlet
     valence equipartition `3 * δk = -(1 - q⁻²)` on unit reflection amplitude.
   - `Mat2 R` (`Ring (Mat2 R)`) and `typeBSpinorT0`, `typeBSpinorT0Inv`: explicit `2 × 2` `(2, 1)`
     Type-B boundary operator `T₀ = diag(q², 1)` satisfying `T₀ * T₀⁻¹ = 1`, `T₀⁻¹ * T₀ = 1`,
     `(T₀ - q² • 1)(T₀ - 1) = 0`, `det T₀ = q²`, `tr(1 - T₀⁻¹) = 1 - q⁻²`, and annular blob
     Gram spectral gap `(q² + 1) * tr(1 - T₀⁻¹) = q² - q⁻²`, together with universal cleared
     orthogonal blob projections `E_+ = D - b`, `E_- = a - D` in any associative ring `A`.

2. **§2 Six-Basis Three-Strand Hecke Algebra `H3NF R` and Pure-`(2, 1)` Localization of `V³ - 1`:**
   - `H3NF R` (`Ring (H3NF R)` when parameterized via `mulH3 h`): full `6 × 6` Coxeter normal-form
     multiplication on `{1, σ₁, σ₂, T_{s₁ s₂}, T_{s₂ s₁}, T_{s₁ s₂ s₁}}`, proving associativity,
     quadratic Hecke laws `σ_i² = 1 + h σ_i`, Artin three-strand braid law `σ₁ σ₂ σ₁ = σ₂ σ₁ σ₂`,
     two-sided inversion `σ₂ * σ₂⁻¹ = 1`, and exact normal form of the Borromean core defect
     `V³ - 1 = (σ₁ σ₂⁻¹)³ - 1`.
   - `rho21`: denominator-free `2 × 2` `(2, 1)` representation into `Mat2 R`, proved to be a
     multiplicative unital homomorphism (`rho21_mulH3`), alongside the one-dimensional characters
     `chi3` (`σ_i ↦ q`) and `chi111` (`σ_i ↦ -q⁻¹`). Proves `chi3(V³ - 1) = 0`,
     `chi111(V³ - 1) = 0`, and `chi21(V³ - 1) = tr(ρ_{(2,1)}(V³ - 1)) = -h⁴(h² + 3)`.
   - `trM3_canonical_wedderburn`: proves that at canonical `SL₂` Markov weight `z(q² + 1) = q³`,
     the antisymmetric `(1, 1, 1)` weight vanishes identically across ALL `x ∈ H_3(R, h)`:
     `(q² + 1)² * tr_{M,3}(z, h; x) = (q⁴ + 1) * chi3(x) + q² * chi21(x)`, isolating `V³ - 1`
     purely on the two-dimensional `(2, 1)` baryon sector:
     `(q² + 1)² * tr_{M,3}(z, h; V³ - 1) = q² * chi21(V³ - 1)`.

3. **§3 Four-Strand Type-B Markov Factorization, `ℤ/3ℤ` Baryon Equipartition, and `TypeBHiggsPoleSplitClass` Bridge:**
   - `trM4_typeB_factored_through_defect_and_chi21`: proves
     `tr_{M,4}((V³ - 1)(D₁ - 1)) = (h * z) * tr_{M,3}(z, h; V³ - 1)` with
     `(q² + 1) * (h * z) = q⁴ * tr(1 - T₀⁻¹)`, yielding
     `q²(q² + 1)³ * tr_{M,4}(P₁) = (q² * tr(1 - T₀⁻¹)) * (q⁶ * chi21(V³ - 1)) = -(q² - 1)⁵(q⁴ + q² + 1)`.
   - `borromean_color_singlet_equipartition_cleared` and `typeBHiggsPoleSplitClass_of_equipartition`:
     under `ℤ/3ℤ` color-singlet symmetry (`δk_G = δk_R`, `δk_B = δk_R`) cancelling the coupled
     Type-B Borromean boundary shift `δk_R + δk_G + δk_B + ((h * z) * tr_{M,3}(V³ - 1)) * Λ_Bor = 0`,
     derives `3 * δk_R = -tr_{M,4}(P₁) * Λ_Bor` and constructs `TypeBHiggsPoleSplitClass`
     (`0` global instances), welding directly to `MuonN5ConnectorAndFrechet` (`dM_μ < 0` for `1 < q`).

4. **§4 Pole-Order-1 Homogeneous Cancellation (`i5p0`), First-Order Jet Euler Pole-Order-2 Promotion (`#13221`), and Cleared Koide `Q = 2/3` Downstream Propagation:**
   - `homogeneous_hbar_inv_ratio_cancels`: `(a * ξ) * b = (b * ξ) * a`.
   - `euler_jet_promotes_simple_pole_to_double_pole`: in `DualJet R`, `((q, 1) - 1) * (ξ, dξ) = (q, 1)`
     implies `(q - 1)² * (ξ - q * dξ) = q²` (`(1 - q ∂_q)(ħ_q⁻¹) = ħ_q⁻²`).
   - `koide_three_norm_sq_sub_two_sum_sq` and `koide_jet_tangent_propagation`: exact `[CommRing R]`
     equivalence `3(s_e² + s_μ² + s_τ²) - 2(s_e + s_μ + s_τ)² = s_τ² - 4(s_e + s_μ)s_τ + (s_e² - 4 s_e s_μ + s_μ²)`
     and first-order `DualJet R` tangent law `(2 s_τ - 4(s_e + s_μ)) ds_τ = (4(s_e + s_τ) - 2 s_μ) ds_μ`.

-- Ref: [martin-saleur1994] P. Martin and H. Saleur, Lett. Math. Phys. 30 (1994) 189
-- Ref: [ariki1996] S. Ariki, J. Math. Kyoto Univ. 36 (1996) 789
-- Ref: [hoefsmit1974] P. N. Hoefsmit, Representations of Hecke algebras of finite groups with BN-pairs of classical type, PhD thesis, UBC (1974)
-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988) 349
-- Ref: [koide1983prd] Y. Koide, Phys. Rev. D 28 (1983) 252
-/

namespace QOU.StandardModel.TypeBMuonEquipartitionDischarge

open QOU.MassTheory.MuonN5ConnectorAndFrechet

/-! ## §1. Type-B `(2, 1)` Reflection Operator `Mat2 R`, Defect Trace, and Annular Blob Idempotents -/

section TypeBReflectionAndMat2

/-- Boundary reflection defect trace `tr(I₂ - T₀⁻¹) = (1 - q⁻²) + (1 - 1)` of the two-dimensional
`(2, 1)` Type-B reflection operator `T₀ = diag(q², 1)` over `[CommRing R]`. -/
def typeBReflectionDefectTrace {R : Type*} [CommRing R] (q_inv : R) : R :=
  (1 - q_inv ^ 2) + (1 - 1)

/-- Exact balanced-skein factorization `tr(I₂ - T₀⁻¹) = 1 - q⁻² = q⁻¹(q - q⁻¹)` whenever `q * q⁻¹ = 1`. -/
theorem typeB_defect_equals_balanced_skein {R : Type*} [CommRing R]
    (q q_inv : R) (hq : q * q_inv = 1) :
    typeBReflectionDefectTrace q_inv = q_inv * (q - q_inv) := by
  unfold typeBReflectionDefectTrace
  linear_combination -hq

/-- Under `ℤ/3ℤ` color-singlet symmetry across the `N_c = 3` valence quark strands of the proton
(`δk_G = δk_R`, `δk_B = δk_R`), total reflection-defect cancellation
`δk_R + δk_G + δk_B + tr(I₂ - T₀⁻¹) = 0` uniquely forces `3 * δk_R = -(1 - q⁻²)`. -/
theorem color_singlet_equipartition_forces_third_shift {R : Type*} [CommRing R]
    (q_inv dk_R dk_G dk_B : R)
    (hZ3_1 : dk_G = dk_R) (hZ3_2 : dk_B = dk_R)
    (hCancel : dk_R + dk_G + dk_B + typeBReflectionDefectTrace q_inv = 0) :
    3 * dk_R = -(1 - q_inv ^ 2) := by
  unfold typeBReflectionDefectTrace at hCancel
  rw [hZ3_1, hZ3_2] at hCancel
  linear_combination hCancel

/-- Dedicated Stage-`T2` `2 × 2` endomorphism algebra over `R` (`0` coordinate-matrix imports),
realizing the two-dimensional `(2, 1)` representation of `H_3^B(R, q)`. -/
@[ext]
structure Mat2 (R : Type*) where
  /-- `(1, 1)` entry. -/
  a11 : R
  /-- `(1, 2)` entry. -/
  a12 : R
  /-- `(2, 1)` entry. -/
  a21 : R
  /-- `(2, 2)` entry. -/
  a22 : R
  deriving DecidableEq, Repr

namespace Mat2

section RingOps

variable {R : Type*} [CommRing R]

instance : Zero (Mat2 R) := ⟨⟨0, 0, 0, 0⟩⟩
instance : One (Mat2 R) := ⟨⟨1, 0, 0, 1⟩⟩
instance : Add (Mat2 R) := ⟨fun x y => ⟨x.a11 + y.a11, x.a12 + y.a12, x.a21 + y.a21, x.a22 + y.a22⟩⟩
instance : Neg (Mat2 R) := ⟨fun x => ⟨-x.a11, -x.a12, -x.a21, -x.a22⟩⟩
instance : Sub (Mat2 R) := ⟨fun x y => ⟨x.a11 - y.a11, x.a12 - y.a12, x.a21 - y.a21, x.a22 - y.a22⟩⟩
instance : Mul (Mat2 R) :=
  ⟨fun x y =>
    ⟨x.a11 * y.a11 + x.a12 * y.a21,
     x.a11 * y.a12 + x.a12 * y.a22,
     x.a21 * y.a11 + x.a22 * y.a21,
     x.a21 * y.a12 + x.a22 * y.a22⟩⟩

/-- Scalar embedding `r • I₂` in `Mat2 R`. -/
def scalar (r : R) : Mat2 R := ⟨r, 0, 0, r⟩

/-- Trace `a₁₁ + a₂₂` on `Mat2 R`. -/
def tr (x : Mat2 R) : R := x.a11 + x.a22

/-- Determinant `a₁₁ a₂₂ - a₁₂ a₂₁` on `Mat2 R`. -/
def det (x : Mat2 R) : R := x.a11 * x.a22 - x.a12 * x.a21

@[simp] theorem zero_def : (0 : Mat2 R) = ⟨0, 0, 0, 0⟩ := rfl
@[simp] theorem one_def : (1 : Mat2 R) = ⟨1, 0, 0, 1⟩ := rfl
@[simp] theorem add_def (x y : Mat2 R) :
    x + y = ⟨x.a11 + y.a11, x.a12 + y.a12, x.a21 + y.a21, x.a22 + y.a22⟩ := rfl
@[simp] theorem neg_def (x : Mat2 R) :
    -x = ⟨-x.a11, -x.a12, -x.a21, -x.a22⟩ := rfl
@[simp] theorem sub_def (x y : Mat2 R) :
    x - y = ⟨x.a11 - y.a11, x.a12 - y.a12, x.a21 - y.a21, x.a22 - y.a22⟩ := rfl
@[simp] theorem mul_def (x y : Mat2 R) :
    x * y =
      ⟨x.a11 * y.a11 + x.a12 * y.a21,
       x.a11 * y.a12 + x.a12 * y.a22,
       x.a21 * y.a11 + x.a22 * y.a21,
       x.a21 * y.a12 + x.a22 * y.a22⟩ := rfl

instance : Ring (Mat2 R) where
  add := (· + ·)
  add_assoc a b c := by ext <;> dsimp <;> ring
  zero := 0
  zero_add a := by ext <;> dsimp <;> ring
  add_zero a := by ext <;> dsimp <;> ring
  nsmul := nsmulRec
  neg := Neg.neg
  sub := Sub.sub
  sub_eq_add_neg a b := by ext <;> dsimp <;> ring
  zsmul := zsmulRec
  neg_add_cancel a := by ext <;> dsimp <;> ring
  add_comm a b := by ext <;> dsimp <;> ring
  mul := (· * ·)
  mul_assoc a b c := by ext <;> dsimp <;> ring
  one := 1
  one_mul a := by ext <;> dsimp <;> ring
  mul_one a := by ext <;> dsimp <;> ring
  left_distrib a b c := by ext <;> dsimp <;> ring
  right_distrib a b c := by ext <;> dsimp <;> ring
  zero_mul a := by ext <;> dsimp <;> ring
  mul_zero a := by ext <;> dsimp <;> ring

/-- Cyclic trace symmetry `tr(x * y) = tr(y * x)` on `Mat2 R`. -/
theorem tr_mul_comm (x y : Mat2 R) : tr (x * y) = tr (y * x) := by
  dsimp [tr]
  ring

/-- Multiplicativity of determinant `det(x * y) = det x * det y` on `Mat2 R`. -/
theorem det_mul (x y : Mat2 R) : det (x * y) = det x * det y := by
  dsimp [det]
  ring

end RingOps

end Mat2

/-- Two-dimensional `(2, 1)` Type-B boundary reflection operator `T₀ = diag(q², 1)` in `Mat2 R`. -/
def typeBSpinorT0 {R : Type*} [CommRing R] (q : R) : Mat2 R :=
  ⟨q ^ 2, 0, 0, 1⟩

/-- Inverse Type-B boundary reflection operator `T₀⁻¹ = diag(q⁻², 1)` in `Mat2 R`. -/
def typeBSpinorT0Inv {R : Type*} [CommRing R] (q_inv : R) : Mat2 R :=
  ⟨q_inv ^ 2, 0, 0, 1⟩

/-- Exact operator identities for `T₀ = diag(q², 1)` over `[CommRing R]` (`q * q_inv = 1`):
1. Two-sided invertibility `T₀ * T₀⁻¹ = I₂` and `T₀⁻¹ * T₀ = I₂`;
2. Type-B quadratic relation `(T₀ - q² I₂)(T₀ - I₂) = 0`;
3. Determinant `det T₀ = q²`;
4. Boundary reflection defect trace `tr(I₂ - T₀⁻¹) = typeBReflectionDefectTrace q_inv = 1 - q⁻²`;
5. Annular blob Gram spectral-gap factorization `(q² + 1) * tr(I₂ - T₀⁻¹) = q² - q⁻²`. -/
theorem typeBSpinorT0_properties {R : Type*} [CommRing R]
    (q q_inv : R) (hq : q * q_inv = 1) :
    typeBSpinorT0 q * typeBSpinorT0Inv q_inv = 1 ∧
    typeBSpinorT0Inv q_inv * typeBSpinorT0 q = 1 ∧
    (typeBSpinorT0 q - Mat2.scalar (q ^ 2)) * (typeBSpinorT0 q - 1) = 0 ∧
    Mat2.det (typeBSpinorT0 q) = q ^ 2 ∧
    Mat2.tr (1 - typeBSpinorT0Inv q_inv) = typeBReflectionDefectTrace q_inv ∧
    Mat2.tr (1 - typeBSpinorT0Inv q_inv) = 1 - q_inv ^ 2 ∧
    (q ^ 2 + 1) * Mat2.tr (1 - typeBSpinorT0Inv q_inv) = q ^ 2 - q_inv ^ 2 := by
  have hq2 : q ^ 2 * q_inv ^ 2 = 1 := by
    calc
      q ^ 2 * q_inv ^ 2 = (q * q_inv) ^ 2 := by ring
      _ = 1 := by rw [hq]; ring
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext <;> dsimp [typeBSpinorT0, typeBSpinorT0Inv]
    · linear_combination hq2
    · ring
    · ring
    · ring
  · ext <;> dsimp [typeBSpinorT0, typeBSpinorT0Inv]
    · linear_combination hq2
    · ring
    · ring
    · ring
  · ext <;> dsimp [typeBSpinorT0, Mat2.scalar] <;> ring
  · dsimp [typeBSpinorT0, Mat2.det]; ring
  · dsimp [typeBSpinorT0Inv, Mat2.tr, typeBReflectionDefectTrace]
  · dsimp [typeBSpinorT0Inv, Mat2.tr]; ring
  · dsimp [typeBSpinorT0Inv, Mat2.tr]
    linear_combination -hq2

/-- Universal division-free annular blob orthogonal idempotent decomposition in any associative
ring `A`: if `D : A` satisfies `(D - a)(D - b) = 0` with `a, b` commuting with `D` and each other,
then `E_+ := D - b` and `E_- := a - D` satisfy `E_+ + E_- = a - b`, `E_+ E_- = 0`, `E_- E_+ = 0`,
`E_+² = (a - b) E_+`, and `E_-² = (a - b) E_-` (where `a - b = q² - q⁻²` for `D₁ = σ₀²`). -/
theorem cleared_blob_orthogonal_projections {A : Type*} [Ring A]
    (D a b : A)
    (haD : a * D = D * a) (hbD : b * D = D * b) (hab : a * b = b * a)
    (hquad : (D - a) * (D - b) = 0) :
    let ePlus : A := D - b
    let eMinus : A := a - D
    ePlus + eMinus = a - b ∧
    ePlus * eMinus = 0 ∧
    eMinus * ePlus = 0 ∧
    ePlus * ePlus = (a - b) * ePlus ∧
    eMinus * eMinus = (a - b) * eMinus := by
  intro ePlus eMinus
  have hsum : ePlus + eMinus = a - b := by
    dsimp [ePlus, eMinus]; abel
  have hmp : eMinus * ePlus = 0 := by
    dsimp [ePlus, eMinus]
    rw [show a - D = -(D - a) by abel, neg_mul, hquad, neg_zero]
  have hpm : ePlus * eMinus = 0 := by
    dsimp [ePlus, eMinus]
    calc
      (D - b) * (a - D) = (D * a - b * a) - (D * D - b * D) := by
        simp only [mul_sub, sub_mul]
      _ = (a * D - a * b) - (D * D - D * b) := by
        rw [← haD, ← hab, hbD]
      _ = -((D * D - a * D) - (D * b - a * b)) := by abel
      _ = -((D - a) * (D - b)) := by simp only [mul_sub, sub_mul]
      _ = 0 := by rw [hquad, neg_zero]
  have hpp : ePlus * ePlus = (a - b) * ePlus := by
    rw [← hsum, add_mul, hmp, add_zero]
  have hmm : eMinus * eMinus = (a - b) * eMinus := by
    rw [← hsum, add_mul, hpm, zero_add]
  exact ⟨hsum, hpm, hmp, hpp, hmm⟩

end TypeBReflectionAndMat2

/-! ## §2. Six-Basis Three-Strand Hecke Algebra `H3NF R` and Pure-`(2, 1)` Localization of `V³ - 1` -/

section ThreeStrandHeckePure21

/-- Six-basis Coxeter normal-form carrier for the three-strand Iwahori–Hecke algebra `H_3(R, h)`
over `[CommRing R]` on `{1, σ₁, σ₂, T_{s₁ s₂}, T_{s₂ s₁}, T_{s₁ s₂ s₁}}` (`0` `Matrix`). -/
@[ext]
structure H3NF (R : Type*) where
  /-- Coefficient of `1`. -/
  c1 : R
  /-- Coefficient of `σ₁`. -/
  cs1 : R
  /-- Coefficient of `σ₂`. -/
  cs2 : R
  /-- Coefficient of `T_{s₁ s₂} = σ₁ σ₂`. -/
  cs12 : R
  /-- Coefficient of `T_{s₂ s₁} = σ₂ σ₁`. -/
  cs21 : R
  /-- Coefficient of `T_{s₁ s₂ s₁} = σ₁ σ₂ σ₁ = σ₂ σ₁ σ₂`. -/
  cs121 : R
  deriving DecidableEq, Repr

namespace H3NF

variable {R : Type*} [CommRing R]

instance : Zero (H3NF R) := ⟨⟨0, 0, 0, 0, 0, 0⟩⟩
instance : Add (H3NF R) :=
  ⟨fun x y => ⟨x.c1 + y.c1, x.cs1 + y.cs1, x.cs2 + y.cs2,
               x.cs12 + y.cs12, x.cs21 + y.cs21, x.cs121 + y.cs121⟩⟩
instance : Neg (H3NF R) :=
  ⟨fun x => ⟨-x.c1, -x.cs1, -x.cs2, -x.cs12, -x.cs21, -x.cs121⟩⟩
instance : Sub (H3NF R) :=
  ⟨fun x y => ⟨x.c1 - y.c1, x.cs1 - y.cs1, x.cs2 - y.cs2,
               x.cs12 - y.cs12, x.cs21 - y.cs21, x.cs121 - y.cs121⟩⟩

@[simp] theorem add_c1 (x y : H3NF R) : (x + y).c1 = x.c1 + y.c1 := rfl
@[simp] theorem add_cs1 (x y : H3NF R) : (x + y).cs1 = x.cs1 + y.cs1 := rfl
@[simp] theorem add_cs2 (x y : H3NF R) : (x + y).cs2 = x.cs2 + y.cs2 := rfl
@[simp] theorem add_cs12 (x y : H3NF R) : (x + y).cs12 = x.cs12 + y.cs12 := rfl
@[simp] theorem add_cs21 (x y : H3NF R) : (x + y).cs21 = x.cs21 + y.cs21 := rfl
@[simp] theorem add_cs121 (x y : H3NF R) : (x + y).cs121 = x.cs121 + y.cs121 := rfl
@[simp] theorem sub_c1 (x y : H3NF R) : (x - y).c1 = x.c1 - y.c1 := rfl
@[simp] theorem sub_cs1 (x y : H3NF R) : (x - y).cs1 = x.cs1 - y.cs1 := rfl
@[simp] theorem sub_cs2 (x y : H3NF R) : (x - y).cs2 = x.cs2 - y.cs2 := rfl
@[simp] theorem sub_cs12 (x y : H3NF R) : (x - y).cs12 = x.cs12 - y.cs12 := rfl
@[simp] theorem sub_cs21 (x y : H3NF R) : (x - y).cs21 = x.cs21 - y.cs21 := rfl
@[simp] theorem sub_cs121 (x y : H3NF R) : (x - y).cs121 = x.cs121 - y.cs121 := rfl

/-- Multiplicative unit `1 ∈ H_3(R, h)`. -/
def one : H3NF R := ⟨1, 0, 0, 0, 0, 0⟩

/-- First braid/Hecke generator `σ₁ ∈ H_3(R, h)`. -/
def sig1 : H3NF R := ⟨0, 1, 0, 0, 0, 0⟩

/-- Second braid/Hecke generator `σ₂ ∈ H_3(R, h)`. -/
def sig2 : H3NF R := ⟨0, 0, 1, 0, 0, 0⟩

/-- Inverse generator `σ₂⁻¹ = σ₂ - h · 1 ∈ H_3(R, h)`. -/
def sig2Inv (h : R) : H3NF R := ⟨-h, 0, 1, 0, 0, 0⟩

/-- Right multiplication `x * σ₁` in `H_3(R, h)` (`σ₁² = 1 + h σ₁`). -/
def mulSig1 (h : R) (x : H3NF R) : H3NF R :=
  ⟨x.cs1, x.c1 + h * x.cs1, x.cs21, x.cs121, x.cs2 + h * x.cs21, x.cs12 + h * x.cs121⟩

/-- Right multiplication `x * σ₂` in `H_3(R, h)` (`σ₂² = 1 + h σ₂`, `σ₂ σ₁ σ₂ = σ₁ σ₂ σ₁`). -/
def mulSig2 (h : R) (x : H3NF R) : H3NF R :=
  ⟨x.cs2, x.cs12, x.c1 + h * x.cs2, x.cs1 + h * x.cs12, x.cs121, x.cs21 + h * x.cs121⟩

/-- Scalar multiplication `r • x` in `H_3(R, h)`. -/
def scale (r : R) (x : H3NF R) : H3NF R :=
  ⟨r * x.c1, r * x.cs1, r * x.cs2, r * x.cs12, r * x.cs21, r * x.cs121⟩

/-- Full bilinear associative multiplication on `H_3(R, h)` defined from the six Coxeter basis words. -/
def mul (h : R) (x y : H3NF R) : H3NF R :=
  scale y.c1 x +
  scale y.cs1 (mulSig1 h x) +
  scale y.cs2 (mulSig2 h x) +
  scale y.cs12 (mulSig2 h (mulSig1 h x)) +
  scale y.cs21 (mulSig1 h (mulSig2 h x)) +
  scale y.cs121 (mulSig1 h (mulSig2 h (mulSig1 h x)))

/--Associativity, unit laws, Hecke quadratic relations, Artin braid law, and two-sided inversion
in `H_3(R, h)` over arbitrary `[CommRing R]`. -/
theorem algebra_laws (h : R) (x y z : H3NF R) :
    mul h (mul h x y) z = mul h x (mul h y z) ∧
    mul h one x = x ∧
    mul h x one = x ∧
    mul h sig1 sig1 = one + scale h sig1 ∧
    mul h sig2 sig2 = one + scale h sig2 ∧
    mul h (mul h sig1 sig2) sig1 = mul h (mul h sig2 sig1) sig2 ∧
    mul h sig2 (sig2Inv h) = one ∧
    mul h (sig2Inv h) sig2 = one := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    (ext <;> simp [mul, one, sig1, sig2, sig2Inv, scale, mulSig1, mulSig2] <;> ring)

/-- Elementary hyperbolic step `V = σ₁ σ₂⁻¹ ∈ H_3(R, h)`. -/
def stepV (h : R) : H3NF R :=
  mul h sig1 (sig2Inv h)

/-- Three-strand Borromean core word `V³ = (σ₁ σ₂⁻¹)³ ∈ H_3(R, h)`. -/
def borromeanCoreV3 (h : R) : H3NF R :=
  mul h (mul h (stepV h) (stepV h)) (stepV h)

/-- Exact six-coordinate Coxeter normal form of `V³ - 1` in `H_3(R, h)`:
`V³ - 1 = -h⁴ · 1 - h³(h² + 1) σ₁ + h³ σ₂ + h²(h² + 1) T_{s₁ s₂} - h² T_{s₂ s₁} + 0 · T_{s₁ s₂ s₁}`. -/
theorem borromeanCoreV3_sub_one_eq (h : R) :
    borromeanCoreV3 h - one =
      ⟨-(h ^ 4), -(h ^ 3 * (h ^ 2 + 1)), h ^ 3, h ^ 2 * (h ^ 2 + 1), -(h ^ 2), 0⟩ := by
  ext <;> simp [borromeanCoreV3, stepV, mul, one, sig1, sig2Inv, scale, mulSig1, mulSig2] <;> ring

/-- Generic one-dimensional character `σ_i ↦ u` on `H_3(R, h)` (`u = q` gives `χ_{(3)}`,
`u = -q⁻¹` gives `χ_{(1,1,1)}`). -/
def chi1D (u : R) (x : H3NF R) : R :=
  x.c1 + u * (x.cs1 + x.cs2) + u ^ 2 * (x.cs12 + x.cs21) + u ^ 3 * x.cs121

/-- Whenever `u² = 1 + h u`, `chi1D u` is an algebra homomorphism on `H_3(R, h)`. -/
theorem chi1D_mul (h u : R) (hu : u ^ 2 = 1 + h * u) (x y : H3NF R) :
    chi1D u (mul h x y) = chi1D u x * chi1D u y := by
  have hu2 : u ^ 2 - h * u - 1 = 0 := by linear_combination hu
  simp only [chi1D, mul, scale, mulSig1, mulSig2,
    add_c1, add_cs1, add_cs2, add_cs12, add_cs21, add_cs121]
  linear_combination
    (-h ^ 2 * u ^ 2 * x.cs121 * y.cs121 - h * u ^ 3 * x.cs121 * y.cs121 +
     h * u ^ 2 * (-x.cs12 * y.cs121 - x.cs121 * y.cs12 - x.cs121 * y.cs21 - x.cs21 * y.cs121) -
     h * u * x.cs121 * y.cs121 - u ^ 4 * x.cs121 * y.cs121 +
     u ^ 3 * (-x.cs12 * y.cs121 - x.cs121 * y.cs12 - x.cs121 * y.cs21 - x.cs21 * y.cs121) +
     u ^ 2 * (-x.cs1 * y.cs121 - x.cs12 * y.cs12 - x.cs12 * y.cs21 - x.cs121 * y.cs1 -
              x.cs121 * y.cs121 - x.cs121 * y.cs2 - x.cs2 * y.cs121 - x.cs21 * y.cs12 -
              x.cs21 * y.cs21) +
     u * (-x.cs1 * y.cs12 - x.cs12 * y.cs121 - x.cs12 * y.cs2 - x.cs121 * y.cs12 -
          x.cs121 * y.cs21 - x.cs2 * y.cs21 - x.cs21 * y.cs1 - x.cs21 * y.cs121) -
     x.cs1 * y.cs1 - x.cs12 * y.cs21 - x.cs121 * y.cs121 - x.cs2 * y.cs2 - x.cs21 * y.cs12) * hu2

/-- Denominator-free two-dimensional `(2, 1)` representation `ρ_{(2,1)} : H_3(R, q - q⁻¹) → Mat2 R`
mapping `σ₁ ↦ [[-q⁻¹, 1], [0, q]]` and `σ₂ ↦ [[q, 0], [1, -q⁻¹]]`. -/
def rho21 (q q_inv : R) (x : H3NF R) : Mat2 R :=
  ⟨x.c1 - q_inv * x.cs1 + q * x.cs2 - x.cs21,
   x.cs1 - q_inv * x.cs12 + q * x.cs21 - x.cs121,
   x.cs2 + q * x.cs12 - q_inv * x.cs21 - x.cs121,
   x.c1 + q * x.cs1 - q_inv * x.cs2 - x.cs12⟩

/-- `rho21 q q_inv` is a unital multiplicative algebra homomorphism from `H_3(R, q - q⁻¹)` into
`Mat2 R` over arbitrary `[CommRing R]` (`q * q_inv = 1`). -/
theorem rho21_hom (q q_inv : R) (hq : q * q_inv = 1) (x y : H3NF R) :
    rho21 q q_inv one = 1 ∧
    rho21 q q_inv (mul (q - q_inv) x y) = rho21 q q_inv x * rho21 q q_inv y := by
  have h0 : q * q_inv - 1 = 0 := by linear_combination hq
  refine ⟨?_, ?_⟩
  · ext <;> simp [rho21, one]
  · ext <;> simp only [rho21, mul, scale, mulSig1, mulSig2, Mat2.mul_def,
      add_c1, add_cs1, add_cs2, add_cs12, add_cs21, add_cs121]
    · linear_combination
        ((x.cs1 - x.cs2) * (y.cs2 - y.cs1) + (x.cs12 - x.cs21) * (y.cs12 - y.cs21)) * h0
    · linear_combination
        ((x.cs1 - x.cs2) * (y.cs21 - y.cs12) + (x.cs12 - x.cs21) * (y.cs1 - y.cs2)) * h0
    · linear_combination
        ((x.cs1 - x.cs2) * (y.cs21 - y.cs12) + (x.cs12 - x.cs21) * (y.cs1 - y.cs2)) * h0
    · linear_combination
        ((x.cs1 - x.cs2) * (y.cs2 - y.cs1) + (x.cs12 - x.cs21) * (y.cs12 - y.cs21)) * h0

/-- Two-dimensional `(2, 1)` irreducible character `χ_{(2,1)}(x) := tr(ρ_{(2,1)}(x))` on `H_3(R, h)`. -/
def chi21 (q q_inv : R) (x : H3NF R) : R :=
  Mat2.tr (rho21 q q_inv x)

/-- Closed linear formula `χ_{(2,1)}(x) = 2 c_1 + (q - q⁻¹)(c_{s₁} + c_{s₂}) - (c_{s₁ s₂} + c_{s₂ s₁})`. -/
theorem chi21_formula (q q_inv : R) (x : H3NF R) :
    chi21 q q_inv x =
      2 * x.c1 + (q - q_inv) * (x.cs1 + x.cs2) - (x.cs12 + x.cs21) := by
  dsimp [chi21, rho21, Mat2.tr]
  ring

/-- Three-strand Ocneanu–Markov trace `tr_{M,3}(z, h; x)` on `H_3(R, h)` (`tr(1) = 1`,
`tr(σ_i) = z`, `tr(σ₁ σ₂) = tr(σ₂ σ₁) = z²`, `tr(σ₁ σ₂ σ₁) = z(1 + h z)`). -/
def trM3 (z h : R) (x : H3NF R) : R :=
  x.c1 + z * (x.cs1 + x.cs2) + z ^ 2 * (x.cs12 + x.cs21) + z * (1 + h * z) * x.cs121

/-- **Pure-`(2, 1)` Localization of the Borromean Core `V³ - 1` and Canonical `SL₂` Wedderburn Law:**
Over any `[CommRing R]` with `q : Rˣ` and `h = q - q⁻¹`:
1. Both one-dimensional characters annihilate `V³ - 1`: `χ_{(3)}(V³ - 1) = 0` and `χ_{(1,1,1)}(V³ - 1) = 0`;
2. The two-dimensional `(2, 1)` character evaluates to `χ_{(2,1)}(V³ - 1) = -h⁴(h² + 3)`;
3. At canonical Markov weight `z * (q² + 1) = q³`, EVERY `x : H3NF R` satisfies the exact Wedderburn
   identity `(q² + 1)² * tr_{M,3}(z, h; x) = (q⁴ + 1) * χ_{(3)}(x) + q² * χ_{(2,1)}(x)` (the `(1,1,1)`
   weight vanishes identically);
4. Consequently `(q² + 1)² * tr_{M,3}(z, h; V³ - 1) = q² * χ_{(2,1)}(V³ - 1)` and
   `tr_{M,3}(z, h; V³ - 1) = h⁴(z² - h z - 1)`. -/
theorem borromeanCore_pure_21_and_wedderburn (q : Rˣ) (z : R)
    (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3) :
    let qv : R := (q : R)
    let qi : R := ((q⁻¹ : Rˣ) : R)
    let h : R := qv - qi
    let v3m1 : H3NF R := borromeanCoreV3 h - one
    chi1D qv v3m1 = 0 ∧
    chi1D (-qi) v3m1 = 0 ∧
    chi21 qv qi v3m1 = -(h ^ 4 * (h ^ 2 + 3)) ∧
    (∀ x : H3NF R,
      (qv ^ 2 + 1) ^ 2 * trM3 z h x = (qv ^ 4 + 1) * chi1D qv x + qv ^ 2 * chi21 qv qi x) ∧
    (qv ^ 2 + 1) ^ 2 * trM3 z h v3m1 = qv ^ 2 * chi21 qv qi v3m1 ∧
    trM3 z h v3m1 = h ^ 4 * (z ^ 2 - h * z - 1) := by
  intro qv qi h v3m1
  have hqi : qv * qi = 1 := q.mul_inv
  have h0 : qv * qi - 1 = 0 := by linear_combination hqi
  have hv : v3m1 = ⟨-(h ^ 4), -(h ^ 3 * (h ^ 2 + 1)), h ^ 3, h ^ 2 * (h ^ 2 + 1), -(h ^ 2), 0⟩ :=
    borromeanCoreV3_sub_one_eq h
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hv]
    dsimp [chi1D, h]
    have hqh : qv * (qv - qi) = qv ^ 2 - 1 := by linear_combination -h0
    calc
      -((qv - qi) ^ 4) + qv * (-((qv - qi) ^ 3 * ((qv - qi) ^ 2 + 1)) + (qv - qi) ^ 3) +
          qv ^ 2 * ((qv - qi) ^ 2 * ((qv - qi) ^ 2 + 1) + -((qv - qi) ^ 2)) + qv ^ 3 * 0
        = (qv - qi) ^ 4 * (-(1 : R) - qv * (qv - qi) + qv ^ 2) := by ring
      _ = (qv - qi) ^ 4 * 0 := by rw [hqh]; ring
      _ = 0 := by ring
  · rw [hv]
    dsimp [chi1D, h]
    have hqih : qi * (qv - qi) = 1 - qi ^ 2 := by linear_combination h0
    calc
      -((qv - qi) ^ 4) + -qi * (-((qv - qi) ^ 3 * ((qv - qi) ^ 2 + 1)) + (qv - qi) ^ 3) +
          (-qi) ^ 2 * ((qv - qi) ^ 2 * ((qv - qi) ^ 2 + 1) + -((qv - qi) ^ 2)) + (-qi) ^ 3 * 0
        = (qv - qi) ^ 4 * (-(1 : R) + qi * (qv - qi) + qi ^ 2) := by ring
      _ = (qv - qi) ^ 4 * 0 := by rw [hqih]; ring
      _ = 0 := by ring
  · rw [hv, chi21_formula]
    dsimp [h]
    ring
  · intro x
    rw [chi21_formula]
    dsimp [trM3, chi1D, h]
    have hqh : qv * (qv - qi) = qv ^ 2 - 1 := by linear_combination -h0
    have hz1 : (qv ^ 2 + 1) * z = qv ^ 3 := by linear_combination hz
    have hz2 : (qv ^ 2 + 1) ^ 2 * z ^ 2 = qv ^ 6 := by
      calc
        (qv ^ 2 + 1) ^ 2 * z ^ 2 = ((qv ^ 2 + 1) * z) ^ 2 := by ring
        _ = qv ^ 6 := by rw [hz1]; ring
    have hz3 : (qv ^ 2 + 1) ^ 2 * (z * (1 + (qv - qi) * z)) = qv ^ 3 * (qv ^ 4 + 1) := by
      calc
        (qv ^ 2 + 1) ^ 2 * (z * (1 + (qv - qi) * z))
          = ((qv ^ 2 + 1) * z) * ((qv ^ 2 + 1) + (qv - qi) * ((qv ^ 2 + 1) * z)) := by ring
        _ = qv ^ 3 * ((qv ^ 2 + 1) + (qv - qi) * qv ^ 3) := by rw [hz1]
        _ = qv ^ 3 * ((qv ^ 2 + 1) + qv ^ 2 * (qv * (qv - qi))) := by ring
        _ = qv ^ 3 * ((qv ^ 2 + 1) + qv ^ 2 * (qv ^ 2 - 1)) := by rw [hqh]
        _ = qv ^ 3 * (qv ^ 4 + 1) := by ring
    calc
      (qv ^ 2 + 1) ^ 2 *
          (x.c1 + z * (x.cs1 + x.cs2) + z ^ 2 * (x.cs12 + x.cs21) + z * (1 + (qv - qi) * z) * x.cs121)
        = (qv ^ 2 + 1) ^ 2 * x.c1 +
          (qv ^ 2 + 1) * ((qv ^ 2 + 1) * z) * (x.cs1 + x.cs2) +
          ((qv ^ 2 + 1) ^ 2 * z ^ 2) * (x.cs12 + x.cs21) +
          ((qv ^ 2 + 1) ^ 2 * (z * (1 + (qv - qi) * z))) * x.cs121 := by ring
      _ = (qv ^ 2 + 1) ^ 2 * x.c1 +
          (qv ^ 2 + 1) * qv ^ 3 * (x.cs1 + x.cs2) +
          qv ^ 6 * (x.cs12 + x.cs21) +
          (qv ^ 3 * (qv ^ 4 + 1)) * x.cs121 := by rw [hz1, hz2, hz3]
      _ = (qv ^ 4 + 1) * (x.c1 + qv * (x.cs1 + x.cs2) + qv ^ 2 * (x.cs12 + x.cs21) + qv ^ 3 * x.cs121) +
          qv ^ 2 * (2 * x.c1 + (qv - qi) * (x.cs1 + x.cs2) - (x.cs12 + x.cs21)) +
          qv * (qv * qi - 1) * (x.cs1 + x.cs2) := by ring
      _ = (qv ^ 4 + 1) * (x.c1 + qv * (x.cs1 + x.cs2) + qv ^ 2 * (x.cs12 + x.cs21) + qv ^ 3 * x.cs121) +
          qv ^ 2 * (2 * x.c1 + (qv - qi) * (x.cs1 + x.cs2) - (x.cs12 + x.cs21)) := by
        rw [h0]; ring
  · have hwed :
        (qv ^ 2 + 1) ^ 2 * trM3 z h v3m1 =
          (qv ^ 4 + 1) * chi1D qv v3m1 + qv ^ 2 * chi21 qv qi v3m1 := by
      rw [chi21_formula]
      dsimp [trM3, chi1D, h]
      have hqh : qv * (qv - qi) = qv ^ 2 - 1 := by linear_combination -h0
      have hz1 : (qv ^ 2 + 1) * z = qv ^ 3 := by linear_combination hz
      have hz2 : (qv ^ 2 + 1) ^ 2 * z ^ 2 = qv ^ 6 := by
        calc
          (qv ^ 2 + 1) ^ 2 * z ^ 2 = ((qv ^ 2 + 1) * z) ^ 2 := by ring
          _ = qv ^ 6 := by rw [hz1]; ring
      have hz3 : (qv ^ 2 + 1) ^ 2 * (z * (1 + (qv - qi) * z)) = qv ^ 3 * (qv ^ 4 + 1) := by
        calc
          (qv ^ 2 + 1) ^ 2 * (z * (1 + (qv - qi) * z))
            = ((qv ^ 2 + 1) * z) * ((qv ^ 2 + 1) + (qv - qi) * ((qv ^ 2 + 1) * z)) := by ring
          _ = qv ^ 3 * ((qv ^ 2 + 1) + (qv - qi) * qv ^ 3) := by rw [hz1]
          _ = qv ^ 3 * ((qv ^ 2 + 1) + qv ^ 2 * (qv * (qv - qi))) := by ring
          _ = qv ^ 3 * ((qv ^ 2 + 1) + qv ^ 2 * (qv ^ 2 - 1)) := by rw [hqh]
          _ = qv ^ 3 * (qv ^ 4 + 1) := by ring
      calc
        (qv ^ 2 + 1) ^ 2 *
            (v3m1.c1 + z * (v3m1.cs1 + v3m1.cs2) + z ^ 2 * (v3m1.cs12 + v3m1.cs21) +
              z * (1 + (qv - qi) * z) * v3m1.cs121)
          = (qv ^ 2 + 1) ^ 2 * v3m1.c1 +
            (qv ^ 2 + 1) * qv ^ 3 * (v3m1.cs1 + v3m1.cs2) +
            qv ^ 6 * (v3m1.cs12 + v3m1.cs21) +
            (qv ^ 3 * (qv ^ 4 + 1)) * v3m1.cs121 := by
          linear_combination
            (v3m1.cs1 + v3m1.cs2) * (qv ^ 2 + 1) * hz1 +
            (v3m1.cs12 + v3m1.cs21) * hz2 +
            v3m1.cs121 * hz3
        _ = (qv ^ 4 + 1) *
              (v3m1.c1 + qv * (v3m1.cs1 + v3m1.cs2) + qv ^ 2 * (v3m1.cs12 + v3m1.cs21) +
                qv ^ 3 * v3m1.cs121) +
            qv ^ 2 * (2 * v3m1.c1 + (qv - qi) * (v3m1.cs1 + v3m1.cs2) - (v3m1.cs12 + v3m1.cs21)) +
            qv * (qv * qi - 1) * (v3m1.cs1 + v3m1.cs2) := by ring
        _ = (qv ^ 4 + 1) *
              (v3m1.c1 + qv * (v3m1.cs1 + v3m1.cs2) + qv ^ 2 * (v3m1.cs12 + v3m1.cs21) +
                qv ^ 3 * v3m1.cs121) +
            qv ^ 2 * (2 * v3m1.c1 + (qv - qi) * (v3m1.cs1 + v3m1.cs2) - (v3m1.cs12 + v3m1.cs21)) := by
          rw [h0]; ring
    have hc3 : chi1D qv v3m1 = 0 := by
      rw [hv]; dsimp [chi1D, h]
      have hqh : qv * (qv - qi) = qv ^ 2 - 1 := by linear_combination -h0
      calc
        -((qv - qi) ^ 4) + qv * (-((qv - qi) ^ 3 * ((qv - qi) ^ 2 + 1)) + (qv - qi) ^ 3) +
            qv ^ 2 * ((qv - qi) ^ 2 * ((qv - qi) ^ 2 + 1) + -((qv - qi) ^ 2)) + qv ^ 3 * 0
          = (qv - qi) ^ 4 * (-(1 : R) - qv * (qv - qi) + qv ^ 2) := by ring
        _ = (qv - qi) ^ 4 * 0 := by rw [hqh]; ring
        _ = 0 := by ring
    rw [hwed, hc3]
    ring
  · rw [hv]
    dsimp [trM3]
    ring

end H3NF

end ThreeStrandHeckePure21

/-! ## §3. Type-B Four-Strand Markov Factorization, `ℤ/3ℤ` Baryon Equipartition, and `TypeBHiggsPoleSplitClass` Bridge -/

section FourStrandFactorizationAndDischarge

/-- **Exact Factorization of `tr_{M,4}((V³ - 1)(D₁ - 1))` Through `Mat2.tr(I₂ - T₀⁻¹)` and `χ_{(2,1)}(V³ - 1)`:**
Over any `[CommRing R]` with `q : Rˣ`, `h = q - q⁻¹`, and `z * (q² + 1) = q³`:
1. The Type-B boundary strand Markov factor `tr_M(D₁ - 1) = h * z` satisfies
   `(q² + 1) * (h * z) = q⁴ * Mat2.tr(1 - typeBSpinorT0Inv q⁻¹) = q² * (q² - 1)`;
2. The four-strand Type-B Markov trace factors as
   `(h * z) * H3NF.trM3 z h (V³ - 1) = h⁵ * z * (z² - h z - 1)`;
3. Clearing `(q²)(q² + 1)³` expresses the four-strand Markov trace directly as the product of the
   `Mat2 R` Type-B reflection defect trace and the pure-`(2, 1)` `H_3(R, h)` Borromean character:
   `q²(q² + 1)³ * ((h * z) * H3NF.trM3 z h (V³ - 1))`
   `= (q² * Mat2.tr(1 - typeBSpinorT0Inv q⁻¹)) * (q⁶ * H3NF.chi21 q q⁻¹ (V³ - 1))`
   `= -((q² - 1)⁵ * (q⁴ + q² + 1))`. -/
theorem trM4_typeB_factored_through_defect_and_chi21 {R : Type*} [CommRing R]
    (q : Rˣ) (z : R) (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3) :
    let qv : R := (q : R)
    let qi : R := ((q⁻¹ : Rˣ) : R)
    let h : R := qv - qi
    let v3m1 : H3NF R := H3NF.borromeanCoreV3 h - H3NF.one
    (qv ^ 2 + 1) * (h * z) = qv ^ 4 * Mat2.tr (1 - typeBSpinorT0Inv qi) ∧
    (h * z) * H3NF.trM3 z h v3m1 = h ^ 5 * z * (z ^ 2 - h * z - 1) ∧
    qv ^ 2 * (qv ^ 2 + 1) ^ 3 * ((h * z) * H3NF.trM3 z h v3m1) =
      (qv ^ 2 * Mat2.tr (1 - typeBSpinorT0Inv qi)) * (qv ^ 6 * H3NF.chi21 qv qi v3m1) ∧
    qv ^ 2 * (qv ^ 2 + 1) ^ 3 * ((h * z) * H3NF.trM3 z h v3m1) =
      -((qv ^ 2 - 1) ^ 5 * (qv ^ 4 + qv ^ 2 + 1)) := by
  intro qv qi h v3m1
  have hqi : qv * qi = 1 := q.mul_inv
  have hqh : qv * h = qv ^ 2 - 1 := by
    dsimp [h]
    linear_combination -hqi
  have hq2qi2 : qv ^ 2 * qi ^ 2 = 1 := by
    calc
      qv ^ 2 * qi ^ 2 = (qv * qi) ^ 2 := by ring
      _ = 1 := by rw [hqi]; ring
  have hbor := H3NF.borromeanCore_pure_21_and_wedderburn q z hz
  dsimp only at hbor
  have htr1 : (qv ^ 2 + 1) * (h * z) = qv ^ 4 * Mat2.tr (1 - typeBSpinorT0Inv qi) := by
    dsimp [typeBSpinorT0Inv, Mat2.tr]
    calc
      (qv ^ 2 + 1) * (h * z) = h * (z * (qv ^ 2 + 1)) := by ring
      _ = h * qv ^ 3 := by rw [hz]
      _ = qv ^ 2 * (qv * h) := by ring
      _ = qv ^ 2 * (qv ^ 2 - 1) := by rw [hqh]
      _ = qv ^ 4 * ((1 - qi ^ 2) + (1 - 1)) := by
        linear_combination qv ^ 2 * hq2qi2
  have htr2 : (h * z) * H3NF.trM3 z h v3m1 = h ^ 5 * z * (z ^ 2 - h * z - 1) := by
    rw [hbor.2.2.2.2.2]
    ring
  have hcl :
      qv ^ 2 * (qv ^ 2 + 1) ^ 3 * (h ^ 5 * z * (z ^ 2 - h * z - 1)) =
        -((qv ^ 2 - 1) ^ 5 * (qv ^ 4 + qv ^ 2 + 1)) :=
    typeB_markov_counterterm_cleared q z hz
  have hprod :
      (qv ^ 2 * Mat2.tr (1 - typeBSpinorT0Inv qi)) * (qv ^ 6 * H3NF.chi21 qv qi v3m1) =
        -((qv ^ 2 - 1) ^ 5 * (qv ^ 4 + qv ^ 2 + 1)) := by
    rw [hbor.2.2.1]
    dsimp [typeBSpinorT0Inv, Mat2.tr]
    have hdef_cl : qv ^ 2 * ((1 - qi ^ 2) + (1 - 1)) = qv ^ 2 - 1 := by
      linear_combination -hq2qi2
    have h3q_cl : qv ^ 2 * (h ^ 2 + 3) = qv ^ 4 + qv ^ 2 + 1 := by
      dsimp [h]
      linear_combination -2 * qv ^ 2 * hqi + hq2qi2
    calc
      (qv ^ 2 * ((1 - qi ^ 2) + (1 - 1))) * (qv ^ 6 * -(h ^ 4 * (h ^ 2 + 3)))
        = -((qv ^ 2 * ((1 - qi ^ 2) + (1 - 1))) * (qv * h) ^ 4 * (qv ^ 2 * (h ^ 2 + 3))) := by
          ring
      _ = -((qv ^ 2 - 1) * (qv ^ 2 - 1) ^ 4 * (qv ^ 4 + qv ^ 2 + 1)) := by
          rw [hdef_cl, hqh, h3q_cl]
      _ = -((qv ^ 2 - 1) ^ 5 * (qv ^ 4 + qv ^ 2 + 1)) := by ring
  refine ⟨htr1, htr2, ?_, ?_⟩
  · rw [htr2, hcl, hprod]
  · rw [htr2, hcl]

/-- **`ℤ/3ℤ` Color-Singlet Valence Equipartition of the Coupled Type-B Borromean Shift:**
When the proton's three cyclic quark legs `(dk_R, dk_G, dk_B)` carry `ℤ/3ℤ`-symmetric shifts
(`dk_G = dk_R`, `dk_B = dk_R`) cancelling the coupled `(2, 1)` Type-B Borromean boundary trace
`dk_R + dk_G + dk_B + ((h * z) * H3NF.trM3 z h (V³ - 1)) * Λ_Bor = 0` at `z(q² + 1) = q³`,
each valence leg satisfies `3 * dk_R = -(h⁵ * z * (z² - h z - 1)) * Λ_Bor` and cleared rational
identity `q²(q² + 1)³ * (3 * dk_R) = (q² - 1)⁵(q⁴ + q² + 1) * Λ_Bor`. -/
theorem borromean_color_singlet_equipartition_cleared {R : Type*} [CommRing R]
    (q : Rˣ) (z lambdaBor dk_R dk_G dk_B : R)
    (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3)
    (hZ3_1 : dk_G = dk_R) (hZ3_2 : dk_B = dk_R)
    (hCancel :
      dk_R + dk_G + dk_B +
        (((q : R) - ((q⁻¹ : Rˣ) : R)) * z) *
          H3NF.trM3 z ((q : R) - ((q⁻¹ : Rˣ) : R))
            (H3NF.borromeanCoreV3 ((q : R) - ((q⁻¹ : Rˣ) : R)) - H3NF.one) *
          lambdaBor = 0) :
    let qv : R := (q : R)
    let h : R := qv - ((q⁻¹ : Rˣ) : R)
    3 * dk_R = -(h ^ 5 * z * (z ^ 2 - h * z - 1)) * lambdaBor ∧
    qv ^ 2 * (qv ^ 2 + 1) ^ 3 * (3 * dk_R) =
      (qv ^ 2 - 1) ^ 5 * (qv ^ 4 + qv ^ 2 + 1) * lambdaBor := by
  intro qv h
  have hfac := (trM4_typeB_factored_through_defect_and_chi21 q z hz)
  dsimp only at hfac
  rw [hZ3_1, hZ3_2, hfac.2.1] at hCancel
  have h3 : 3 * dk_R = -(h ^ 5 * z * (z ^ 2 - h * z - 1)) * lambdaBor := by
    dsimp [h, qv]
    linear_combination hCancel
  refine ⟨h3, ?_⟩
  have hcl := typeB_markov_counterterm_cleared q z hz
  dsimp only at hcl
  calc
    qv ^ 2 * (qv ^ 2 + 1) ^ 3 * (3 * dk_R)
      = -((qv ^ 2 * (qv ^ 2 + 1) ^ 3 * (h ^ 5 * z * (z ^ 2 - h * z - 1)))) * lambdaBor := by
        rw [h3]; ring
    _ = (qv ^ 2 - 1) ^ 5 * (qv ^ 4 + qv ^ 2 + 1) * lambdaBor := by
        dsimp [qv, h]
        rw [hcl]; ring

/-- **Constructive Stage-`T2` `[CommRing R]` Discharge into `TypeBHiggsPoleSplitClass`:**
Under canonical Markov weight `z(q² + 1) = q³` and `ℤ/3ℤ` color-singlet valence equipartition
across the three Borromean quark strands (`dk_G = dk_R`, `dk_B = dk_R`,
`dk_R + dk_G + dk_B + ((h * z) * tr_{M,3}(V³ - 1)) * Λ_Bor = 0`), together with the pole-corrected
proton pin `2 * m_μ * F_Bor - (12 - dk_R) = r_{pe}` and strong/two-channel character definitions,
`QOU.Nuclear.TypeBHiggsPoleSplit.TypeBHiggsPoleSplitClass` holds (`0` global instances, `0` `sorry`).
The result is conditional: the equipartition `hZ3_1`, `hZ3_2`, the cancellation `hCancel` with
free `lambdaBor`, the shifted pin `hpin` (`12 - dk_R`) and the character definitions are
hypotheses, not derived. -/
theorem typeBHiggsPoleSplitClass_of_equipartition {R : Type*} [CommRing R]
    (q : Rˣ) (z mP mMu fBor rPe dk_R dk_G dk_B lambdaBor deltaMnpStrong emSplit deltaMnp : R)
    (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3)
    (hZ3_1 : dk_G = dk_R) (hZ3_2 : dk_B = dk_R)
    (hCancel :
      dk_R + dk_G + dk_B +
        (((q : R) - ((q⁻¹ : Rˣ) : R)) * z) *
          H3NF.trM3 z ((q : R) - ((q⁻¹ : Rˣ) : R))
            (H3NF.borromeanCoreV3 ((q : R) - ((q⁻¹ : Rˣ) : R)) - H3NF.one) *
          lambdaBor = 0)
    (hpin : 2 * mMu * fBor - (12 - dk_R) = rPe)
    (hstrong : deltaMnpStrong = ((q : R) ^ 2 - 1) ^ 4 * mP)
    (htwo :
      deltaMnp =
        (((q : R) ^ 4 - (((q⁻¹ : Rˣ) : R) ^ 4)) *
          ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 4) * mP + emSplit) :
    QOU.Nuclear.TypeBHiggsPoleSplit.TypeBHiggsPoleSplitClass
      q z mP mMu fBor rPe dk_R lambdaBor deltaMnpStrong emSplit deltaMnp := by
  let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
  have heq := (borromean_color_singlet_equipartition_cleared q z lambdaBor dk_R dk_G dk_B
    hz hZ3_1 hZ3_2 hCancel).1
  have htr4 := QOU.Nuclear.TypeBHiggsPoleSplit.trM4_poleSplitP₁ z h
  have hchi31 := (QOU.Nuclear.TypeBHiggsPoleSplit.chi31_poleSplitP₁ q).2
  have hchidiff := QOU.Nuclear.TypeBHiggsPoleSplit.chi211_sub_chi31_poleSplitP₁ q
  refine
    { canonical_markov_z := hz
      per_quark_pole_counterterm := ?_
      proton_pin_with_pole := hpin
      strong_np_character_split := ?_
      two_channel_np_split := ?_ }
  · rw [htr4]
    exact heq
  · rw [hchi31, hstrong]
    ring
  · rw [hchidiff, htwo]

/-- **Strict Ordered-Ring Sign & Proton-Pinned Muon Downward Shift Discharge (`1 < q`):**
When `1 < q`, `z(q² + 1) = q³`, `0 < Λ_Bor`, `0 < D_η`, and `(dk_R, dk_G, dk_B)` satisfy `ℤ/3ℤ`
color-singlet equipartition on the coupled Type-B Borromean boundary trace with proton-pin Fréchet
sensitivity `D_η * dM_μ = 2 * (-dk_R)`, the reflection defect trace is strictly positive
(`0 < tr(I₂ - T₀⁻¹)`), the four-strand Markov trace is strictly negative (`tr_{M,4}(P₁) < 0`),
the per-quark counterterm is strictly positive (`0 < dk_R`), and the induced muon mass shift is
strictly negative (`dM_μ < 0`). -/
theorem equipartition_discharges_negative_muon_shift
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (z lambdaBor dk_R dk_G dk_B dEta dmMu : R)
    (hq1 : (1 : R) < (q : R))
    (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3)
    (hLam : 0 < lambdaBor)
    (hZ3_1 : dk_G = dk_R) (hZ3_2 : dk_B = dk_R)
    (hCancel :
      dk_R + dk_G + dk_B +
        (((q : R) - ((q⁻¹ : Rˣ) : R)) * z) *
          H3NF.trM3 z ((q : R) - ((q⁻¹ : Rˣ) : R))
            (H3NF.borromeanCoreV3 ((q : R) - ((q⁻¹ : Rˣ) : R)) - H3NF.one) *
          lambdaBor = 0)
    (hdEta : 0 < dEta)
    (hSens : dEta * dmMu = 2 * (-dk_R)) :
    let qi : R := ((q⁻¹ : Rˣ) : R)
    let h : R := (q : R) - qi
    0 < Mat2.tr (1 - typeBSpinorT0Inv qi) ∧
    h ^ 5 * z * (z ^ 2 - h * z - 1) < 0 ∧
    0 < dk_R ∧
    dmMu < 0 := by
  intro qi h
  have hq_pos : (0 : R) < (q : R) := lt_trans zero_lt_one hq1
  have hqi : (q : R) * qi = 1 := q.mul_inv
  have hqi_pos : 0 < qi := by
    rcases lt_trichotomy qi 0 with hlt | hz0 | hgt
    · have : (q : R) * qi < 0 := mul_neg_of_pos_of_neg hq_pos hlt
      linarith
    · rw [hz0, mul_zero] at hqi
      linarith [zero_lt_one (α := R)]
    · exact hgt
  have hh_pos : 0 < h := by
    have hqh : (q : R) * h = (q : R) ^ 2 - 1 := by
      dsimp [h]
      linear_combination -hqi
    have hq2_pos : (0 : R) < (q : R) ^ 2 - 1 := by nlinarith
    have hprod : 0 < (q : R) * h := by rw [hqh]; exact hq2_pos
    exact (mul_pos_iff_of_pos_left hq_pos).mp hprod
  have hdef_pos : 0 < Mat2.tr (1 - typeBSpinorT0Inv qi) := by
    have hdef_eq : Mat2.tr (1 - typeBSpinorT0Inv qi) = qi * h := by
      rw [(typeBSpinorT0_properties (q : R) qi hqi).2.2.2.2.1]
      exact typeB_defect_equals_balanced_skein (q : R) qi hqi
    rw [hdef_eq]
    exact mul_pos hqi_pos hh_pos
  have heq := (borromean_color_singlet_equipartition_cleared q z lambdaBor dk_R dk_G dk_B
    hz hZ3_1 hZ3_2 hCancel).1
  have hdk3 : 3 * dk_R = -(((h ^ 5 * z * (z ^ 2 - h * z - 1)) * lambdaBor)) := by
    dsimp [h]
    linear_combination heq
  have hfre := typeB_poleSplit_induces_negative_dM_mu
    q z lambdaBor dk_R dEta dmMu hq1 hz hLam hdk3 hdEta hSens
  exact ⟨hdef_pos, hfre.1, hfre.2.1, hfre.2.2⟩

end FourStrandFactorizationAndDischarge

/-! ## §4. Pole-Order-1 Homogeneous Cancellation (`i5p0`), Euler Pole-Order-2 Jet Promotion (`#13221`), and Cleared Koide `Q = 2/3` Propagation -/

section PoleOrderAndKoidePropagation

/-- **Pole-Order-1 Homogeneous `ħ_q⁻¹` Cancellation (`i5p0`):**
In any commutative ring `R`, two linear `ħ_q⁻¹` functionals `L_a(ξ) = a * ξ` and `L_b(ξ) = b * ξ`
satisfy `(a * ξ) * b = (b * ξ) * a`, cancelling the `ξ = ħ_q⁻¹` pole identically in any ratio. -/
theorem homogeneous_hbar_inv_ratio_cancels {R : Type*} [CommRing R] (a b xi : R) :
    (a * xi) * b = (b * xi) * a := by
  ring

/-- **First-Order Jet Euler Operator `1 - q ∂_q` Promotes Pole Order `1 → 2` (`#13221`):**
In `DualJet R`, if `(ξ, dξ)` satisfies the cleared simple-pole jet equation
`((q, 1) - 1) * (ξ, dξ) = (q, 1)` (modeling `ξ(q) = q / (q - 1) = ħ_q⁻¹` with `∂_q`), then
`(q - 1)² * (ξ - q * dξ) = q²` (modeling `(1 - q ∂_q)(ħ_q⁻¹) = q² / (q - 1)² = ħ_q⁻²`) while any
constant `(c, 0)` has zero tangent (`(c, 0).jet = 0`). -/
theorem euler_jet_promotes_simple_pole_to_double_pole {R : Type*} [CommRing R]
    (q xi dxi c : R)
    (hSimplePole : (DualJet.mkJet q 1 - 1) * DualJet.mkJet xi dxi = DualJet.mkJet q 1) :
    (q - 1) ^ 2 * (xi - q * dxi) = q ^ 2 ∧
    (DualJet.const c).jet = 0 := by
  have hval : (q - 1) * xi = q := by
    have hv := congrArg DualJet.val hSimplePole
    simp only [DualJet.mul_val, DualJet.sub_val, DualJet.mkJet_val, DualJet.one_val] at hv
    exact hv
  have hjet : (q - 1) * dxi + xi = 1 := by
    have hj := congrArg DualJet.jet hSimplePole
    simp only [DualJet.mul_jet, DualJet.sub_val, DualJet.sub_jet,
      DualJet.mkJet_val, DualJet.mkJet_jet, DualJet.one_val, DualJet.one_jet] at hj
    linear_combination hj
  refine ⟨?_, rfl⟩
  linear_combination (2 * q - 1) * hval - q * (q - 1) * hjet

/-- Cleared Koide `Q = 2/3` quadratic polynomial in square-root mass variables `(s_e, s_μ, s_τ)`:
`s_τ² - 4(s_e + s_μ) s_τ + (s_e² - 4 s_e s_μ + s_μ²)`. -/
def koideClearedPoly {R : Type*} [CommRing R] (se smu stau : R) : R :=
  stau ^ 2 - 4 * (se + smu) * stau + (se ^ 2 - 4 * se * smu + smu ^ 2)

/-- Exact `[CommRing R]` equivalence between the `Q = 2/3` Koide relation
`3(s_e² + s_μ² + s_τ²) = 2(s_e + s_μ + s_τ)²` and `koideClearedPoly se smu stau = 0`, plus
first-order `DualJet R` tangent propagation from `(s_μ, ds_μ)` into `(s_τ, ds_τ)` at fixed `s_e`. -/
theorem koide_cleared_quadratic_and_jet_propagation {R : Type*} [CommRing R]
    (se smu dsmu stau dstau : R)
    (hKoideJet :
      koideClearedPoly (DualJet.const se) (DualJet.mkJet smu dsmu) (DualJet.mkJet stau dstau) = 0) :
    3 * (se ^ 2 + smu ^ 2 + stau ^ 2) - 2 * (se + smu + stau) ^ 2 =
      koideClearedPoly se smu stau ∧
    koideClearedPoly se smu stau = 0 ∧
    (2 * stau - 4 * (se + smu)) * dstau = (4 * (se + stau) - 2 * smu) * dsmu := by
  have h4 : (4 : DualJet R) = DualJet.const 4 := by
    rw [show (4 : DualJet R) = 1 + 1 + 1 + 1 by ring]
    ext <;> simp <;> ring
  have hval := congrArg DualJet.val hKoideJet
  have hjet := congrArg DualJet.jet hKoideJet
  unfold koideClearedPoly at hval hjet
  rw [h4] at hval hjet
  simp only [DualJet.add_val, DualJet.add_jet, DualJet.sub_val, DualJet.sub_jet,
    DualJet.mul_val, DualJet.mul_jet, DualJet.sq_val, DualJet.sq_jet,
    DualJet.const_val, DualJet.const_jet, DualJet.mkJet_val, DualJet.mkJet_jet,
    DualJet.zero_val, DualJet.zero_jet] at hval hjet
  refine ⟨?_, ?_, ?_⟩
  · unfold koideClearedPoly; ring
  · unfold koideClearedPoly; linear_combination hval
  · linear_combination hjet

/-- Constructive rational non-vacuity witness at `q = 2 ∈ ℚˣ` (`z = 8/5`, `h = 3/2`,
`tr(I₂ - T₀⁻¹) = 3/4 ≠ 0`, `δk_R > 0`), certifying that the `ℤ/3ℤ` color-singlet equipartition
discharge is satisfiable at `q > 1` with `0` global instances. -/
theorem typeB_equipartition_discharge_nonvacuous_rat :
    ∃ (q : ℚˣ) (z lambdaBor dk : ℚ),
      (1 : ℚ) < (q : ℚ) ∧
      z * ((q : ℚ) ^ 2 + 1) = (q : ℚ) ^ 3 ∧
      0 < Mat2.tr (1 - typeBSpinorT0Inv ((q⁻¹ : ℚˣ) : ℚ)) ∧
      0 < dk ∧
      dk + dk + dk +
        (((q : ℚ) - ((q⁻¹ : ℚˣ) : ℚ)) * z) *
          H3NF.trM3 z ((q : ℚ) - ((q⁻¹ : ℚˣ) : ℚ))
            (H3NF.borromeanCoreV3 ((q : ℚ) - ((q⁻¹ : ℚˣ) : ℚ)) - H3NF.one) *
          lambdaBor = 0 := by
  let q : ℚˣ := Units.mk0 (2 : ℚ) (by norm_num)
  let h : ℚ := (q : ℚ) - ((q⁻¹ : ℚˣ) : ℚ)
  let z : ℚ := 8 / 5
  let lambdaBor : ℚ := 7
  let tr4 : ℚ := (h * z) * H3NF.trM3 z h (H3NF.borromeanCoreV3 h - H3NF.one)
  let dk : ℚ := -(tr4 * lambdaBor) / 3
  refine ⟨q, z, lambdaBor, dk, by norm_num [q], by norm_num [q, z], ?_, ?_, ?_⟩
  · simp [typeBSpinorT0Inv, Mat2.tr, q]
    norm_num
  · have hbor : H3NF.borromeanCoreV3 h - H3NF.one =
        ⟨-(h ^ 4), -(h ^ 3 * (h ^ 2 + 1)), h ^ 3, h ^ 2 * (h ^ 2 + 1), -(h ^ 2), 0⟩ :=
      H3NF.borromeanCoreV3_sub_one_eq h
    dsimp only [dk, tr4]
    rw [hbor]
    dsimp [H3NF.trM3, h, z, lambdaBor, q]
    norm_num
  · dsimp [dk]
    ring

/-- **Bundled Stage-`T2` `[CommRing R]` Package Theorem (`thm:type-b-muon-equipartition-discharge`):**
Combines:
1. Two-dimensional `(2, 1)` Type-B reflection operator `T₀ = diag(q², 1)` identities, reflection
   defect trace `tr(I₂ - T₀⁻¹) = 1 - q⁻² = q⁻¹(q - q⁻¹)`, annular blob Gram gap
   `(q² + 1) tr(I₂ - T₀⁻¹) = q² - q⁻²`, and unit `ℤ/3ℤ` equipartition `3 * δk_unit = -(1 - q⁻²)`;
2. Three-strand `H_3(R, h)` pure-`(2, 1)` Borromean localization (`χ_{(3)}(V³ - 1) = 0`,
   `χ_{(1,1,1)}(V³ - 1) = 0`, `χ_{(2,1)}(V³ - 1) = -h⁴(h² + 3)`) and canonical `SL₂` Wedderburn
   projection `(q² + 1)² tr_{M,3}(z, h; x) = (q⁴ + 1) χ_{(3)}(x) + q² χ_{(2,1)}(x)`;
3. Four-strand Type-B Markov boundary factorization through `tr(I₂ - T₀⁻¹)` and `χ_{(2,1)}(V³ - 1)`
   plus `ℤ/3ℤ` color-singlet Borromean equipartition `q²(q² + 1)³ (3 * δk_R) = (q² - 1)⁵(q⁴ + q² + 1) Λ_Bor`;
4. Pole-order-1 homogeneous cancellation (`(a * ξ) * b = (b * ξ) * a`), first-order jet Euler
   pole-order-2 promotion `(q - 1)² (ξ - q dξ) = q²`, and cleared Koide `Q = 2/3` quadratic
   tangent propagation. -/
theorem type_b_muon_equipartition_discharge_package
    {R : Type*} [CommRing R] (q : Rˣ) (z lambdaBor : R)
    (dkUnit_R dkUnit_G dkUnit_B : R)
    (dk_R dk_G dk_B : R)
    (a b xi dxi se smu dsmu stau dstau : R)
    (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3)
    (hZ3u_1 : dkUnit_G = dkUnit_R) (hZ3u_2 : dkUnit_B = dkUnit_R)
    (hCancelUnit :
      dkUnit_R + dkUnit_G + dkUnit_B + typeBReflectionDefectTrace ((q⁻¹ : Rˣ) : R) = 0)
    (hZ3_1 : dk_G = dk_R) (hZ3_2 : dk_B = dk_R)
    (hCancelBor :
      dk_R + dk_G + dk_B +
        (((q : R) - ((q⁻¹ : Rˣ) : R)) * z) *
          H3NF.trM3 z ((q : R) - ((q⁻¹ : Rˣ) : R))
            (H3NF.borromeanCoreV3 ((q : R) - ((q⁻¹ : Rˣ) : R)) - H3NF.one) *
          lambdaBor = 0)
    (hSimplePole :
      (DualJet.mkJet (q : R) 1 - 1) * DualJet.mkJet xi dxi = DualJet.mkJet (q : R) 1)
    (hKoideJet :
      koideClearedPoly (DualJet.const se) (DualJet.mkJet smu dsmu) (DualJet.mkJet stau dstau) = 0) :
    let qv : R := (q : R)
    let qi : R := ((q⁻¹ : Rˣ) : R)
    let h : R := qv - qi
    let v3m1 : H3NF R := H3NF.borromeanCoreV3 h - H3NF.one
    ((typeBSpinorT0 qv - Mat2.scalar (qv ^ 2)) * (typeBSpinorT0 qv - 1) = 0 ∧
     Mat2.det (typeBSpinorT0 qv) = qv ^ 2 ∧
     Mat2.tr (1 - typeBSpinorT0Inv qi) = 1 - qi ^ 2 ∧
     typeBReflectionDefectTrace qi = qi * h ∧
     (qv ^ 2 + 1) * Mat2.tr (1 - typeBSpinorT0Inv qi) = qv ^ 2 - qi ^ 2 ∧
     3 * dkUnit_R = -(1 - qi ^ 2)) ∧
    (H3NF.chi1D qv v3m1 = 0 ∧
     H3NF.chi1D (-qi) v3m1 = 0 ∧
     H3NF.chi21 qv qi v3m1 = -(h ^ 4 * (h ^ 2 + 3)) ∧
     (∀ x : H3NF R,
       (qv ^ 2 + 1) ^ 2 * H3NF.trM3 z h x =
         (qv ^ 4 + 1) * H3NF.chi1D qv x + qv ^ 2 * H3NF.chi21 qv qi x) ∧
     (qv ^ 2 + 1) ^ 2 * H3NF.trM3 z h v3m1 = qv ^ 2 * H3NF.chi21 qv qi v3m1) ∧
    ((qv ^ 2 + 1) * (h * z) = qv ^ 4 * Mat2.tr (1 - typeBSpinorT0Inv qi) ∧
     qv ^ 2 * (qv ^ 2 + 1) ^ 3 * ((h * z) * H3NF.trM3 z h v3m1) =
       (qv ^ 2 * Mat2.tr (1 - typeBSpinorT0Inv qi)) * (qv ^ 6 * H3NF.chi21 qv qi v3m1) ∧
     3 * dk_R = -(h ^ 5 * z * (z ^ 2 - h * z - 1)) * lambdaBor ∧
     qv ^ 2 * (qv ^ 2 + 1) ^ 3 * (3 * dk_R) =
       (qv ^ 2 - 1) ^ 5 * (qv ^ 4 + qv ^ 2 + 1) * lambdaBor) ∧
    ((a * xi) * b = (b * xi) * a ∧
     (qv - 1) ^ 2 * (xi - qv * dxi) = qv ^ 2 ∧
     3 * (se ^ 2 + smu ^ 2 + stau ^ 2) - 2 * (se + smu + stau) ^ 2 =
       koideClearedPoly se smu stau ∧
     (2 * stau - 4 * (se + smu)) * dstau = (4 * (se + stau) - 2 * smu) * dsmu) := by
  intro qv qi h v3m1
  have hqi : qv * qi = 1 := q.mul_inv
  have ht0 := typeBSpinorT0_properties qv qi hqi
  have hbor := H3NF.borromeanCore_pure_21_and_wedderburn q z hz
  have hfac := trM4_typeB_factored_through_defect_and_chi21 q z hz
  have heq := borromean_color_singlet_equipartition_cleared q z lambdaBor dk_R dk_G dk_B
    hz hZ3_1 hZ3_2 hCancelBor
  have heul := euler_jet_promotes_simple_pole_to_double_pole qv xi dxi 0 hSimplePole
  have hkoi := koide_cleared_quadratic_and_jet_propagation se smu dsmu stau dstau hKoideJet
  exact
    ⟨⟨ht0.2.2.1, ht0.2.2.2.1, ht0.2.2.2.2.2.1,
      typeB_defect_equals_balanced_skein qv qi hqi,
      ht0.2.2.2.2.2.2,
      color_singlet_equipartition_forces_third_shift qi dkUnit_R dkUnit_G dkUnit_B
        hZ3u_1 hZ3u_2 hCancelUnit⟩,
     ⟨hbor.1, hbor.2.1, hbor.2.2.1, hbor.2.2.2.1, hbor.2.2.2.2.1⟩,
     ⟨hfac.1, hfac.2.2.1, heq.1, heq.2⟩,
     ⟨homogeneous_hbar_inv_ratio_cancels a b xi, heul.1, hkoi.1, hkoi.2.2⟩⟩

end PoleOrderAndKoidePropagation

end QOU.StandardModel.TypeBMuonEquipartitionDischarge
