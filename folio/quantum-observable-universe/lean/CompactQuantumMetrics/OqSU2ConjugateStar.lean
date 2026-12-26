import CompactQuantumMetrics.OqSU2PeterWeylUnitary
import CompactQuantumMetrics.OqSU2Star
import Mathlib.Algebra.Star.BigOperators
import Mathlib.RingTheory.Bialgebra.Basic

/-!
# The conjugate-linear star of `O_q(SU(2))`

Let `K` be a commutative ring with an involution `r ↦ star r`, and let `q` be a unit with
`star q = q`. The involution `compactStar` of `OqSU2Star` is `K`-linear. This file builds the
involution of `O_q(SU(2))` over `K` that is conjugate-linear:

`(r x)* = star r x*`, `α* = δ`, `β* = −qγ`, `γ* = −q⁻¹β`, `δ* = α`.

* `conj` is the ring automorphism that fixes the generators and acts on scalars by `star`, and
  `starC x = compactStar (conj x)`;
* `starC_starC`, `starC_mul`, `starC_smul`: `starC` is an involution, reverses products and is
  conjugate-linear;
* `conj_spinCoeff`: the matrix coefficients `D^n_ij` are fixed by `conj`. So for scalars
  `len n i` fixed by `star` the matrices `U^n` of `OqSU2PeterWeylUnitary` are unitary for `starC`
  (`starC_unitaryCoeff`);
* `coprod_starC`: the comultiplication respects `starC`.

For `K = ℂ` and real `q` this is Woronowicz's `∗`-algebra of `SU_q(2)`.

-- Ref: [woronowicz1987-twisted-su2]
-- Ref: [klimyk-schmudgen1997] §4.1.4
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.AlgebraicSubstrate.OqSU2.SpinCorep

open Finset TensorProduct
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.HaarFieldInvarianceFull QOU.FluidDynamics.HaarCoproductInvariance

/-- The ring `F` with the scalars acting through the involution of `K`. -/
def ConjTwist (F : Type*) : Type _ := F

instance (F : Type*) [Ring F] : Ring (ConjTwist F) := inferInstanceAs (Ring F)

variable {K : Type*} [CommRing K] [StarRing K]

noncomputable instance (F : Type*) [Ring F] [Algebra K F] : Algebra K (ConjTwist F) :=
  ((algebraMap K F).comp (starRingEnd K) : K →+* ConjTwist F).toAlgebra' fun a x => by
    exact Algebra.commutes (R := K) (A := F) _ _

variable (q : Kˣ)

local notation "A" => OqSU2 K q
local notation "qi" => (((q⁻¹ : Kˣ) : K))

/-- The identity map to the twisted ring. -/
def toTwist {F : Type*} (x : F) : ConjTwist F := x

theorem smul_toTwist {F : Type*} [Ring F] [Algebra K F] (r : K) (x : F) :
    r • toTwist x = toTwist (star r • x) := by
  rw [Algebra.smul_def, Algebra.smul_def]; rfl

variable (hs : star (q : K) = q)

include hs in
theorem star_inv_unit : star qi = qi := by
  have h : star q = q := Units.ext hs
  rw [← Units.coe_star, star_inv, h]

include hs in
/-- The generators satisfy the relations for the twisted scalars. -/
theorem conjQuad : IsOqSU2Quadruple (R := K) q (toTwist (α (R := K) q)) (toTwist (β (R := K) q))
    (toTwist (γ (R := K) q)) (toTwist (δ (R := K) q)) where
  ab := (rel_ab q).trans ((smul_toTwist (q : K) _).trans (by rw [hs]; rfl)).symm
  ag := (rel_ag q).trans ((smul_toTwist (q : K) _).trans (by rw [hs]; rfl)).symm
  bd := (rel_bd q).trans ((smul_toTwist (q : K) _).trans (by rw [hs]; rfl)).symm
  gd := (rel_gd q).trans ((smul_toTwist (q : K) _).trans (by rw [hs]; rfl)).symm
  bg := rel_bg q
  det_left := by
    have h : (q : K) • (toTwist (β (R := K) q) * toTwist (γ q)) = toTwist ((q : K) • (β q * γ q)) :=
      (smul_toTwist _ (β q * γ q)).trans (by rw [hs])
    rw [h]; exact rel_det_left q
  det_right := by
    have h : qi • (toTwist (β (R := K) q) * toTwist (γ q)) = toTwist (qi • (β q * γ q)) :=
      (smul_toTwist _ (β q * γ q)).trans (by rw [star_inv_unit q hs])
    rw [h]; exact rel_det_right q

