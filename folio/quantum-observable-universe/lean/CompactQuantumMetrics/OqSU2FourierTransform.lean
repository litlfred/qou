import CompactQuantumMetrics.OqSU2PeterWeyl
import CompactQuantumMetrics.OqSU2BudgetLittleQJacobi
import Mathlib.LinearAlgebra.Projection
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Polynomial.Laurent

/-!
# The Fourier transform of `O_q(SU(2))` on its Peter–Weyl pieces, and when the pieces exist

Bean `qou-1zh7`, on `conj:categorical-fourier-peter-weyl`.

* `fourierComp`: a functional `φ` on `A = O_q(SU(2))` has the component `(φ(D^n_ij))_ij` on the
  irreducible corepresentation `D^n`, a matrix of size `n + 1`.
* `fourier_peterWeyl`: when every `q^k − 1`, `k > 0`, is a unit, `φ ↦ (components)` is a bijection from
  the functionals on `A` onto all families of matrices, and it turns the convolution dual to the
  coproduct into the matrix product on each component.
* `qInt_mul_invariant`: over any commutative ring, a functional `h` with `h(1) = 1` that is invariant
  has `[k+1]_{q²} h((βγ)^k) = (−q)^k`. So every `[k+1]_{q²}` is a unit (`isUnit_of_invariant`).
* `isUnit_of_splitting`: the same conclusion if `A = R·1 ⊕ C` with `Δ(C) ⊆ C ⊗ A`. A decomposition of
  `A` into irreducible pieces, one of them `R·1`, has this form.
* `no_splitting_laurent`: over `ℤ[q, q⁻¹]` there is no such decomposition, since `1 + q²` is not a unit.

Ref: [leitner2026] docs/audits/2026-12-27-fourier-peter-weyl.md
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2.FourierTransform

open scoped TensorProduct
open Finset SpinCorep

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "A" => OqSU2 R q

/-! ## The transform on the irreducible pieces -/

/-- The convolution of functionals, dual to the coproduct: `(φ ⋆ ψ)(x) = (φ ⊗ ψ)(Δ x)`. -/
noncomputable def convFun (φ ψ : A →ₗ[R] R) : A →ₗ[R] R :=
  LinearMap.mul' R R ∘ₗ TensorProduct.map φ ψ ∘ₗ (coprod q).toLinearMap

/-- The component of `φ` on the irreducible corepresentation of dimension `n + 1`. -/
noncomputable def fourierComp (φ : A →ₗ[R] R) (n : ℕ) (i j : Fin (n + 1)) : R :=
  φ (spinCoeff q n i j)

/-- **The Fourier transform in Peter–Weyl components.** The second clause is the product of square
arrays, written out; the third says that the counit has the identity array on every component. -/
theorem fourier_peterWeyl (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : R) ^ n - 1)) :
    Function.Bijective (fourierComp q) ∧
      (∀ φ ψ n i j, fourierComp q (convFun q φ ψ) n i j
        = ∑ k, fourierComp q φ n i k * fourierComp q ψ n k j) ∧
      ∀ n i j, fourierComp q (counit q).toLinearMap n i j = if i = j then 1 else 0 := by
  refine ⟨⟨fun φ ψ h => ?_, fun M => ?_⟩, fun φ ψ n i j => ?_, fun n i j => ?_⟩
  · refine (spinBasis q hq).ext fun x => ?_
    rw [spinBasis_apply]
    exact congrFun (congrFun (congrFun h x.1) x.2.1) x.2.2
  · refine ⟨(spinBasis q hq).constr R fun x => M x.1 x.2.1 x.2.2, ?_⟩
    funext n i j
    have h := (spinBasis q hq).constr_basis R (fun x => M x.1 x.2.1 x.2.2) ⟨n, i, j⟩
    rw [spinBasis_apply] at h
    exact h
  · have h := (isCorep q hq n).coprod_eq i j
    simp only [fourierComp, convFun, LinearMap.comp_apply, AlgHom.toLinearMap_apply]
    rw [h]
    simp
  · simpa [fourierComp] using counit_spinCoeff q hq n i j

/-! ## The pieces exist only when the quantum integers are units -/

/-- An invariant functional kills the image of the raising field. -/
theorem invariant_fieldPlus {h : A →ₗ[R] R} (hinv : ∀ x, leftConv q h x = h x • 1) (x : A) :
    h (fieldPlus q x) = 0 := by
  have key : ∀ (φ : A →ₗ[R] R) (t : A ⊗[R] A), h (conv q φ t) = φ (convL q h t) := by
    intro φ t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add s t hs ht => simp only [map_add, hs, ht]
    | tmul a b => simp [mul_comm]
  have h1 : triFun (R := R) q 0 1 0 1 = 0 := by simp [triFun_apply]
  have h2 : fieldPlus q x = conv q (triFun q 0 1 0) (coprod q x) := rfl
  rw [h2, key, ← leftConv_apply, hinv, map_smul, h1, smul_zero]

