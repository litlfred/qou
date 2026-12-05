import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.Tactic

/-!
# A braid test that separates a Hopf counit from a Frobenius trace

Lebed's *braided systems* (J. Algebra 391 (2013), arXiv:1204.3312) turn each structure law of an
algebra or coalgebra into a braid relation.  On an algebra `A` put

* `σ_A(x ⊗ y) = 1 ⊗ x y`  (the multiplication braiding), and
* `σ_C(x ⊗ y) = ε(x) Δ(y)`  (the comultiplication braiding),

for a linear map `Δ : A → A ⊗ A` and a linear form `ε : A → R`.

**Theorem** (`mixedBraid_iff_mul`).  Assume only that `ε` is a left counit for `Δ`
(`(ε ⊗ id) Δ = id`), that `Δ 1 = 1 ⊗ 1` and that `ε 1 = 1`.  Then the mixed braid relation

  `σ_A,₁ σ_C,₂ σ_A,₁ = σ_C,₂ σ_A,₁ σ_C,₂`   on `A ⊗ A ⊗ A`

holds **iff `ε` is multiplicative**, `ε(x y) = ε(x) ε(y)`.

Reading.  A Hopf (bi)algebra counit passes the test.  A Frobenius trace that is not
multiplicative fails it, and in a weak Hopf algebra (Böhm–Nill–Szlachányi 1999) the two
bialgebra axioms that fail are exactly the two hypotheses here (`ε` multiplicative, `Δ 1 = 1 ⊗ 1`).
So "the trace on `H_n/rad` is not a bialgebra counit" is the statement that one specific mixed
braid relation fails; `not_mixedBraided_of_blocks` proves it fails whenever the trace gives
nonzero weight to two orthogonal idempotents.

Companion (`sigmaMu_braid_iff_assoc`): for a unital bilinear product `μ` and a form `φ` with
`φ e = 1`, the braiding `σ(x ⊗ y) = e ⊗ μ x y` satisfies the braid relation iff `μ` is
associative.  So associativity, the Leibniz rule (`QOU.Core.BraidLeibniz`) and multiplicativity
of the counit are three braid relations of one shape.

Over any commutative ring; no `sorry`; no empirical input.
-/

namespace QOU.Core.BraidCounit

open TensorProduct

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- `σ_A(x ⊗ y) = 1 ⊗ x y`. -/
def sigmaA : A ⊗[R] A →ₗ[R] A ⊗[R] A := (TensorProduct.mk R A A 1) ∘ₗ LinearMap.mul' R A

/-- `σ_C(x ⊗ y) = ε(x) Δ(y)`. -/
def sigmaC (Δ : A →ₗ[R] A ⊗[R] A) (ε : A →ₗ[R] R) : A ⊗[R] A →ₗ[R] A ⊗[R] A :=
  Δ ∘ₗ (TensorProduct.lid R A).toLinearMap ∘ₗ TensorProduct.map ε LinearMap.id

@[simp] lemma sigmaA_tmul (x y : A) : sigmaA (R := R) (x ⊗ₜ y) = 1 ⊗ₜ (x * y) := by
  simp [sigmaA]

@[simp] lemma sigmaC_tmul (Δ : A →ₗ[R] A ⊗[R] A) (ε : A →ₗ[R] R) (x y : A) :
    sigmaC Δ ε (x ⊗ₜ y) = ε x • Δ y := by
  simp [sigmaC]

/-- `σ_A ⊗ id` on `A ⊗ (A ⊗ A)`. -/
def sA1 : A ⊗[R] (A ⊗[R] A) →ₗ[R] A ⊗[R] (A ⊗[R] A) :=
  (TensorProduct.assoc R A A A).toLinearMap ∘ₗ (sigmaA (R := R) (A := A)).rTensor A ∘ₗ
    (TensorProduct.assoc R A A A).symm.toLinearMap

/-- `id ⊗ σ_C`. -/
def sC2 (Δ : A →ₗ[R] A ⊗[R] A) (ε : A →ₗ[R] R) : A ⊗[R] (A ⊗[R] A) →ₗ[R] A ⊗[R] (A ⊗[R] A) :=
  (sigmaC Δ ε).lTensor A

/-- The mixed braid relation `σ_A,₁ σ_C,₂ σ_A,₁ = σ_C,₂ σ_A,₁ σ_C,₂`. -/
def MixedBraided (Δ : A →ₗ[R] A ⊗[R] A) (ε : A →ₗ[R] R) : Prop :=
  sA1 (R := R) (A := A) ∘ₗ sC2 Δ ε ∘ₗ sA1 = sC2 Δ ε ∘ₗ sA1 ∘ₗ sC2 Δ ε

/-- `σ_A ⊗ id` sends `x ⊗ w` to `1 ⊗ (x · ⊗ id) w`. -/
lemma sA1_tmul (x : A) (w : A ⊗[R] A) :
    sA1 (R := R) (x ⊗ₜ w) = 1 ⊗ₜ ((LinearMap.mulLeft R x).rTensor A w) := by
  induction w using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp [sA1]
  | add a b ha hb => simp only [tmul_add, map_add, ha, hb]

