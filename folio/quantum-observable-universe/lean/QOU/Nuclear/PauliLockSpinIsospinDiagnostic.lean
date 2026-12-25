import Mathlib.Algebra.Order.Ring.Unbundled.Basic
import Mathlib.RingTheory.Nilpotent.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import QOU.BraidsAndKnots.S5SO3FiberAction
import Mathlib.Tactic.Ring

/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
set_option autoImplicit false

/-!
# Diagnostic Algebra and Representation Obstructions for the Pauli-Lock Interface (`qou-o43i`)

Bean `qou-o43i` establishes that the Pauli-lock S-wave separability lemma has zero non-circular
corpus instantiation sites: the isospin projector scalar pair is constructed on `H₂` / `H₃`,
whereas no corpus spin carrier constructs a two-channel spin projector scalar pair (`BringFiberAction`
maps `A5Irrep → IcosahedralRotation`, and `SpinFromSo3Fiber` constrains `levelCoeff : ℕ → R` on the
three-strand Borromean expansion).

This module supplies the exact generic algebraic and representation-theoretic foundations behind
that diagnosis, without positing a circular `fSpin := fIso` instantiation:

1. **Necessary and sufficient scalar equality under unit-sum normalization**
   (`unit_sum_channel_diff_eq`, `unit_sum_channel_degenerate_iff_equal_scalars`):
   whenever both two-channel projector pairs partition unity (`sPlus + sMinus = 1` and
   `isoPlus + isoMinus = 1`), the opposite-channel difference reduces linearly to
   `sPlus * isoMinus - sMinus * isoPlus = sPlus - isoPlus`. Over an integral domain at nonzero
   orbital weight `fEll ≠ 0`, channel degeneracy holds **if and only if** `sPlus = isoPlus` and
   `sMinus = isoMinus`. Thus the equal-scalars hypothesis is not merely sufficient; for normalized
   projector pairs it is equivalent to S-wave channel degeneracy.
2. **Reciprocal rescaling invariance and unit-sum product deficit**
   (`reciprocal_rescale_preserves_product`, `unit_sum_product_deficit_eq_sq_diff`):
   the two-channel product invariant `(μp * t) * (μm * t⁻¹) = μp * μm` for a unit `t`
   and the exact deficit identity `1 - 4 * (μp * μm) = (μp - μm) ^ 2`.
3. **Corpus isospin projector scalars and two-row `SU(2)` closed forms**
   (`isoMuPlus`, `isoMuMinus`, `isoMu_eq_h2_weights`, `isoMu_eq_h3_branching_of_radical`,
   `isoMu_disjoint_from_admissible_bond`, `isoMuPlus_twoRow_closed_form`,
   `isoMuMinus_twoRow_closed_form`, `pauliLockedProduct_twoRow_closed_form`,
   `isoMu_twoRow_product_deficit`, `isoMu_twoRow_prod_lt_quarter`):
   the projector scalars of `QOU.QBeta.InterfaceScalar` and `QOU.QBeta.GramSignature`, for a unit `q` such that
   `q + q⁻¹` is a unit, and, with the denominators cleared, the closed forms at the two-row `SU(2)` Markov parameter
   `z = q ^ 3 / (q ^ 2 + 1)`:
   `μ₊(q) = (q⁴ + q² + 1) / (q² + 1)²`, `μ₋(q) = q² / (q² + 1)²`, and
   `1 - 4 μ₊(q) μ₋(q) = (q⁴ + 1)² / (q² + 1)⁴ > 0`.
