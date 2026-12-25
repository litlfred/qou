import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Int.Basic
import Mathlib.Algebra.Order.Field.Basic
import QOU.Core.BraidingQuadraticOfFinrankTwo
import Mathlib.Algebra.Algebra.Spectrum.Basic


/-!
# QOU.braiding_eigenvalue_extraction — Extracting q from the braiding

The deformation parameter q is not an external input: it is the
eigenvalue of the braiding c_{V,V} on the symmetric summand of V ⊗ V.
The Hecke relation (T - q)(T + q⁻¹) = 0 is an intrinsic polynomial
identity on the braiding morphism.

## What Mathlib provides (used here)
- `BraidedCategory C` — the braiding `β_ V V : V ⊗ V ≅ V ⊗ V`
- `RigidCategory C` — duals, evaluation, coevaluation
- Algebraic infrastructure: `field_simp`, `ring`, `linarith`

## Where we hit the wall
The **spectral decomposition** of `(β_ V V).hom : V ⊗ V ⟶ V ⊗ V`
into eigenspaces requires:
1. A notion of "eigenvalue of an endomorphism in a monoidal category"
   — not in Mathlib (eigenvalues exist for linear maps, not
   categorical morphisms).
2. Semisimplicity of the category — needed to guarantee the
   decomposition V ⊗ V = S²V ⊕ Λ²V.
3. The identification Λ²V ≅ 𝟙 (from the volume constraint) to
   get a scalar eigenvalue in End(𝟙) ≅ k.

Once the eigenvalues lamSym, lamAnti are extracted (wall), the rest
is pure algebra over the ground ring `R_q` (proved here without sorry).
Note `R_q` is a **ring, not a field**: it has no `Inv` instance, so the
narrative's `q⁻¹` spellings are carried multiplicatively below.

LaTeX label: `prop:braiding-eigenvalue-extraction`

