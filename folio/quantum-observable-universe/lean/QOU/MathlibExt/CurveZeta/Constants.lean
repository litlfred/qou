import QOU.MathlibExt.CurveZeta.Schmidt
import Mathlib.FieldTheory.AlgebraicClosure

/-!
# Enlarging the constants inside `F`

`K` is an intermediate field of `F / k`, finite over `k`. Then `F` is a function field over `K`
too, with the same `x`, the same charts and the same places; only degrees change, by the factor
`[K : k]`. Taking for `K` the field of all constants extends F. K. Schmidt's theorem to every
function field over a finite field: the least positive degree of a divisor is `l(0)`
(`period_eq_constDeg`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial

namespace RiemannRoch

section transport

/-- Primes correspond under a ring isomorphism. -/
def placeCongr {R S : Type*} [CommRing R] [CommRing S] (f : R ≃+* S) :
    HeightOneSpectrum S ≃ HeightOneSpectrum R where
  toFun v := ⟨v.asIdeal.comap f, haveI := v.isPrime; Ideal.comap_isPrime _ _, fun h => v.ne_bot (by
    rw [← Ideal.map_comap_of_surjective f f.surjective v.asIdeal, h, Ideal.map_bot])⟩
  invFun v := ⟨v.asIdeal.comap f.symm, haveI := v.isPrime; Ideal.comap_isPrime _ _, fun h =>
    v.ne_bot (by
      rw [← Ideal.map_comap_of_surjective f.symm f.symm.surjective v.asIdeal, h, Ideal.map_bot])⟩
  left_inv v := HeightOneSpectrum.ext (by
    ext x
    change f (f.symm x) ∈ v.asIdeal ↔ _
    rw [f.apply_symm_apply])
  right_inv v := HeightOneSpectrum.ext (by
    ext x
    change f.symm (f x) ∈ v.asIdeal ↔ _
    rw [f.symm_apply_apply])

/-- Degrees of corresponding primes differ by the factor `[K : k]`. -/
theorem primeDeg_placeCongr {k K R S : Type*} [Field k] [Field K] [Algebra k K] [CommRing R]
    [CommRing S] [Algebra k R] [Algebra K S] (f : R ≃+* S)
    (hf : ∀ c : k, f (algebraMap k R c) = algebraMap K S (algebraMap k K c))
    (v : HeightOneSpectrum S) :
    primeDeg k (placeCongr f v) = Module.finrank k K * primeDeg K v := by
  letI : Algebra k S := ((algebraMap K S).comp (algebraMap k K)).toAlgebra
  haveI : IsScalarTower k K S := IsScalarTower.of_algebraMap_eq fun _ => rfl
  let e : R ≃ₐ[k] S := AlgEquiv.ofRingEquiv (f := f) hf
  have h1 : primeDeg k (placeCongr f v) = Module.finrank k (S ⧸ v.asIdeal) := by
    refine (Ideal.quotientEquivAlg (placeCongr f v).asIdeal v.asIdeal e ?_).toLinearEquiv.finrank_eq
    exact (Ideal.map_comap_of_surjective f f.surjective v.asIdeal).symm
  rw [h1, primeDeg, Module.finrank_mul_finrank]

end transport

section constants

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F]
variable {K : Type*} [Field K] [Algebra k K] [Algebra.IsAlgebraic k K]
  [Algebra K F] [IsScalarTower k K F]
  [Algebra K[X] F] [Algebra (RatFunc K) F] [IsScalarTower K[X] (RatFunc K) F]
  [IsScalarTower K K[X] F] [IsScalarTower K (RatFunc K) F]

variable (hX : algebraMap K[X] F X = algebraMap k[X] F X)
include hX