4. **Spin-side `SO(3)` / `A₅` vs `2I` spinor obstruction and classical-spin mismatch**
   (`a5Irrep_no_two_dim_spinor`, `binaryIcosahedral_two_dim_spinors`, `spinor_square_dim_decomp`,
   `classicalSpin_eq_twoRowIso_iff_q_sq_eq_one`):
   `A₅ ≅ I ⊂ SO(3)` has zero 2-dimensional irreps (`dims = [1, 3, 3, 4, 5]`), whereas its binary
   icosahedral spin cover `2I ⊂ SU(2)` carries two 2-dimensional spinor irreps whose tensor square
   splits dimensionally as `1 + 3 = 4` (`A ⊕ T₁`). On that undeformed `1 ⊕ 3` decomposition, the
   normalized spin weights `(3/4, 1/4)` agree with `(μ₊(q), μ₋(q))` **if and only if** `q² = 1`,
   with exact discrepancy `(q² - 1)² / (4 (q² + 1)²)`; this needs a reduced ring, and over any commutative ring the
   condition is `(q² - 1)² = 0`.

Base ring (§7c): commutative rings, a domain, a reduced or an ordered commutative ring where stated, plus discrete
`ℕ` representation dimensions — zero `ℝ` specialization.
-/

namespace QOU.Nuclear.PauliLockSpinIsospinDiagnostic

open QOU.BraidsAndKnots

section SeparableChannelAlgebra

/-- Difference of opposite-channel separable products factors through the common orbital weight. -/
theorem channel_product_diff_factor {R : Type*} [CommRing R]
    (sPlus sMinus isoPlus isoMinus fEll : R) :
    (sPlus * isoMinus * fEll) - (sMinus * isoPlus * fEll)
      = (sPlus * isoMinus - sMinus * isoPlus) * fEll := by
  ring

/-- Under unit-sum normalization on both channels (`sPlus + sMinus = 1` and
`isoPlus + isoMinus = 1`), the antisymmetrized cross-product collapses linearly to `sPlus - isoPlus`. -/
theorem unit_sum_channel_diff_eq {R : Type*} [CommRing R]
    (sPlus sMinus isoPlus isoMinus : R)
    (hs : sPlus + sMinus = 1) (hi : isoPlus + isoMinus = 1) :
    sPlus * isoMinus - sMinus * isoPlus = sPlus - isoPlus := by
  linear_combination sPlus * hi - isoPlus * hs

/-- **Converse of the equal-scalars condition under unit-sum normalization.**
Over an integral domain at nonzero S-wave orbital factor `fEll ≠ 0`, two unit-sum channel scalar
pairs produce equal S-wave separable products **if and only if** the two scalar pairs coincide
componentwise (`sPlus = isoPlus ∧ sMinus = isoMinus`). -/
theorem unit_sum_channel_degenerate_iff_equal_scalars {R : Type*} [CommRing R] [IsDomain R]
    (sPlus sMinus isoPlus isoMinus fEll : R)
    (hs : sPlus + sMinus = 1) (hi : isoPlus + isoMinus = 1) (hf : fEll ≠ 0) :
    sPlus * isoMinus * fEll = sMinus * isoPlus * fEll ↔
      (sPlus = isoPlus ∧ sMinus = isoMinus) := by
  constructor
  · intro hdeg
    have hfac : (sPlus * isoMinus - sMinus * isoPlus) * fEll = 0 := by
      linear_combination hdeg
    have hzero : sPlus * isoMinus - sMinus * isoPlus = 0 :=
      (mul_eq_zero.mp hfac).resolve_right hf
    rw [unit_sum_channel_diff_eq sPlus sMinus isoPlus isoMinus hs hi] at hzero
    have hp : sPlus = isoPlus := sub_eq_zero.mp hzero
    have hm : sMinus = isoMinus := by linear_combination hs - hi - hp
    exact ⟨hp, hm⟩
  · rintro ⟨rfl, rfl⟩
    ring

/-- Reciprocal rescaling `(μp, μm) ↦ (μp t, μm t⁻¹)` by a unit `t` preserves the product `μp * μm`. -/
theorem reciprocal_rescale_preserves_product {R : Type*} [CommRing R]
    (μp μm : R) (t : Rˣ) : (μp * t) * (μm * ↑t⁻¹) = μp * μm := by
  linear_combination (μp * μm) * t.mul_inv