/-- The conjugation as a homomorphism to the twisted algebra. -/
noncomputable def conjHom : A →ₐ[K] ConjTwist A := liftQuadruple q _ _ _ _ (conjQuad q hs)

/-- **The conjugation**: the ring homomorphism that fixes `α, β, γ, δ` and acts on scalars by
`star`. -/
noncomputable def conj : A →+* A where
  toFun x := conjHom q hs x
  map_one' := map_one (conjHom q hs)
  map_mul' := map_mul (conjHom q hs)
  map_zero' := map_zero (conjHom q hs)
  map_add' := map_add (conjHom q hs)

theorem conj_smul (r : K) (x : A) : conj q hs (r • x) = star r • conj q hs x :=
  (map_smul (conjHom q hs) r x).trans (smul_toTwist r (conj q hs x))

theorem conj_algebraMap (r : K) : conj q hs (algebraMap K A r) = algebraMap K A (star r) := by
  rw [Algebra.algebraMap_eq_smul_one, conj_smul, map_one, Algebra.algebraMap_eq_smul_one]

theorem conj_gen (i : Fin 4) : conj q hs (gen q i) = gen q i := by
  refine (liftQuadruple_gen q _ _ _ _ (conjQuad q hs) i).trans ?_
  fin_cases i <;> rfl

@[simp] theorem conj_alpha : conj q hs (α q) = α q := conj_gen q hs 0
@[simp] theorem conj_beta : conj q hs (β q) = β q := conj_gen q hs 1
@[simp] theorem conj_gamma : conj q hs (γ q) = γ q := conj_gen q hs 2
@[simp] theorem conj_delta : conj q hs (δ q) = δ q := conj_gen q hs 3

theorem conj_conj (x : A) : conj q hs (conj q hs x) = x := by
  induction x using induction_gen with
  | hα => simp
  | hβ => simp
  | hγ => simp
  | hδ => simp
  | halg r => rw [conj_algebraMap, conj_algebraMap, star_star]
  | hadd x y hx hy => rw [map_add, map_add, hx, hy]
  | hmul x y hx hy => rw [map_mul, map_mul, hx, hy]

theorem conj_compactStar (x : A) :
    conj q hs (compactStar q x) = compactStar q (conj q hs x) := by
  induction x using induction_gen with
  | hα => simp
  | hβ => simp [conj_smul, hs]
  | hγ => simp [conj_smul, star_inv_unit q hs]
  | hδ => simp
  | halg r => simp only [conj_algebraMap, compactStar_algebraMap]
  | hadd x y hx hy => simp only [map_add, hx, hy]
  | hmul x y hx hy => rw [compactStar_mul, map_mul, map_mul, compactStar_mul, hx, hy]

/-- **The conjugate-linear star.** -/
noncomputable def starC (x : A) : A := compactStar q (conj q hs x)

theorem starC_starC (x : A) : starC q hs (starC q hs x) = x := by
  rw [starC, starC, conj_compactStar, conj_conj, compactStar_involutive]

theorem starC_mul (x y : A) : starC q hs (x * y) = starC q hs y * starC q hs x := by
  rw [starC, map_mul, compactStar_mul]; rfl

theorem starC_add (x y : A) : starC q hs (x + y) = starC q hs x + starC q hs y := by
  rw [starC, map_add, map_add]; rfl

theorem starC_smul (r : K) (x : A) : starC q hs (r • x) = star r • starC q hs x := by
  rw [starC, conj_smul, map_smul]; rfl

theorem starC_one : starC q hs 1 = 1 := by rw [starC, map_one, compactStar_one]

/-! ## The matrix coefficients are fixed by the conjugation -/

theorem conj_transpose (x : A) : conj q hs (transpose q x) = transpose q (conj q hs x) := by
  induction x using induction_gen with
  | hα => simp
  | hβ => simp
  | hγ => simp
  | hδ => simp
  | halg r => simp only [conj_algebraMap, AlgHom.commutes]
  | hadd x y hx hy => simp only [map_add, hx, hy]
  | hmul x y hx hy => simp only [map_mul, hx, hy]