## References
- [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2
- [woronowicz1988] https://doi.org/10.1007/BF01219077

**Ground ring**: `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
Part of the formal proof chain. The parameter `q` is the canonical
indeterminate of `R_q`. Specialise via `ι : R_q → ℝ, q ↦ q₀` for
numerical evaluation.
-/

open CategoryTheory MonoidalCategory

namespace QOU

noncomputable section

/-- Ground ring `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
    See `QOU.Archimedean.GroundRing` for the compiled definition. -/
abbrev R_q := LaurentPolynomial ℤ
def q_param : R_q := LaurentPolynomial.T 1
def q_inv_param : R_q := LaurentPolynomial.T (-1)

/-! ## Part 1: Categorical setup (Mathlib infrastructure)

In a braided rigid monoidal category, the braiding on V ⊗ V is
an automorphism.  We can state this using Mathlib's API. -/

/-- In a braided monoidal category, the braiding on V ⊗ V is an
    automorphism (isomorphism from V ⊗ V to itself). This is
    immediate from `BraidedCategory`: `β_ V V` is an `Iso`. -/
theorem braiding_is_automorphism
    (C : Type*) [Category C] [MonoidalCategory C] [BraidedCategory C]
    (V : C) : IsIso (β_ V V).hom :=
  (β_ V V).isIso_hom

/-- The braiding squared: (β_ V V).hom ≫ (β_ V V).hom.
    When this equals 𝟙, the braiding is symmetric (classical case).
    When it doesn't, we're in the quantum regime. -/
noncomputable def braiding_squared
    (C : Type*) [Category C] [MonoidalCategory C] [BraidedCategory C]
    (V : C) : V ⊗ V ⟶ V ⊗ V :=
  (β_ V V).hom ≫ (β_ V V).hom

/-- The braiding is symmetric iff c² = id. -/
def is_symmetric_braiding
    (C : Type*) [Category C] [MonoidalCategory C] [BraidedCategory C]
    (V : C) : Prop :=
  braiding_squared C V = 𝟙 (V ⊗ V)

/-! ## Part 2: The wall — spectral decomposition

The step from the categorical braiding `(β_ V V).hom` to numerical
eigenvalues requires:
  (a) V ⊗ V decomposes as S²V ⊕ Λ²V  (semisimplicity)
  (b) Λ²V ≅ 𝟙                          (volume constraint)
  (c) The braiding acts by scalars on each summand

This is the spectral decomposition axiom — the single point where
we cross from Mathlib infrastructure to the deep result.

Kassel (1995) §VIII.3 proves this for Rep(U_q(sl_2)):
the braiding on V_1 ⊗ V_1 has eigenvalues q (on V_2 ≅ S²V_1)
and -q⁻¹ (on V_0 ≅ Λ²V_1 ≅ 𝟙). -/

/-- **The spectral step, with the braiding in it.** Let `A = End(V ⊗ V)` be
    free of rank 2 over a commutative ring `R` (as when `V ⊗ V = S²V ⊕ Λ²V` with non-zero summands,
    scalar endomorphisms and no morphisms between them; Kassel 1995 Ch. VIII), and let the
    braiding be `β = c_{V,V} ∈ A`.  Then `β` satisfies (by Cayley–Hamilton for multiplication by `β`)
    a monic quadratic `β² = a·β + b`, so it acts on each summand by a root of
    `X² − aX − b`; two distinct eigenvalues have product `−b`
    (`QOU.Core.BraidingQuadratic.prod_eigen_eq_neg_one_iff`), and the Hecke value
    `λ₊·λ₋ = −1` used below is the normalisation `b = 1`.

    Until 2026-12-07 this was an `axiom` with three unused `Prop` hypotheses, whose
    conclusion `∃ λ₊ λ₋ : R_q, λ₊ ≠ 0 ∧ λ₋ ≠ 0 ∧ λ₊·λ₋ = −1` never mentioned the
    braiding (owner card 2026-12-07, "Restate on real definitions"; bean qou-zfhp).
    Semisimplicity and `finrank = 2` are hypotheses here, not consequences. -/
-- Ref: [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2  §VIII.3
theorem spectral_decomposition_of_braiding
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A] [Module.Free R A] [Module.Finite R A]
    (h2 : Module.finrank R A = 2) (β : A) :
    ∃ a b : R, β ^ 2 = a • β + algebraMap R A b :=
  QOU.Core.BraidingQuadratic.exists_quadratic_of_finrank_eq_two h2 β

/-! ## Part 3: Pure algebra (no sorry, no axiom)

Given eigenvalues satisfying the determinant constraint, everything
below is proved by Lean's `field_simp`, `ring`, and `linarith`. -/

/-- The braiding eigenvalue data for a rank-2 fundamental object V.
    The braiding c_{V,V} : V ⊗ V → V ⊗ V has two eigenvalues:
    λ₊ = q on the symmetric summand S²V (dim 3),
    λ₋ = -q⁻¹ on the antisymmetric summand Λ²V ≅ 𝟙 (dim 1).

    This structure encodes the spectral data of the braiding as
    categorical invariants.  The fields are the *output* of the
    spectral decomposition axiom above. -/
-- Ref: [kassel1995] Ch. VIII (Quantum SL(2)) + Ch. XIII (Braided categories)
--      — Kassel, "Quantum Groups," Springer GTM 155, 1995.
--      DOI: 10.1007/978-1-4612-0783-2
structure BraidingEigenvalueData where
  /-- Eigenvalue on the symmetric summand S²V. -/
  lamSym : R_q
  /-- Eigenvalue on the antisymmetric summand Λ²V ≅ 𝟙. -/
  lamAnti : R_q
  /-- The braiding is non-degenerate: both eigenvalues are nonzero. -/
  lamSym_ne_zero : lamSym ≠ 0
  lamAnti_ne_zero : lamAnti ≠ 0
  /-- Hecke product condition: lamSym · lamAnti = -1.
      This is the product of roots of the Hecke polynomial
      (T - q)(T + q⁻¹) = T² - (q - q⁻¹)T - 1, whose constant
      term is -1.  Note: this is *not* the 4D determinant of
      c_{V,V} on V ⊗ V (which would be q³·(-q⁻¹) = -q²), but
      rather the product of the two *distinct* eigenvalues. -/
  det_constraint : lamSym * lamAnti = -1

/-- The deformation parameter q extracted from braiding eigenvalues.
    By convention, q := lamSym (the symmetric eigenvalue). -/
noncomputable def BraidingEigenvalueData.q (bed : BraidingEigenvalueData) : R_q :=
  bed.lamSym

/-- **The antisymmetric eigenvalue is the negated inverse of the symmetric
    one**, stated multiplicatively.

    The narrative form is `λ₋ = -q⁻¹`. That form is **not well-typed here**:
    the ground ring is `R_q = ℤ[q, q⁻¹]`, which has no `Inv` instance — the
    *indeterminate* `q` is invertible in `R_q`, but a general element is not,
    so there is no `⁻¹` operation to apply to `lamSym`. The equivalent
    product identity carries the same content and survives the ring:
    `-λ₋` is a two-sided inverse of `λ₊`.

    This is exactly `det_constraint` rearranged; the `⁻¹` spelling added no
    information over a field either. -/
-- Ref: [kassel1995] Ch. VIII (Quantum SL(2)) + Ch. XIII (Braided categories)
--      — Kassel, "Quantum Groups," Springer GTM 155, 1995.
--      DOI: 10.1007/978-1-4612-0783-2
theorem BraidingEigenvalueData.symm_mul_neg_anti
    (bed : BraidingEigenvalueData) :
    bed.lamSym * (-bed.lamAnti) = 1 := by
  have h := bed.det_constraint
  rw [mul_neg, h, neg_neg]

/-- Consequently `λ₊` is a **unit** of `R_q`, witnessed by `-λ₋`.

    Over a field this would be the content of `lamSym ≠ 0`; over a ring
    "invertible" is strictly stronger than "nonzero", and it is the stronger
    statement that the braiding actually supplies. -/
theorem BraidingEigenvalueData.isUnit_lamSym
    (bed : BraidingEigenvalueData) : IsUnit bed.lamSym :=
  IsUnit.of_mul_eq_one _ bed.symm_mul_neg_anti

/-- **Both eigenvalues of `c_{V,V}` are roots of the Hecke polynomial**, in
    its `q`-cleared form.

    The narrative polynomial is `(X - q)(X + q⁻¹)`. Multiplying the second
    factor by the unit `q` clears the inverse without changing the root set,
    giving `(X - q)(qX + 1)` — well-typed over `R_q`, where `⁻¹` is not
    available (see `symm_mul_neg_anti`).

    Root set is unchanged because `q` is a unit (`isUnit_lamSym`): `qX + 1`
    and `X + q⁻¹` differ by that unit factor, so they vanish together. -/
-- Ref: [kassel1995] Ch. VIII (Quantum SL(2)) + Ch. XIII (Braided categories)
--      — Kassel, "Quantum Groups," Springer GTM 155, 1995.
--      DOI: 10.1007/978-1-4612-0783-2
theorem hecke_polynomial_roots (bed : BraidingEigenvalueData) :
    (bed.lamSym - bed.q) * (bed.q * bed.lamSym + 1) = 0
    ∧ (bed.lamAnti - bed.q) * (bed.q * bed.lamAnti + 1) = 0 := by
  unfold BraidingEigenvalueData.q
  refine ⟨by ring, ?_⟩
  have hzero : bed.lamSym * bed.lamAnti + 1 = 0 := by
    rw [bed.det_constraint]; ring
  rw [hzero, mul_zero]

/-- If `λ₊ = 1` then `λ₋ = −1`. -/
theorem classical_limit (bed : BraidingEigenvalueData)
    (hsym : bed.lamSym = 1) : bed.lamAnti = -1 := by
  have h := bed.det_constraint
  rw [hsym, one_mul] at h
  exact h

/-- Quantum regime: non-symmetric braiding forces q ≠ 1. -/
theorem quantum_regime (bed : BraidingEigenvalueData)
    (hnsym : bed.lamSym ≠ 1) : bed.q ≠ 1 := by
  unfold BraidingEigenvalueData.q; exact hnsym

/-- The full extraction: from eigenvalues + det constraint, derive
    q, the forced antisymmetric eigenvalue, and the Hecke relation. -/
-- Ref: [kassel1995] Ch. VIII (Quantum SL(2)) + Ch. XIII (Braided categories)
--      — Kassel, "Quantum Groups," Springer GTM 155, 1995.
--      DOI: 10.1007/978-1-4612-0783-2
theorem braiding_eigenvalue_extraction
    (lamSym lamAnti : R_q)
    (hlamS : lamSym ≠ 0)
    (hlamA : lamAnti ≠ 0)
    (hdet : lamSym * lamAnti = -1)
    : ∃ (bed : BraidingEigenvalueData),
        bed.q = lamSym
        ∧ bed.lamSym * (-bed.lamAnti) = 1
        ∧ (bed.lamAnti - bed.lamSym) * (bed.lamSym * bed.lamAnti + 1) = 0 := by
  refine ⟨⟨lamSym, lamAnti, hlamS, hlamA, hdet⟩, rfl, ?_, ?_⟩
  · rw [mul_neg, hdet, neg_neg]
  · have hzero : lamSym * lamAnti + 1 = 0 := by rw [hdet]; ring
    rw [hzero, mul_zero]

/-! ## Part 4: The Hecke roots from the braiding's quadratic relation

Here the scalars are not inputs.  The braiding `β` satisfies a quadratic
relation `β² = a·β + b` (`spectral_decomposition_of_braiding`); the Hecke
normalisation is `b = 1`.  Its eigenvalues are then *read off* the braiding
as the points of its spectrum, and they are the roots of `X² − aX − 1`.

The ring layer works over any commutative ring `R` and any `R`-algebra `A`:
a root `q` of `X² − aX − 1` is automatically a unit, with inverse `q − a`
(no inverse is assumed), the other root is `a − q = −q⁻¹`, and `β` satisfies
the operator Hecke relation.  The field layer adds only what a ring lacks:
that a nonzero scalar is invertible, which turns "not a unit" into "zero". -/

namespace BraidingHecke

section RingLayer

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- A root of `X² − aX − 1` is a unit with inverse `q − a`. -/
theorem root_mul_sub (a q : R) (hq : q ^ 2 = a * q + 1) : q * (q - a) = 1 := by
  linear_combination hq

/-- **Operator Hecke relation.** If `β² = a·β + 1` and `q² = a·q + 1`, then
    `(β − q)(β + (q − a)) = 0`, i.e. `(β − q)(β + q⁻¹) = 0` with `q⁻¹ = q − a`. -/
theorem hecke_of_quadratic (β : A) (a q : R) (hβ : β ^ 2 = a • β + 1)
    (hq : q ^ 2 = a * q + 1) :
    (β - algebraMap R A q) * (β + algebraMap R A (q - a)) = 0 := by
  have hc : β * algebraMap R A (q - a) = algebraMap R A (q - a) * β :=
    (Algebra.commutes _ _).symm
  have hs : algebraMap R A q * algebraMap R A (q - a) = 1 := by
    rw [← map_mul, root_mul_sub a q hq, map_one]
  calc (β - algebraMap R A q) * (β + algebraMap R A (q - a))
      = β ^ 2 + (algebraMap R A (q - a) - algebraMap R A q) * β
          - algebraMap R A q * algebraMap R A (q - a) := by
        rw [sq, sub_mul, mul_add, mul_add, hc]; noncomm_ring
    _ = 0 := by
        rw [hβ, hs, ← map_sub, Algebra.smul_def]
        have : q - a - q = -a := by ring
        rw [this, map_neg]; noncomm_ring

/-- **Every root of `X² − aX − 1` is an eigenvalue of a non-scalar `β`**
    satisfying `β² = a·β + 1`: `β − q` is not invertible. -/
theorem root_mem_spectrum (β : A) (hns : β ∉ Set.range (algebraMap R A)) (a q : R)
    (hβ : β ^ 2 = a • β + 1) (hq : q ^ 2 = a * q + 1) : q ∈ spectrum R β := by
  rw [spectrum.mem_iff]
  intro hu
  have h0 := hecke_of_quadratic β a q hβ hq
  have h1 : (algebraMap R A q - β) * (β + algebraMap R A (q - a)) = 0 := by
    rw [← neg_sub, neg_mul, h0, neg_zero]
  have h2 : β + algebraMap R A (q - a) = 0 := (hu.mul_right_eq_zero).mp h1
  exact hns ⟨a - q, by rw [eq_neg_of_add_eq_zero_left h2, ← map_neg, neg_sub]⟩

/-- **Every eigenvalue is a root, up to a unit.** If `λ` is in the spectrum
    of `β`, with `β² = a·β + 1`, then `λ² − aλ − 1` is not a unit of `R`:
    otherwise `β + (λ − a)` would invert `λ − β`. -/
theorem spectrum_not_isUnit (β : A) (a l : R) (hβ : β ^ 2 = a • β + 1)
    (hl : l ∈ spectrum R β) : ¬ IsUnit (l ^ 2 - a * l - 1) := by
  rw [spectrum.mem_iff] at hl
  intro hu
  apply hl
  have hc : Commute (algebraMap R A l - β) (β + algebraMap R A (l - a)) :=
    ((Algebra.commute_algebraMap_left l β).sub_left (Commute.refl β)).add_right
      ((Algebra.commute_algebraMap_left l _).sub_left (Algebra.commute_algebraMap_right _ β))
  have hprod : (algebraMap R A l - β) * (β + algebraMap R A (l - a))
      = algebraMap R A (l ^ 2 - a * l - 1) := by
    have hcb : β * algebraMap R A (l - a) = algebraMap R A (l - a) * β :=
      (Algebra.commutes _ _).symm
    calc (algebraMap R A l - β) * (β + algebraMap R A (l - a))
        = (algebraMap R A l - algebraMap R A (l - a)) * β - β ^ 2
            + algebraMap R A l * algebraMap R A (l - a) := by
          rw [sq, sub_mul, mul_add, mul_add, hcb]; noncomm_ring
      _ = algebraMap R A (l ^ 2 - a * l - 1) := by
          rw [hβ, ← map_sub, ← map_mul, Algebra.smul_def]
          have : l - (l - a) = a := by ring
          rw [this]
          have : l ^ 2 - a * l - 1 = l * (l - a) - 1 := by ring
          rw [this, map_sub, map_one]; noncomm_ring
  exact ((hc.isUnit_mul_iff).mp (hprod ▸ hu.map (algebraMap R A))).1

/-- **The spectrum over a commutative ring.** If `1, β` is a basis of `A` and `β² = a·β + 1`, then
    `λ − β` is invertible exactly when `λ² − aλ − 1` is a unit of `R`. -/
theorem mem_spectrum_iff (B : Module.Basis (Fin 2) R A) (h0 : B 0 = 1) (a l : R)
    (hβ : B 1 ^ 2 = a • B 1 + 1) :
    l ∈ spectrum R (B 1) ↔ ¬ IsUnit (l ^ 2 - a * l - 1) := by
  refine ⟨spectrum_not_isUnit (B 1) a l hβ, fun hn => ?_⟩
  rw [spectrum.mem_iff]
  rintro ⟨w, hw⟩
  apply hn
  obtain ⟨u, v, hx⟩ : ∃ u v : R, ((w⁻¹ : Aˣ) : A) = u • 1 + v • B 1 :=
    ⟨B.repr _ 0, B.repr _ 1, by
      conv_lhs => rw [← B.sum_repr ((w⁻¹ : Aˣ) : A), Fin.sum_univ_two, h0]⟩
  have h1 : (l • (1 : A) - B 1) * (u • 1 + v • B 1) = 1 := by
    rw [← hx, ← Algebra.algebraMap_eq_smul_one, ← hw, Units.mul_inv]
  have h2 : (l * u - v - 1) • B 0 + (l * v - u - v * a) • B 1 = 0 := by
    have e : (l • (1 : A) - B 1) * (u • 1 + v • B 1) =
        (l * u) • 1 + (l * v - u) • B 1 - v • B 1 ^ 2 := by
      rw [sub_mul, mul_add, mul_add, smul_mul_smul_comm, smul_mul_smul_comm, one_mul, one_mul,
        mul_smul_comm, mul_smul_comm, mul_one, ← sq, sub_smul]
      abel
    rw [e, hβ, ← sub_eq_zero] at h1
    rw [h0, ← h1]
    simp only [sub_smul, smul_add, smul_smul, one_smul]
    abel
  have h3 : l * u - v - 1 = 0 := by simpa using congrArg (fun x => B.repr x 0) h2
  have h4 : l * v - u - v * a = 0 := by simpa using congrArg (fun x => B.repr x 1) h2
  refine IsUnit.of_mul_eq_one (a := _) v ?_
  linear_combination h3 + l * h4

end RingLayer

/-- **Extraction of `q` from the braiding.** Over any nonzero commutative ring `R`, let
    `A = End(V ⊗ V)` be free with basis `1, β`, where `β = c_{V,V}` is the braiding. Then
    `β² = a·β + b` for exactly one pair `(a, b)`. Assume the Hecke normalisation `b = 1` and let `q`
    be a root of `X² − aX − 1`. Then `q` is a unit, the relation reads `β² = (q − q⁻¹)·β + 1`,
    `λ − β` is invertible exactly when `(λ − q)(λ + q⁻¹)` is a unit, `q` and `−q⁻¹` are in the
    spectrum, and `β` satisfies the Hecke relation `(β − q)(β + q⁻¹) = 0`. -/
-- Ref: [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2  §VIII.3
theorem braiding_hecke_extraction {R A : Type*} [CommRing R] [Nontrivial R] [Ring A] [Algebra R A]
    (B : Module.Basis (Fin 2) R A) (h0 : B 0 = 1) (β : A) (h1 : B 1 = β) :
    (∃! p : R × R, β ^ 2 = p.1 • β + algebraMap R A p.2) ∧
    ∀ a q : R, β ^ 2 = a • β + 1 → q ^ 2 = a * q + 1 →
      ∃ qinv : R, q * qinv = 1 ∧ β ^ 2 = (q - qinv) • β + 1 ∧
        (∀ l, l ∈ spectrum R β ↔ ¬ IsUnit ((l - q) * (l + qinv))) ∧
        q ∈ spectrum R β ∧ -qinv ∈ spectrum R β ∧
        (β - algebraMap R A q) * (β + algebraMap R A qinv) = 0 := by
  subst h1
  refine ⟨⟨(B.repr (B 1 ^ 2) 1, B.repr (B 1 ^ 2) 0), ?_, ?_⟩, fun a q hβ hq => ?_⟩
  · show B 1 ^ 2 = B.repr (B 1 ^ 2) 1 • B 1 + algebraMap R A (B.repr (B 1 ^ 2) 0)
    conv_lhs => rw [← B.sum_repr (B 1 ^ 2), Fin.sum_univ_two, h0]
    rw [Algebra.algebraMap_eq_smul_one, add_comm]
  · rintro ⟨a, b⟩ hab
    have e : B 1 ^ 2 = b • B 0 + a • B 1 := by
      rw [h0, ← Algebra.algebraMap_eq_smul_one, add_comm]; exact hab
    have ha := congrArg (fun x => B.repr x 1) e
    have hb := congrArg (fun x => B.repr x 0) e
    simp at ha hb
    exact Prod.ext ha.symm hb.symm
  · have key : ∀ l, l ∈ spectrum R (B 1) ↔ ¬ IsUnit ((l - q) * (l + (q - a))) := fun l => by
      rw [mem_spectrum_iff B h0 a l hβ,
        show l ^ 2 - a * l - 1 = (l - q) * (l + (q - a)) by linear_combination hq]
    refine ⟨q - a, root_mul_sub a q hq, by rw [sub_sub_cancel]; exact hβ, key, ?_, ?_,
      hecke_of_quadratic _ a q hβ hq⟩
    · rw [key, sub_self, zero_mul]; exact not_isUnit_zero
    · rw [key, neg_add_cancel, mul_zero]; exact not_isUnit_zero

/-- **Over a field.** If `A` has dimension `2` and `β` is not a scalar, then `1, β` is a basis. -/
theorem exists_basis_of_finrank {R A : Type*} [Field R] [Ring A] [Algebra R A]
    [FiniteDimensional R A] (h2 : Module.finrank R A = 2) (β : A)
    (hns : β ∉ Set.range (algebraMap R A)) :
    ∃ B : Module.Basis (Fin 2) R A, B 0 = 1 ∧ B 1 = β := by
  haveI : Nontrivial A := Module.nontrivial_of_finrank_pos (R := R) (by omega)
  have hli : LinearIndependent R ![(1 : A), β] := by
    rw [LinearIndependent.pair_iff' one_ne_zero]
    exact fun a ha => hns ⟨a, by rw [Algebra.algebraMap_eq_smul_one, ha]⟩
  exact ⟨basisOfLinearIndependentOfCardEqFinrank hli (by simp [h2]), by simp, by simp⟩

/-- **Over a field the spectrum is `{q, −q⁻¹}`**, and `q` may be any eigenvalue of `β`: an eigenvalue
    is a root of `X² − aX − 1`. -/
theorem braiding_spectrum_field {R A : Type*} [Field R] [Ring A] [Algebra R A]
    [FiniteDimensional R A] (h2 : Module.finrank R A = 2) (β : A)
    (hns : β ∉ Set.range (algebraMap R A)) (a : R) (hβ : β ^ 2 = a • β + 1)
    (q : R) (hq : q ∈ spectrum R β) :
    q ^ 2 = a * q + 1 ∧ spectrum R β = {q, -q⁻¹} := by
  obtain ⟨B, h0, h1⟩ := exists_basis_of_finrank h2 β hns
  have hq2 : q ^ 2 = a * q + 1 := by
    have h := spectrum_not_isUnit β a q hβ hq
    rw [isUnit_iff_ne_zero, not_not] at h
    linear_combination h
  obtain ⟨qinv, hi, -, hs, -⟩ := (braiding_hecke_extraction B h0 β h1).2 a q hβ hq2
  refine ⟨hq2, Set.ext fun l => ?_⟩
  rw [hs l, isUnit_iff_ne_zero, not_not, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg,
    eq_inv_of_mul_eq_one_right hi]
  rfl

end BraidingHecke

end   -- noncomputable section

end QOU