/-- Whenever `μp + μm = 1`, the deficit from the `1 / 4` balanced product ceiling equals the
squared channel split `(μp - μm) ^ 2` in division-free form `1 - 4 * (μp * μm) = (μp - μm) ^ 2`. -/
theorem unit_sum_product_deficit_eq_sq_diff {R : Type*} [CommRing R]
    (μp μm : R) (hsum : μp + μm = 1) :
    1 - 4 * (μp * μm) = (μp - μm) ^ 2 := by
  linear_combination (μp + μm + 1) * (-hsum)

end SeparableChannelAlgebra

section IsospinProjectorScalars

/-! The parameter `q` is a unit, and `t` is an inverse of `[2]_q = q + q⁻¹` (`ht`). So `q² + 1 = q [2]_q` is a unit
as well, and the two-row Markov parameter `q³ / (q² + 1)` is `q² t`. -/

variable {R : Type*} [CommRing R]

/-- The symmetric (`T = 1`) Hecke projector scalar `(z + q⁻¹) / (q + q⁻¹)` of `InterfaceScalar`, with
`t = (q + q⁻¹)⁻¹`. -/
def isoMuPlus (q : Rˣ) (t z : R) : R := (z + ↑q⁻¹) * t

/-- The antisymmetric (`T = 0`) Hecke projector scalar `(q - z) / (q + q⁻¹)` of `InterfaceScalar`, with
`t = (q + q⁻¹)⁻¹`. -/
def isoMuMinus (q : Rˣ) (t z : R) : R := (q - z) * t

variable {q : Rˣ} {t : R}

/-- `isoMuPlus` and `isoMuMinus` sum to `1`. -/
theorem isoMu_sum_eq_one (ht : ((q : R) + ↑q⁻¹) * t = 1) (z : R) :
    isoMuPlus q t z + isoMuMinus q t z = 1 := by
  unfold isoMuPlus isoMuMinus; linear_combination ht

/-- **Corpus `H₂` identification**: the two-strand Wedderburn weights `(y₂, y₁₁)` determined by
`y₂ + y₁₁ = 1` and `y₂ * q + y₁₁ * (-q⁻¹) = z` coincide with `(isoMuPlus q t z, isoMuMinus q t z)`. -/
theorem isoMu_eq_h2_weights (ht : ((q : R) + ↑q⁻¹) * t = 1) {y₂ y₁₁ z : R}
    (hnorm : y₂ + y₁₁ = 1) (htr : y₂ * q + y₁₁ * (-↑q⁻¹) = z) :
    y₂ = isoMuPlus q t z ∧ y₁₁ = isoMuMinus q t z := by
  unfold isoMuPlus isoMuMinus
  constructor
  · linear_combination (-y₂) * ht + (↑q⁻¹ * t) * hnorm + t * htr
  · linear_combination (-y₁₁) * ht + (q * t) * hnorm - t * htr

/-- **Corpus `H₃` radical-quotient identification**: when the alternating `(1,1,1)` weight vanishes
on `H₃`, `isoMuMinus q t z = y₂₁` and `isoMuPlus q t z = 1 - y₂₁`. -/
theorem isoMu_eq_h3_branching_of_radical (ht : ((q : R) + ↑q⁻¹) * t = 1) {z y₃ y₂₁ : R}
    (hone : y₃ + 2 * y₂₁ = 1) (hz : q * y₃ + (q - ↑q⁻¹) * y₂₁ = z) :
    isoMuMinus q t z = y₂₁ ∧ isoMuPlus q t z = 1 - y₂₁ := by
  have h : isoMuMinus q t z = y₂₁ := by
    unfold isoMuMinus
    linear_combination y₂₁ * ht - (q * t) * hone + t * hz
  exact ⟨h, by linear_combination isoMu_sum_eq_one ht z - h⟩