theorem conj_torus (u v : Kˣ) (hu : star (u : K) = u) (hv : star (v : K) = v) (x : A) :
    conj q hs (torusScaleAlgHom q u v x) = torusScaleAlgHom q u v (conj q hs x) := by
  have hu' := star_inv_unit u hu
  have hv' := star_inv_unit v hv
  induction x using induction_gen with
  | hα => simp [torusScaleAlgHom, conj_smul, hu]
  | hβ => simp [torusScaleAlgHom, conj_smul, hv]
  | hγ => simp [torusScaleAlgHom, conj_smul, hv']
  | hδ => simp [torusScaleAlgHom, conj_smul, hu']
  | halg r => simp only [conj_algebraMap, AlgHom.commutes]
  | hadd x y hx hy => simp only [map_add, hx, hy]
  | hmul x y hx hy => simp only [map_mul, hx, hy]

theorem conj_fieldMinus (x : A) : conj q hs (fieldMinus q x) = fieldMinus q (conj q hs x) := by
  have h1 : fieldMinus q (1 : A) = 0 := by
    have h := field_leibniz q 0 0 1 1 1
    simpa using h
  induction x using induction_gen with
  | hα => simp [field_alpha]
  | hβ => simp [field_beta]
  | hγ => simp [field_gamma]
  | hδ => simp [field_delta]
  | halg r =>
    have h2 : ∀ r : K, fieldMinus q (algebraMap K A r) = 0 := fun r => by
      rw [Algebra.algebraMap_eq_smul_one, map_smul, h1, smul_zero]
    rw [conj_algebraMap, h2, h2, map_zero]
  | hadd x y hx hy => simp only [map_add, hx, hy]
  | hmul x y hx hy =>
    have hi := star_inv_unit q hs
    rw [field_leibniz, map_add, map_mul, map_mul, map_mul, hx, hy, field_leibniz,
      conj_torus q hs _ _ hi (star_inv_unit q⁻¹ hi)]

theorem conj_fieldMinus' (x : A) : conj q hs (fieldMinus' q x) = fieldMinus' q (conj q hs x) := by
  rw [← transpose_transpose q x, fieldMinus'_transpose, conj_transpose, conj_fieldMinus,
    conj_transpose q hs (transpose q x), fieldMinus'_transpose]

theorem conj_raw (n i j : ℕ) : conj q hs (raw q n i j) = raw q n i j := by
  induction i with
  | zero =>
    induction j with
    | zero =>
      change conj q hs (α q ^ n) = α q ^ n
      rw [map_pow, conj_alpha]
    | succ j ih => rw [← fieldMinus_raw, conj_fieldMinus, ih]
  | succ i ih => rw [raw_succ_left, conj_fieldMinus', ih]

include hs in
theorem star_norm_eq (n i : ℕ) : star (norm q n i) = norm q n i := by
  have hi := star_inv_unit q hs
  have hj : ∀ k, star (jk (qi * qi) k) = jk (qi * qi) k := fun k => by
    simp only [jk, star_sum, star_pow, star_mul', hi]
  rw [norm, star_prod]
  refine prod_congr rfl fun l _ => ?_
  simp only [step, star_mul', star_pow, hs, hj]

/-- The matrix coefficients are fixed by the conjugation. -/
theorem conj_spinCoeff (n i j : ℕ) : conj q hs (spinCoeff q n i j) = spinCoeff q n i j := by
  rw [spinCoeff, conj_smul, conj_raw, ← Ring.inverse_star, star_norm_eq q hs]

section Unitary

variable (len : ℕ → ℕ → Kˣ) (hr : ∀ n i, star (len n i : K) = len n i)

include hr

theorem conj_unitaryCoeff (n i j : ℕ) :
    conj q hs (unitaryCoeff q len n i j) = unitaryCoeff q len n i j := by
  rw [unitaryCoeff, conj_smul, conj_spinCoeff, Units.val_mul, star_mul', hr,
    star_inv_unit _ (hr n j)]

theorem starC_eq_compactStar (n i j : ℕ) :
    starC q hs (unitaryCoeff q len n i j) = compactStar q (unitaryCoeff q len n i j) := by
  rw [starC, conj_unitaryCoeff q hs len hr]

/-- **`U^n` is unitary for the conjugate-linear star**: `(U^n_ij)* = S(U^n_ji)`. -/
theorem starC_unitaryCoeff (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1))
    (hl : ∀ n i, i ≤ n → ((len n i * len n i : Kˣ) : K) = norm q n i) {n i j : ℕ} (hi : i ≤ n)
    (hj : j ≤ n) :
    starC q hs (unitaryCoeff q len n i j) = antipode q (unitaryCoeff q len n j i) := by
  rw [starC_eq_compactStar q hs len hr, compactStar_unitaryCoeff q len hq hl hi hj]

end Unitary

/-! ## The comultiplication -/

/-- `x ⊗ y ↦ x* ⊗ y*`. -/
noncomputable def starCTensor : A ⊗[K] A →+ A ⊗[K] A :=
  TensorProduct.liftAddHom
    { toFun := fun x =>
        { toFun := fun y => starC q hs x ⊗ₜ starC q hs y
          map_zero' := by simp [starC]
          map_add' := fun y z => by rw [starC_add, tmul_add] }
      map_zero' := by ext y; simp [starC]
      map_add' := fun x y => by ext z; simp [starC_add, add_tmul] }
    fun r x y => by
      change starC q hs (r • x) ⊗ₜ[K] starC q hs y = starC q hs x ⊗ₜ[K] starC q hs (r • y)
      rw [starC_smul, starC_smul, smul_tmul]

@[simp] theorem starCTensor_tmul (x y : A) :
    starCTensor q hs (x ⊗ₜ y) = starC q hs x ⊗ₜ starC q hs y := rfl

theorem starCTensor_smul (r : K) (t : A ⊗[K] A) :
    starCTensor q hs (r • t) = star r • starCTensor q hs t := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul x y => rw [smul_tmul', starCTensor_tmul, starC_smul, starCTensor_tmul, smul_tmul']
  | add s t h1 h2 => rw [smul_add, map_add, h1, h2, map_add, smul_add]

theorem starCTensor_mul (s t : A ⊗[K] A) :
    starCTensor q hs (s * t) = starCTensor q hs t * starCTensor q hs s := by
  induction s using TensorProduct.induction_on with
  | zero => simp
  | add s₁ s₂ h₁ h₂ => simp only [add_mul, mul_add, map_add, h₁, h₂]
  | tmul x y =>
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add s₁ s₂ h₁ h₂ => simp only [add_mul, mul_add, map_add, h₁, h₂]
    | tmul z w => simp only [Algebra.TensorProduct.tmul_mul_tmul, starCTensor_tmul, starC_mul]

/-- **The comultiplication respects the conjugate-linear star.** -/
theorem coprod_starC (x : A) : coprod q (starC q hs x) = starCTensor q hs (coprod q x) := by
  have gen : ∀ y : A, starC q hs y = compactStar q (conj q hs y) := fun _ => rfl
  induction x using induction_gen with
  | hα => rw [gen, conj_alpha, coprod_compactStar]; simp [starTensor, gen]
  | hβ => rw [gen, conj_beta, coprod_compactStar]; simp [starTensor, gen]
  | hγ => rw [gen, conj_gamma, coprod_compactStar]; simp [starTensor, gen]
  | hδ => rw [gen, conj_delta, coprod_compactStar]; simp [starTensor, gen]
  | halg r =>
    rw [Algebra.algebraMap_eq_smul_one, starC_smul, map_smul, map_smul, starCTensor_smul, starC_one,
      map_one, Algebra.TensorProduct.one_def, starCTensor_tmul, starC_one]
  | hadd x y hx hy => rw [starC_add, map_add, map_add, map_add, hx, hy]
  | hmul x y hx hy => rw [starC_mul, map_mul, map_mul, starCTensor_mul, hx, hy]

/-! ## The bialgebra -/

/-- `O_q(SU(2))` as a bialgebra. -/
@[reducible] noncomputable def bialgebra : Bialgebra K A :=
  Bialgebra.ofAlgHom (coprod q) (counit q) (coprod_coassoc q)
    (algHom_ext (by simp) (by simp) (by simp) (by simp))
    (by
      refine algHom_ext (B := A ⊗[K] K) (f₂ := (Algebra.TensorProduct.rid K K A).symm.toAlgHom)
        ?_ ?_ ?_ ?_ <;> simp)

/-- `O_q(SU(2))` as a ring with the conjugate-linear star. -/
@[reducible] noncomputable def starRing : StarRing A where
  star := starC q hs
  star_involutive := starC_starC q hs
  star_mul := starC_mul q hs
  star_add := starC_add q hs

end QOU.AlgebraicSubstrate.OqSU2.SpinCorep