/-- `ε` is a left counit for `Δ`. -/
def IsLeftCounit (Δ : A →ₗ[R] A ⊗[R] A) (ε : A →ₗ[R] R) : Prop :=
  ∀ z, TensorProduct.lid R A (TensorProduct.map ε LinearMap.id (Δ z)) = z

/-- Reading off `ε ⊗ ε ⊗ ε`. -/
def eps3 (ε : A →ₗ[R] R) : A ⊗[R] (A ⊗[R] A) →ₗ[R] R :=
  (TensorProduct.lid R R).toLinearMap ∘ₗ
    TensorProduct.map ε ((TensorProduct.lid R R).toLinearMap ∘ₗ TensorProduct.map ε ε)

@[simp] lemma eps3_tmul (ε : A →ₗ[R] R) (u v w : A) :
    eps3 ε (u ⊗ₜ (v ⊗ₜ w)) = ε u * (ε v * ε w) := by
  simp [eps3]

/-- **Mixed braid relation ⟺ multiplicative counit.** -/
theorem mixedBraid_iff_mul (Δ : A →ₗ[R] A ⊗[R] A) (ε : A →ₗ[R] R)
    (hcounit : IsLeftCounit Δ ε) (hΔ1 : Δ 1 = 1 ⊗ₜ 1) (hε1 : ε 1 = 1) :
    MixedBraided Δ ε ↔ ∀ x y : A, ε (x * y) = ε x * ε y := by
  constructor
  · intro h x y
    have := congrArg (fun f => eps3 ε (f (x ⊗ₜ[R] (y ⊗ₜ[R] (1 : A))))) h
    simp only [LinearMap.comp_apply] at this
    rw [show sA1 (R := R) (x ⊗ₜ[R] (y ⊗ₜ[R] (1 : A))) = 1 ⊗ₜ ((x * y) ⊗ₜ 1) by
      simp [sA1]] at this
    simp [sC2, hΔ1, sA1_tmul, hε1, smul_tmul', mul_comm] at this
    linear_combination this
  · intro hmul
    unfold MixedBraided
    apply TensorProduct.ext'
    intro x t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add a b ha hb => simp only [tmul_add, map_add, LinearMap.comp_apply] at *; rw [ha, hb]
    | tmul y z =>
      have key : sigmaC Δ ε ∘ₗ (LinearMap.mulLeft R x).rTensor A = ε x • sigmaC Δ ε := by
        apply TensorProduct.ext'
        intro a b
        simp [hmul, mul_smul]
      have hC : ∀ w, sigmaC Δ ε (Δ w) = Δ w := fun w => by
        simp only [sigmaC, LinearMap.comp_apply, LinearEquiv.coe_coe]
        rw [hcounit w]
      have h1 : ∀ w : A ⊗[R] A, sA1 (R := R) ((1 : A) ⊗ₜ w) = 1 ⊗ₜ w := fun w => by
        rw [sA1_tmul, LinearMap.mulLeft_one, LinearMap.rTensor_id, LinearMap.id_apply]
      have hk := LinearMap.congr_fun key (Δ z)
      simp only [LinearMap.comp_apply, LinearMap.smul_apply] at hk
      simp only [LinearMap.comp_apply, sC2, LinearMap.lTensor_tmul, sA1_tmul, map_smul,
        sigmaC_tmul, LinearMap.mulLeft_one, LinearMap.rTensor_id, LinearMap.id_apply, hk, hC,
        tmul_smul, smul_smul]
      rw [LinearMap.rTensor_tmul, LinearMap.mulLeft_apply, sigmaC_tmul, hmul, tmul_smul, mul_comm]

/-- **The braid defect is the connected correlator.**  With the counit hypotheses, the two sides
of the mixed braid relation differ on `x ⊗ y ⊗ 1` by exactly
`κ₂(x, y) = ε(x y) − ε(x) ε(y)` times `1 ⊗ 1 ⊗ 1`: the failure of local discard is the connected
two-point function of `ε`. -/
theorem mixedBraid_defect (Δ : A →ₗ[R] A ⊗[R] A) (ε : A →ₗ[R] R) (hΔ1 : Δ 1 = 1 ⊗ₜ 1)
    (x y : A) :
    (sA1 (R := R) ∘ₗ sC2 Δ ε ∘ₗ sA1) (x ⊗ₜ[R] (y ⊗ₜ[R] (1 : A))) -
      (sC2 Δ ε ∘ₗ sA1 ∘ₗ sC2 Δ ε) (x ⊗ₜ[R] (y ⊗ₜ[R] (1 : A))) =
      (ε (x * y) - ε x * ε y) • ((1 : A) ⊗ₜ[R] ((1 : A) ⊗ₜ[R] (1 : A))) := by
  have h1 : ∀ w : A ⊗[R] A, sA1 (R := R) ((1 : A) ⊗ₜ w) = 1 ⊗ₜ w := fun w => by
    rw [sA1_tmul, LinearMap.mulLeft_one, LinearMap.rTensor_id, LinearMap.id_apply]
  simp only [LinearMap.comp_apply, sC2, LinearMap.lTensor_tmul, sA1_tmul, sigmaC_tmul, hΔ1,
    map_smul, LinearMap.rTensor_tmul, LinearMap.mulLeft_apply, mul_one, tmul_smul, h1]
  rw [smul_smul, mul_comm (ε y) (ε x)]
  module

/-- **A trace that weights two orthogonal blocks fails the mixed braid test.**  If `e f = 0`
and `ε e · ε f ≠ 0` (e.g. two central block idempotents of a semisimple quotient such as
`H_n/rad`, both with nonzero trace weight), then no `Δ` with the hypotheses above makes
`(σ_A, σ_C)` braided: the trace is not a bialgebra counit. -/
theorem not_mixedBraided_of_blocks (Δ : A →ₗ[R] A ⊗[R] A) (ε : A →ₗ[R] R)
    (hcounit : IsLeftCounit Δ ε) (hΔ1 : Δ 1 = 1 ⊗ₜ 1) (hε1 : ε 1 = 1)
    {e f : A} (hef : e * f = 0) (hw : ε e * ε f ≠ 0) : ¬ MixedBraided Δ ε := by
  intro h
  have := (mixedBraid_iff_mul Δ ε hcounit hΔ1 hε1).1 h e f
  rw [hef, map_zero] at this
  exact hw this.symm

/-! ### Associativity is a braid relation -/

section Assoc

variable {M : Type*} [AddCommGroup M] [Module R M]

/-- `σ_μ(x ⊗ y) = e ⊗ μ x y` for a bilinear product `μ` with a chosen element `e`. -/
def sigmaMu (μ : M →ₗ[R] M →ₗ[R] M) (e : M) : M ⊗[R] M →ₗ[R] M ⊗[R] M :=
  (TensorProduct.mk R M M e) ∘ₗ TensorProduct.lift μ

@[simp] lemma sigmaMu_tmul (μ : M →ₗ[R] M →ₗ[R] M) (e x y : M) :
    sigmaMu μ e (x ⊗ₜ y) = e ⊗ₜ μ x y := by simp [sigmaMu]

/-- `σ_μ ⊗ id` and `id ⊗ σ_μ` on `M ⊗ (M ⊗ M)`. -/
def muFirst (μ : M →ₗ[R] M →ₗ[R] M) (e : M) : M ⊗[R] (M ⊗[R] M) →ₗ[R] M ⊗[R] (M ⊗[R] M) :=
  (TensorProduct.assoc R M M M).toLinearMap ∘ₗ (sigmaMu μ e).rTensor M ∘ₗ
    (TensorProduct.assoc R M M M).symm.toLinearMap

def muLast (μ : M →ₗ[R] M →ₗ[R] M) (e : M) : M ⊗[R] (M ⊗[R] M) →ₗ[R] M ⊗[R] (M ⊗[R] M) :=
  (sigmaMu μ e).lTensor M

/-- **Associativity ⟺ braid relation** (Lebed 2013): if `e` is a two-sided unit for `μ` and
some linear form `φ` has `φ e = 1`, then `σ_μ` is braided iff `μ` is associative. -/
theorem sigmaMu_braid_iff_assoc (μ : M →ₗ[R] M →ₗ[R] M) (e : M) (φ : M →ₗ[R] R)
    (hl : ∀ x, μ e x = x) (hr : ∀ x, μ x e = x) (hφ : φ e = 1) :
    muFirst μ e ∘ₗ muLast μ e ∘ₗ muFirst μ e = muLast μ e ∘ₗ muFirst μ e ∘ₗ muLast μ e ↔
      ∀ x y z, μ (μ x y) z = μ x (μ y z) := by
  have L : ∀ x y z, (muFirst μ e ∘ₗ muLast μ e ∘ₗ muFirst μ e) (x ⊗ₜ[R] (y ⊗ₜ[R] z)) =
      e ⊗ₜ (e ⊗ₜ μ (μ x y) z) := by
    intro x y z; simp [muFirst, muLast, hl]
  have Rr : ∀ x y z, (muLast μ e ∘ₗ muFirst μ e ∘ₗ muLast μ e) (x ⊗ₜ[R] (y ⊗ₜ[R] z)) =
      e ⊗ₜ (e ⊗ₜ μ x (μ y z)) := by
    intro x y z; simp [muFirst, muLast, hr]
  constructor
  · intro h x y z
    have := congrArg (fun f => (TensorProduct.lid R M) (TensorProduct.map φ
      ((TensorProduct.lid R M).toLinearMap ∘ₗ TensorProduct.map φ LinearMap.id)
        (f (x ⊗ₜ[R] (y ⊗ₜ[R] z))))) h
    simpa [L, Rr, hφ] using this
  · intro h
    apply TensorProduct.ext'
    intro x t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add a b ha hb => simp only [tmul_add, map_add] at *; rw [ha, hb]
    | tmul y z => rw [L, Rr, h]

end Assoc

end QOU.Core.BraidCounit