/-- **Band disjointness**: over an ordered commutative ring, no single-bond admissible interface scalar `z + d`
(`d ∈ [-h, 0]`) equals either `isoMuMinus q t z` or `isoMuPlus q t z` when the band-separation inequalities hold. -/
theorem isoMu_disjoint_from_admissible_bond [LinearOrder R] [IsStrictOrderedRing R]
    (ht : ((q : R) + ↑q⁻¹) * t = 1) {z h d : R} (hs : 0 < (q : R) + ↑q⁻¹)
    (hlo : q - z < (z - h) * (q + ↑q⁻¹)) (hhi : z * (q + ↑q⁻¹) < z + ↑q⁻¹)
    (hd_lo : -h ≤ d) (hd_hi : d ≤ 0) :
    z + d ≠ isoMuMinus q t z ∧ z + d ≠ isoMuPlus q t z := by
  have key : ∀ a : R, z + d = a * t → (z + d) * (q + ↑q⁻¹) = a := fun a e => by
    rw [e]; linear_combination a * ht
  constructor
  · intro e
    have e1 := key _ e
    have := mul_le_mul_of_nonneg_right (show z - h ≤ z + d by linarith) hs.le
    linarith
  · intro e
    have e1 := key _ e
    have := mul_le_mul_of_nonneg_right (show z + d ≤ z by linarith) hs.le
    linarith

/-- `(q² + 1) t = q`: so `q² + 1` is a unit. -/
theorem sq_add_one_mul (ht : ((q : R) + ↑q⁻¹) * t = 1) : ((q : R) ^ 2 + 1) * t = q := by
  linear_combination (q : R) * ht - t * q.mul_inv

theorem isUnit_sq_add_one (ht : ((q : R) + ↑q⁻¹) * t = 1) : IsUnit ((q : R) ^ 2 + 1) :=
  isUnit_of_mul_isUnit_left (sq_add_one_mul ht ▸ q.isUnit)

/-- Closed form of `isoMuPlus` at the two-row `SU(2)` Markov parameter `z` with `(q² + 1) z = q³`:
`(q² + 1)² isoMuPlus = q⁴ + q² + 1`. -/
theorem isoMuPlus_twoRow_closed_form (ht : ((q : R) + ↑q⁻¹) * t = 1) {z : R}
    (hz : ((q : R) ^ 2 + 1) * z = q ^ 3) :
    ((q : R) ^ 2 + 1) ^ 2 * isoMuPlus q t z = q ^ 4 + q ^ 2 + 1 := by
  unfold isoMuPlus
  linear_combination ((q : R) ^ 2 + 1) * (z + ↑q⁻¹) * sq_add_one_mul ht + (q : R) * hz + (q ^ 2 + 1 : R) * q.mul_inv

/-- Closed form of `isoMuMinus` at the two-row `SU(2)` Markov parameter: `(q² + 1)² isoMuMinus = q²`. -/
theorem isoMuMinus_twoRow_closed_form (ht : ((q : R) + ↑q⁻¹) * t = 1) {z : R}
    (hz : ((q : R) ^ 2 + 1) * z = q ^ 3) :
    ((q : R) ^ 2 + 1) ^ 2 * isoMuMinus q t z = q ^ 2 := by
  unfold isoMuMinus
  linear_combination ((q : R) ^ 2 + 1) * (q - z) * sq_add_one_mul ht - (q : R) * hz

/-- Closed form of the Pauli-locked equal-scalar product `μ₊(q) · μ₋(q)` at the two-row parameter. -/
theorem pauliLockedProduct_twoRow_closed_form (ht : ((q : R) + ↑q⁻¹) * t = 1) {z : R}
    (hz : ((q : R) ^ 2 + 1) * z = q ^ 3) :
    ((q : R) ^ 2 + 1) ^ 4 * (isoMuPlus q t z * isoMuMinus q t z) = q ^ 2 * (q ^ 4 + q ^ 2 + 1) := by
  linear_combination ((q : R) ^ 2 + 1) ^ 2 * isoMuMinus q t z * isoMuPlus_twoRow_closed_form ht hz +
    ((q : R) ^ 4 + q ^ 2 + 1) * isoMuMinus_twoRow_closed_form ht hz