theorem algebraMap_poly' (p : k[X]) :
    algebraMap K[X] F (p.map (algebraMap k K)) = algebraMap k[X] F p := by
  have : (algebraMap K[X] F).comp (mapRingHom (algebraMap k K)) = algebraMap k[X] F := by
    refine ringHom_ext (fun a => ?_) (by simpa using hX)
    simp only [RingHom.comp_apply, coe_mapRingHom, map_C]
    rw [← algebraMap_eq, ← algebraMap_eq, ← IsScalarTower.algebraMap_apply K K[X] F,
      ← IsScalarTower.algebraMap_apply k K F, ← IsScalarTower.algebraMap_apply k k[X] F]
  exact RingHom.congr_fun this p

theorem algebraMap_mapConst' (c : RatFunc k) :
    algebraMap (RatFunc K) F (ConstExt.mapConst k K c) = algebraMap (RatFunc k) F c := by
  have : (algebraMap (RatFunc K) F).comp (ConstExt.mapConst k K) = algebraMap (RatFunc k) F := by
    refine IsLocalization.ringHom_ext (nonZeroDivisors k[X]) (RingHom.ext fun p => ?_)
    simp only [RingHom.comp_apply]
    rw [ConstExt.mapConst_poly, ← IsScalarTower.algebraMap_apply K[X] (RatFunc K) F,
      ← IsScalarTower.algebraMap_apply k[X] (RatFunc k) F, algebraMap_poly' hX]
  exact RingHom.congr_fun this c

theorem isIntegral_poly_iff' (y : F) : IsIntegral K[X] y ↔ IsIntegral k[X] y := by
  constructor
  · refine ConstExt.isIntegral_of_forall fun p => ?_
    induction p using Polynomial.induction_on' with
    | add p q hp hq => rw [map_add]; exact hp.add hq
    | monomial n c =>
      rw [← C_mul_X_pow_eq_monomial, map_mul, map_pow, hX, ← algebraMap_eq,
        ← IsScalarTower.algebraMap_apply K K[X] F]
      have hc : IsIntegral k (algebraMap K F c) :=
        (Algebra.IsIntegral.isIntegral (R := k) c).map (IsScalarTower.toAlgHom k K F)
      exact hc.tower_top.mul (isIntegral_algebraMap.pow n)
  · refine ConstExt.isIntegral_of_forall fun p => ?_
    rw [← algebraMap_poly' hX]
    exact isIntegral_algebraMap

theorem isIntegral_infty_iff' (y : F) :
    IsIntegral (RatFunc.inftyRing K) y ↔ IsIntegral (RatFunc.inftyRing k) y := by
  have hcomp : ∀ a : RatFunc.inftyRing k, algebraMap (RatFunc.inftyRing k) F a =
      algebraMap (RatFunc K) F (ConstExt.mapConst k K a) := fun a => (algebraMap_mapConst' hX _).symm
  have ht : algebraMap (RatFunc.inftyRing k) F RatFunc.inftyUnif =
      algebraMap (RatFunc K) F (RatFunc.X)⁻¹ := by
    rw [hcomp]
    congr 1
    change ConstExt.mapConst k K (RatFunc.X)⁻¹ = _
    rw [map_inv₀, ← RatFunc.algebraMap_X, ConstExt.mapConst_poly, map_X, RatFunc.algebraMap_X]
  constructor
  · exact ConstExt.isIntegral_of_forall (P := RatFunc.inftyRing K) fun f =>
      ConstExt.isIntegral_infty ht (f : RatFunc K) f.2
  · refine ConstExt.isIntegral_of_forall fun a => ?_
    rw [hcomp]
    have hm : ConstExt.mapConst k K a ∈ RatFunc.inftyRing K := by
      rw [RatFunc.mem_inftyRing, ConstExt.intDegree_mapConst]; exact a.2
    exact isIntegral_algebraMap (R := RatFunc.inftyRing K) (A := F) (x := ⟨_, hm⟩)

/-- The affine charts over `k` and `K` are the same subring of `F`. -/
def chartCongr₁ : chart₁ k F ≃+* chart₁ K F where
  toFun y := ⟨y, (isIntegral_poly_iff' hX _).2 y.2⟩
  invFun y := ⟨y, (isIntegral_poly_iff' hX _).1 y.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl
  map_add' _ _ := rfl

/-- The charts at infinity over `k` and `K` are the same subring of `F`. -/
def chartCongr₂ : chart₂ k F ≃+* chart₂ K F where
  toFun y := ⟨y, (isIntegral_infty_iff' hX _).2 y.2⟩
  invFun y := ⟨y, (isIntegral_infty_iff' hX _).1 y.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl
  map_add' _ _ := rfl

/-- Divisors over `K` are divisors over `k`. -/
noncomputable def divisorCongr :
    Divisor (chart₁ K F) (chart₂ K F) ≃ Divisor (chart₁ k F) (chart₂ k F) :=
  (Finsupp.domCongr (placeCongr (chartCongr₁ hX))).toEquiv.prodCongr
    (Finsupp.domCongr (placeCongr (chartCongr₂ hX))).toEquiv

/-- Degrees over `k` are `[K : k]` times degrees over `K`. -/
theorem deg_divisorCongr (D : Divisor (chart₁ K F) (chart₂ K F)) :
    deg k (divisorCongr hX D) = Module.finrank k K * deg K D := by
  have e₁ : ∀ v, primeDeg k (placeCongr (chartCongr₁ hX) v) = Module.finrank k K * primeDeg K v :=
    primeDeg_placeCongr _ fun c => Subtype.ext (IsScalarTower.algebraMap_apply k K F c)
  have e₂ : ∀ v, primeDeg k (placeCongr (chartCongr₂ hX) v) = Module.finrank k K * primeDeg K v :=
    primeDeg_placeCongr _ fun c => Subtype.ext (IsScalarTower.algebraMap_apply k K F c)
  change (Finsupp.sum (Finsupp.equivMapDomain _ D.1) _) +
    (Finsupp.sum (Finsupp.equivMapDomain _ D.2) _) = _
  rw [Finsupp.sum_equivMapDomain, Finsupp.sum_equivMapDomain, deg, mul_add, Finsupp.mul_sum,
    Finsupp.mul_sum]
  congr 1 <;> refine Finsupp.sum_congr fun v _ => ?_
  · rw [e₁]; push_cast; ring
  · rw [e₂]; push_cast; ring

end constants

section schmidt

variable (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- `L(0)` is the field of constants of `F`: the elements algebraic over `k`. -/
theorem mem_L_zero_iff (f : F) :
    f ∈ L k F (0 : Divisor (chart₁ k F) (chart₂ k F)) ↔ IsAlgebraic k f := by
  refine ⟨isAlgebraic_of_mem_L0 k F, fun h => ⟨?_, ?_⟩⟩
  · exact (mem_U₁_zero k F).2 ⟨⟨f, h.isIntegral.tower_top⟩, rfl⟩
  · exact (mem_U₂_zero k F).2 ⟨⟨f, h.isIntegral.tower_top⟩, rfl⟩

/-- The constants, as a space over `k`. -/
noncomputable def constEquiv :
    algebraicClosure k F ≃ₗ[k] L k F (0 : Divisor (chart₁ k F) (chart₂ k F)) where
  toFun f := ⟨f, (mem_L_zero_iff k F _).2 (mem_algebraicClosure_iff.1 f.2)⟩
  invFun f := ⟨f, mem_algebraicClosure_iff.2 ((mem_L_zero_iff k F _).1 f.2)⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem constDeg_eq : constDeg k F = Module.finrank k (algebraicClosure k F) :=
  (constEquiv k F).finrank_eq.symm

theorem constDeg_eq_one (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F)) :
    constDeg k F = 1 := finrank_L_zero k F hk

/-- If `K / k` is finite inside `F` and algebraically closed in `F`, the least positive degree of
a divisor over `k` is `[K : k]`. -/
theorem period_eq_finrank [Finite k] (K : Type*) [Field K] [Algebra k K] [FiniteDimensional k K]
    [Algebra K F] [IsScalarTower k K F]
    (hc : ∀ f : F, IsAlgebraic K f → f ∈ Set.range (algebraMap K F)) :
    period k (chart₁ k F) (chart₂ k F) = Module.finrank k K := by
  haveI : Finite K := Module.finite_of_finite k
  letI i1 : Algebra K[X] F := (aeval (algebraMap k[X] F X)).toAlgebra
  have htr : Transcendental K (algebraMap k[X] F X) := by
    letI := Algebra.id F
    exact ConstExt.transcendental_x k F K F
  haveI : FaithfulSMul K[X] F := (faithfulSMul_iff_algebraMap_injective _ _).2
    (transcendental_iff_injective.1 htr)
  letI i2 : Algebra (RatFunc K) F := RatFunc.liftAlgebra K F
  haveI i3 : IsScalarTower K[X] (RatFunc K) F := RatFunc.isScalarTower_liftAlgebra K F
  haveI i4 : IsScalarTower K K[X] F := IsScalarTower.of_algebraMap_eq fun c =>
    ((aeval (algebraMap k[X] F X)).commutes c).symm
  haveI i5 : IsScalarTower K (RatFunc K) F := IsScalarTower.of_algebraMap_eq fun c => by
    rw [IsScalarTower.algebraMap_apply K K[X] F, IsScalarTower.algebraMap_apply K[X] (RatFunc K) F,
      ← IsScalarTower.algebraMap_apply K K[X] (RatFunc K)]
  have hX : algebraMap K[X] F X = algebraMap k[X] F X := aeval_X _
  letI : Algebra (RatFunc k) (RatFunc K) := (ConstExt.mapConst k K).toAlgebra
  haveI : IsScalarTower (RatFunc k) (RatFunc K) F :=
    IsScalarTower.of_algebraMap_eq fun c => (algebraMap_mapConst' hX c).symm
  haveI : FiniteDimensional (RatFunc K) F :=
    Module.Finite.of_restrictScalars_finite (RatFunc k) (RatFunc K) F
  haveI : Algebra.IsSeparable (RatFunc K) F :=
    Algebra.isSeparable_tower_top_of_isSeparable (RatFunc k) (RatFunc K) F
  have h1 := period_eq_one K F hc
  have key : ∀ n : ℤ, (period k (chart₁ k F) (chart₂ k F) : ℤ) ∣ n ↔ (Module.finrank k K : ℤ) ∣ n := by
    intro n
    rw [period_dvd_iff]
    constructor
    · rintro ⟨D, rfl⟩
      obtain ⟨D', rfl⟩ := (divisorCongr hX).surjective D
      exact ⟨_, deg_divisorCongr hX D'⟩
    · rintro ⟨m, rfl⟩
      obtain ⟨D, hD⟩ := (period_dvd_iff K (R₁ := chart₁ K F) (R₂ := chart₂ K F) m).1
        (by rw [h1]; exact one_dvd _)
      exact ⟨divisorCongr hX D, by rw [deg_divisorCongr, hD]⟩
  exact Nat.dvd_antisymm (Int.natCast_dvd_natCast.1 ((key _).2 dvd_rfl))
    (Int.natCast_dvd_natCast.1 ((key _).1 dvd_rfl))

/-- **F. K. Schmidt's theorem**, for every function field over a finite field: the least positive
degree of a divisor is the degree of the field of constants. -/
theorem period_eq_constDeg [Finite k] : period k (chart₁ k F) (chart₂ k F) = constDeg k F := by
  set K := algebraicClosure k F with hKdef
  haveI := finiteDimensional_L_zero k F
  haveI : FiniteDimensional k K := (constEquiv k F).symm.finiteDimensional
  haveI : Finite K := Module.finite_of_finite k
  have hc : ∀ f : F, IsAlgebraic K f → f ∈ Set.range (algebraMap K F) := fun f hf =>
    ⟨⟨f, mem_algebraicClosure_iff.2 (hf.restrictScalars k)⟩, rfl⟩
  rw [constDeg_eq]
  exact period_eq_finrank k F K hc

end schmidt

end RiemannRoch