/-- `X₊(ζ^k βδ) = q [k+1] ζ^k + [k+2] ζ^{k+1}`, with `ζ = βγ` and `[m] = 1 + q² + ⋯ + q^{2(m-1)}`. -/
theorem fieldPlus_zeta_pow_betaDelta (k : ℕ) :
    fieldPlus (R := R) q (zetaB q ^ k * (β q * δ q)) =
      ((q : R) * jk ((q : R) * q) (k + 1)) • zetaB q ^ k +
        jk ((q : R) * q) (k + 2) • zetaB q ^ (k + 1) := by
  rw [fieldPlus, field_leibniz, tw_betaDelta, ← fieldPlus, fieldPlus_betaDelta]
  rcases k with _ | m
  · rw [pow_zero, fieldPlus_one, zero_mul, zero_add, one_mul, pow_one,
      show (0 : ℕ) + 2 = 1 + 1 from rfl, jk_succ' ((q : R) * q) 1]
    simp only [Nat.zero_add, jk_one]
    module
  · rw [fieldPlus_zeta_pow, smul_mul_assoc, mul_smul_comm, smul_smul,
      mul_assoc (zetaB q ^ m), alphaGamma_betaDelta]
    simp only [mul_add, mul_smul_comm, mul_one, ← mul_assoc (zetaB q ^ m), ← pow_succ]
    rw [show m + 1 + 2 = m + 1 + 1 + 1 from rfl, jk_succ' ((q : R) * q) (m + 1 + 1),
      jk_succ' ((q : R) * q) (m + 1)]
    have hs : ((q⁻¹ : Rˣ) : R) * jk ((q : R) * q) (m + 1) * ((q : R) * q)
        = (q : R) * jk ((q : R) * q) (m + 1) := by
      linear_combination (jk ((q : R) * q) (m + 1) * (q : R)) * qi_mul_q q
    rw [hs]
    module

/-- **The moments of an invariant functional.** `[k+1]_{q²} h((βγ)^k) = (−q)^k`. -/
theorem qInt_mul_invariant {h : A →ₗ[R] R} (h1 : h 1 = 1)
    (hinv : ∀ x, leftConv q h x = h x • 1) (k : ℕ) :
    jk ((q : R) * q) (k + 1) * h (zetaB q ^ k) = (-(q : R)) ^ k := by
  induction k with
  | zero => simp [h1]
  | succ k ih =>
    have e := invariant_fieldPlus q hinv (zetaB q ^ k * (β q * δ q))
    rw [fieldPlus_zeta_pow_betaDelta, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul] at e
    rw [pow_succ (-(q : R))]
    linear_combination e - (q : R) * ih

theorem isUnit_of_invariant {h : A →ₗ[R] R} (h1 : h 1 = 1)
    (hinv : ∀ x, leftConv q h x = h x • 1) (k : ℕ) : IsUnit (jk ((q : R) * q) (k + 1)) := by
  have hu : IsUnit ((-(q : R)) ^ k) := (q.isUnit.neg).pow k
  rw [← qInt_mul_invariant q h1 hinv k] at hu
  exact isUnit_of_mul_isUnit_left hu

/-- **A splitting `A = R·1 ⊕ C` with `Δ(C) ⊆ C ⊗ A` makes every `[k+1]_{q²}` a unit.** -/
theorem isUnit_of_splitting (C : Submodule R A) (hC : IsCompl (Submodule.span R {(1 : A)}) C)
    (hΔ : ∀ x ∈ C, coprod q x ∈ Submodule.span R {t : A ⊗[R] A | ∃ y ∈ C, ∃ a, t = y ⊗ₜ a})
    (k : ℕ) : IsUnit (jk ((q : R) * q) (k + 1)) := by
  have he : counit (R := R) q 1 = 1 := map_one _
  let P := Submodule.linearProjOfIsCompl _ _ hC
  let h : A →ₗ[R] R := (counit q).toLinearMap ∘ₗ Submodule.subtype _ ∘ₗ P
  have hh1 : h 1 = 1 := by
    have : P 1 = ⟨1, Submodule.mem_span_singleton_self 1⟩ :=
      Submodule.linearProjOfIsCompl_apply_left hC ⟨1, Submodule.mem_span_singleton_self 1⟩
    simp [h, this]
  have hh0 : ∀ y ∈ C, h y = 0 := by
    intro y hy
    have : P y = 0 := (Submodule.linearProjOfIsCompl_apply_eq_zero_iff hC).2 hy
    simp [h, this]
  have hc : ∀ y ∈ C, leftConv q h y = 0 := by
    intro y hy
    rw [leftConv_apply]
    refine Submodule.span_induction (p := fun t _ => convL q h t = 0) ?_ (map_zero _)
      (fun s t _ _ hs ht => by simp only [map_add] at *; rw [hs, ht, add_zero])
      (fun r t _ ht => by simp only [map_smul] at *; rw [ht, smul_zero]) (hΔ y hy)
    rintro _ ⟨z, hz, a, rfl⟩
    simp [hh0 z hz]
  refine isUnit_of_invariant q hh1 (fun x => ?_) k
  obtain ⟨u, hu, y, hy, rfl⟩ := Submodule.mem_sup.1 (hC.sup_eq_top ▸ Submodule.mem_top : x ∈ _ ⊔ C)
  obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.1 hu
  have h3 : leftConv q h 1 = 1 := by
    rw [leftConv_apply, map_one, Algebra.TensorProduct.one_def]
    simp [hh1]
  rw [map_add, map_smul, h3, hc y hy, map_add, map_smul, hh1, hh0 y hy]
  simp

/-- Over `ℤ[q, q⁻¹]` the element `1 + q²` is not a unit: it is even at `q = 1`. -/
theorem no_splitting_laurent (q : (LaurentPolynomial ℤ)ˣ)
    (hq : (q : LaurentPolynomial ℤ) = LaurentPolynomial.T 1)
    (C : Submodule (LaurentPolynomial ℤ) (OqSU2 (LaurentPolynomial ℤ) q))
    (hC : IsCompl (Submodule.span (LaurentPolynomial ℤ) {(1 : OqSU2 (LaurentPolynomial ℤ) q)}) C) :
    ¬ ∀ x ∈ C, coprod q x ∈ Submodule.span (LaurentPolynomial ℤ)
      {t : OqSU2 (LaurentPolynomial ℤ) q ⊗[LaurentPolynomial ℤ] OqSU2 (LaurentPolynomial ℤ) q |
        ∃ y ∈ C, ∃ a, t = y ⊗ₜ a} := by
  intro hΔ
  have hu := isUnit_of_splitting q C hC hΔ 1
  let φ : LaurentPolynomial ℤ →+* ZMod 2 := LaurentPolynomial.eval₂ (Int.castRingHom (ZMod 2)) 1
  have hφ : φ (jk ((q : LaurentPolynomial ℤ) * q) (1 + 1)) = 0 := by
    have h1 : φ (q : LaurentPolynomial ℤ) = 1 := by
      rw [hq]
      simp [φ]
    simp only [jk, map_sum, map_pow, map_mul, h1]
    decide
  exact absurd (hφ ▸ hu.map φ) (by decide)

/-- **`prop:peter-weyl-splitting-units`.** A complement of `R·1` that is stable under the coproduct
exists only if every `[k+1]_{q²}` is a unit, and over `ℤ[q, q⁻¹]` there is none. -/
theorem splitting_statement :
    (∀ C : Submodule R A, IsCompl (Submodule.span R {(1 : A)}) C →
      (∀ x ∈ C, coprod q x ∈ Submodule.span R {t : A ⊗[R] A | ∃ y ∈ C, ∃ a, t = y ⊗ₜ a}) →
      ∀ k : ℕ, IsUnit (jk ((q : R) * q) (k + 1))) ∧
    ∀ t : (LaurentPolynomial ℤ)ˣ, (t : LaurentPolynomial ℤ) = LaurentPolynomial.T 1 →
      ∀ C : Submodule (LaurentPolynomial ℤ) (OqSU2 (LaurentPolynomial ℤ) t),
        IsCompl (Submodule.span (LaurentPolynomial ℤ) {(1 : OqSU2 (LaurentPolynomial ℤ) t)}) C →
        ¬ ∀ x ∈ C, coprod t x ∈ Submodule.span (LaurentPolynomial ℤ)
          {s : OqSU2 (LaurentPolynomial ℤ) t ⊗[LaurentPolynomial ℤ] OqSU2 (LaurentPolynomial ℤ) t |
            ∃ y ∈ C, ∃ a, s = y ⊗ₜ a} :=
  ⟨fun C hC hΔ => isUnit_of_splitting q C hC hΔ, no_splitting_laurent⟩

end QOU.AlgebraicSubstrate.OqSU2.FourierTransform