/-- The product deficit at the two-row parameter: `(q² + 1)⁴ (1 - 4 μ₊(q) μ₋(q)) = (q⁴ + 1)²`. -/
theorem isoMu_twoRow_product_deficit (ht : ((q : R) + ↑q⁻¹) * t = 1) {z : R}
    (hz : ((q : R) ^ 2 + 1) * z = q ^ 3) :
    ((q : R) ^ 2 + 1) ^ 4 * (1 - 4 * (isoMuPlus q t z * isoMuMinus q t z)) = (q ^ 4 + 1) ^ 2 := by
  linear_combination (-4 : R) * pauliLockedProduct_twoRow_closed_form ht hz

/-- Over an ordered commutative ring, `4 μ₊(q) μ₋(q) < 1` at the two-row parameter: the balanced point is never
attained. -/
theorem isoMu_twoRow_prod_lt_quarter [LinearOrder R] [IsStrictOrderedRing R]
    (ht : ((q : R) + ↑q⁻¹) * t = 1) {z : R} (hz : ((q : R) ^ 2 + 1) * z = q ^ 3) :
    4 * (isoMuPlus q t z * isoMuMinus q t z) < 1 := by
  have hdef := isoMu_twoRow_product_deficit ht hz
  have h1 : (0 : R) < (q ^ 4 + 1) ^ 2 := by positivity
  rw [← hdef] at h1
  exact sub_pos.1 ((pos_iff_pos_of_mul_pos h1).1 (by positivity))

end IsospinProjectorScalars

section SpinFiberObstruction

/-- **Representation-dimension obstruction on `BringFiberAction`'s domain (`A5Irrep`)**:
none of the five irreducible representations of `A₅ ≅ I ⊂ SO(3)` (`dims = [1, 3, 3, 4, 5]`) is
2-dimensional, so `A5Irrep` hosts no fundamental spin-`1/2` doublet without passing to the binary
icosahedral double cover `2I ⊂ SU(2)`. -/
theorem a5Irrep_no_two_dim_spinor :
    (∀ r : A5Irrep, r.dim ≠ 2) ∧ IcosahedralIrrepDims.count 2 = 0 := by
  refine ⟨?_, by decide⟩
  intro r
  cases r <;> decide

/-- **Spinor irreps live in the binary icosahedral cover `2I ⊂ SU(2)`**:
`binaryIcosahedralIrrepDims` contains exactly two 2-dimensional spinor irreps, and the spinorial
complement of `IcosahedralIrrepDims` inside `2I` accounts for `120 - 60 = 60` of Burnside `Σ dim²`. -/
theorem binaryIcosahedral_two_dim_spinors :
    binaryIcosahedralIrrepDims.count 2 = 2 ∧
    (binaryIcosahedralIrrepDims.map (· ^ 2)).sum - (IcosahedralIrrepDims.map (· ^ 2)).sum = 60 := by
  decide

/-- The tensor square of a 2-dimensional `2I` spinor decomposes dimensionally into the trivial
singlet `A` (`dim = 1`, `S = 0`) plus the vector triplet `T₁` (`dim = 3`, `S = 1`): `1 + 3 = 2²`. -/
theorem spinor_square_dim_decomp :
    A5Irrep.A.dim + A5Irrep.T₁.dim = 2 ^ 2 ∧
    A5Irrep.A.dim = 1 ∧ A5Irrep.T₁.dim = 3 := by
  decide

section ClassicalSpin

variable {R : Type*} [CommRing R] {q : Rˣ} {t : R}

/-- The discrepancy between `isoMuPlus` at the two-row parameter and the undeformed spin-triplet trace share `3 / 4`
on `1 ⊕ 3`: `(q² + 1)² (4 μ₊ - 3) = (q² - 1)²`. -/
theorem classicalSpin_vs_twoRowIso_plus_diff (ht : ((q : R) + ↑q⁻¹) * t = 1) {z : R}
    (hz : ((q : R) ^ 2 + 1) * z = q ^ 3) :
    ((q : R) ^ 2 + 1) ^ 2 * (4 * isoMuPlus q t z - 3) = (q ^ 2 - 1) ^ 2 := by
  linear_combination (4 : R) * isoMuPlus_twoRow_closed_form ht hz

/-- The discrepancy between the undeformed spin-singlet trace share `1 / 4` on `1 ⊕ 3` and `isoMuMinus` at the two-row
parameter: `(q² + 1)² (1 - 4 μ₋) = (q² - 1)²`. -/
theorem classicalSpin_vs_twoRowIso_minus_diff (ht : ((q : R) + ↑q⁻¹) * t = 1) {z : R}
    (hz : ((q : R) ^ 2 + 1) * z = q ^ 3) :
    ((q : R) ^ 2 + 1) ^ 2 * (1 - 4 * isoMuMinus q t z) = (q ^ 2 - 1) ^ 2 := by
  linear_combination (-4 : R) * isoMuMinus_twoRow_closed_form ht hz

/-- The undeformed spin weights `(3/4, 1/4)` equal the two-row isospin weights `(μ₊(q), μ₋(q))` if and only if
`(q² - 1)² = 0`, over every commutative ring. -/
theorem classicalSpin_eq_twoRowIso_iff_sq_eq_zero (ht : ((q : R) + ↑q⁻¹) * t = 1) {z : R}
    (hz : ((q : R) ^ 2 + 1) * z = q ^ 3) :
    (4 * isoMuPlus q t z = 3 ∧ 4 * isoMuMinus q t z = 1) ↔ ((q : R) ^ 2 - 1) ^ 2 = 0 := by
  have hu := (isUnit_sq_add_one ht).pow 2
  rw [← sub_eq_zero (a := 4 * isoMuPlus q t z), eq_comm (a := 4 * isoMuMinus q t z),
    ← sub_eq_zero (a := (1 : R)), ← hu.mul_right_eq_zero, ← hu.mul_right_eq_zero (b := 1 - _),
    classicalSpin_vs_twoRowIso_plus_diff ht hz, classicalSpin_vs_twoRowIso_minus_diff ht hz, and_self]

/-- **Undeformed spin `(3/4, 1/4)` equals `q`-deformed two-row isospin `(μ₊(q), μ₋(q))` iff `q² = 1`**, over every
reduced commutative ring. Away from the classical limit `q² = 1`, an undeformed `SO(3)` / `2I` spin projector pair
cannot satisfy the Pauli-lock equal-scalars hypothesis against `isoMuPlus` / `isoMuMinus`: by
`unit_sum_channel_degenerate_iff_equal_scalars`, matching them at `q² ≠ 1` requires a genuinely
`q`-deformed spin projector construction not present in `BringFiberAction` or `SpinFromSo3Fiber`. -/
theorem classicalSpin_eq_twoRowIso_iff_q_sq_eq_one [IsReduced R] (ht : ((q : R) + ↑q⁻¹) * t = 1) {z : R}
    (hz : ((q : R) ^ 2 + 1) * z = q ^ 3) :
    (4 * isoMuPlus q t z = 3 ∧ 4 * isoMuMinus q t z = 1) ↔ (q : R) ^ 2 = 1 := by
  rw [classicalSpin_eq_twoRowIso_iff_sq_eq_zero ht hz, pow_eq_zero_iff two_ne_zero, sub_eq_zero]

end ClassicalSpin

end SpinFiberObstruction

end QOU.Nuclear.PauliLockSpinIsospinDiagnostic
