import Mathlib.Algebra.MvPolynomial.Division
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.RingTheory.Kaehler.Basic
import Mathlib.RingTheory.Localization.Away.Basic
import Mathlib.Tactic.LinearCombination

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Symmetric powers of the differentials on charts

Tools for computing the ring of all pluricanonical forms of a curve from two affine charts, over a
commutative ring `k`.

* `exists_of_X_pow_mul`: powers of two different variables form a regular sequence in a polynomial
  ring over any commutative ring.
* `exists_locDer`: a derivation extends to a localisation.
* `omegaRes`, `symRes`: a map `A → B` of `k`-algebras acts on differentials, and on the symmetric
  algebra of the differentials, compatibly with products.
* `symEquiv`: the symmetric algebra of a free module of rank one is a polynomial ring in one
  variable, and `mem_range_pow_iff` finds its `m`-th symmetric power.
-/

namespace MathlibExt.SymmetricDifferentials

section Powers

open MvPolynomial

/-- In a polynomial ring over any commutative ring, powers of two different variables form a
regular sequence. -/
theorem exists_of_X_pow_mul {σ S : Type*} [DecidableEq σ] [CommRing S] {i j : σ}
    (hij : i ≠ j) {m n : ℕ}
    {p q : MvPolynomial σ S} (h : X i ^ m * p = X j ^ n * q) :
    ∃ r, p = X j ^ n * r := by
  have hd : monomial (Finsupp.single j n) (1 : S) ∣ p := by
    rw [monomial_one_dvd_iff_modMonomial_eq_zero]
    ext e
    by_cases he : Finsupp.single j n ≤ e
    · rw [coeff_modMonomial_of_le _ he, MvPolynomial.coeff_zero, Finsupp.coe_zero, Pi.zero_apply]
    · rw [coeff_modMonomial_of_not_le _ he, MvPolynomial.coeff_zero, Finsupp.coe_zero, Pi.zero_apply]
      have h1 := congrArg ((fun p => p.coeff (e + Finsupp.single i m))) h
      rw [X_pow_eq_monomial, X_pow_eq_monomial, mul_comm, coeff_mul_monomial, mul_one,
        coeff_monomial_mul', if_neg] at h1
      · exact h1
      · intro hle
        apply he
        intro l
        have := hle l
        by_cases hl : l = j
        · subst hl
          simpa [Finsupp.single_apply, hij] using this
        · simp [Ne.symm hl]
  obtain ⟨r, hr⟩ := hd
  exact ⟨r, by rw [X_pow_eq_monomial, hr]⟩

end Powers

open KaehlerDifferential

section General

/-! ### Derivations of a localisation -/

variable {k A B : Type*} [CommRing k] [CommRing A] [CommRing B] [Algebra k A] [Algebra k B]
  [Algebra A B] [IsScalarTower k A B]

/-- The map `a ↦ a + δ(a) ε` into the dual numbers of an algebra. -/
noncomputable def dualHom (δ : Derivation k A A) : A →+* TrivSqZeroExt B B where
  toFun a := (algebraMap A B a, algebraMap A B (δ a))
  map_one' := by
    refine Prod.ext (map_one _) ?_
    change algebraMap A B (δ 1) = 0
    rw [Derivation.map_one_eq_zero, map_zero]
  map_mul' a b := by
    refine Prod.ext (map_mul _ _ _) ?_
    change algebraMap A B (δ (a * b)) = algebraMap A B a • algebraMap A B (δ b) +
      MulOpposite.op (algebraMap A B b) • algebraMap A B (δ a)
    rw [Derivation.leibniz, map_add, smul_eq_mul, smul_eq_mul, map_mul, map_mul,
      mul_comm (algebraMap A B b)]
    rfl
  map_zero' := by
    refine Prod.ext (map_zero _) ?_
    change algebraMap A B (δ 0) = 0
    rw [map_zero, map_zero]
  map_add' a b := by
    refine Prod.ext (map_add _ _ _) ?_
    change algebraMap A B (δ (a + b)) = algebraMap A B (δ a) + algebraMap A B (δ b)
    rw [map_add, map_add]

variable (B) in
/-- A derivation of a ring extends to the localisation away from `u`. -/
theorem exists_locDer (u : A) [IsLocalization.Away u B] (δ : Derivation k A A) :
    ∃ d : Derivation k B B, ∀ a, d (algebraMap A B a) = algebraMap A B (δ a) := by
  have hu : ∀ y : Submonoid.powers u, IsUnit (dualHom (B := B) δ y) := fun y =>
    TrivSqZeroExt.isUnit_iff_isUnit_fst.2 (IsLocalization.map_units B y)
  let Φ : B →+* TrivSqZeroExt B B := IsLocalization.lift hu
  have hΦ : ∀ a, Φ (algebraMap A B a) = (algebraMap A B a, algebraMap A B (δ a)) :=
    fun a => IsLocalization.lift_eq hu a
  have hf : ∀ b, (Φ b).fst = b := by
    have : ((TrivSqZeroExt.fstHom B B B).toRingHom.comp Φ) = RingHom.id B :=
      IsLocalization.ringHom_ext (Submonoid.powers u)
        (RingHom.ext fun a => congrArg Prod.fst (hΦ a))
    exact fun b => DFunLike.congr_fun this b
  refine ⟨Derivation.mk' (R := k) (A := B) (M := B)
    { toFun := fun b => (Φ b).snd
      map_add' := fun a b => by rw [map_add]; rfl
      map_smul' := fun c b => ?_ } ?_, fun a => congrArg Prod.snd (hΦ a)⟩
  · rw [Algebra.smul_def, map_mul, IsScalarTower.algebraMap_apply k A B, hΦ,
      Derivation.map_algebraMap, map_zero, TrivSqZeroExt.snd_mul]
    change algebraMap A B (algebraMap k A c) * (Φ b).snd + 0 * (Φ b).fst = c • (Φ b).snd
    rw [zero_mul, add_zero, ← IsScalarTower.algebraMap_apply, ← Algebra.smul_def]
  · intro a b
    change (Φ (a * b)).snd = a * (Φ b).snd + b * (Φ a).snd
    rw [map_mul, TrivSqZeroExt.snd_mul, hf, hf, mul_comm b]; rfl

end General

section Functor

/-! ### The symmetric algebra of the differentials -/

variable {k A B : Type*} [CommRing k] [CommRing A] [CommRing B] [Algebra k A] [Algebra k B]

/-- The pull-back of differentials along a map of algebras. -/
noncomputable def omegaRes (φ : A →ₐ[k] B) : Ω[A⁄k] →ₛₗ[φ.toRingHom] Ω[B⁄k] :=
  letI := φ.toRingHom.toAlgebra
  haveI : IsScalarTower k A B := .of_algebraMap_eq fun r => (φ.commutes r).symm
  { toFun := KaehlerDifferential.map k k A B
    map_add' := map_add _
    map_smul' := fun a ω => by
      rw [map_smul]; exact algebra_compatible_smul B a _ }

theorem omegaRes_D (φ : A →ₐ[k] B) (a : A) : omegaRes φ (D k A a) = D k B (φ a) :=
  letI := φ.toRingHom.toAlgebra
  haveI : IsScalarTower k A B := .of_algebraMap_eq fun r => (φ.commutes r).symm
  KaehlerDifferential.map_D k k A B a

/-- The pull-back on the direct sum of all symmetric powers of the differentials. -/
noncomputable def symRes (φ : A →ₐ[k] B) :
    SymmetricAlgebra A (Ω[A⁄k]) →ₐ[k] SymmetricAlgebra B (Ω[B⁄k]) :=
  letI : Algebra A (SymmetricAlgebra B (Ω[B⁄k])) :=
    ((algebraMap B (SymmetricAlgebra B (Ω[B⁄k]))).comp φ.toRingHom).toAlgebra
  let f : SymmetricAlgebra A (Ω[A⁄k]) →ₐ[A] SymmetricAlgebra B (Ω[B⁄k]) := SymmetricAlgebra.lift
    { toFun := fun ω => SymmetricAlgebra.ι B _ (omegaRes φ ω)
      map_add' := fun a b => by rw [map_add, map_add]
      map_smul' := fun a ω => by
        rw [LinearMap.map_smulₛₗ, map_smul, Algebra.smul_def, Algebra.smul_def]; rfl }
  { f.toRingHom with
    commutes' := fun r => by
      change f (algebraMap k _ r) = _
      rw [IsScalarTower.algebraMap_apply k A (SymmetricAlgebra A (Ω[A⁄k])), f.commutes]
      change algebraMap B _ (φ (algebraMap k A r)) = _
      rw [φ.commutes, ← IsScalarTower.algebraMap_apply] }

theorem symRes_algebraMap (φ : A →ₐ[k] B) (a : A) :
    symRes φ (algebraMap A _ a) = algebraMap B _ (φ a) :=
  letI : Algebra A (SymmetricAlgebra B (Ω[B⁄k])) :=
    ((algebraMap B (SymmetricAlgebra B (Ω[B⁄k]))).comp φ.toRingHom).toAlgebra
  AlgHom.commutes (SymmetricAlgebra.lift _) a

theorem symRes_ι (φ : A →ₐ[k] B) (ω : Ω[A⁄k]) :
    symRes φ (SymmetricAlgebra.ι A _ ω) = SymmetricAlgebra.ι B _ (omegaRes φ ω) :=
  letI : Algebra A (SymmetricAlgebra B (Ω[B⁄k])) :=
    ((algebraMap B (SymmetricAlgebra B (Ω[B⁄k]))).comp φ.toRingHom).toAlgebra
  SymmetricAlgebra.lift_ι_apply _ ω

variable {M : Type*} [AddCommGroup M] [Module A M]

/-- The symmetric algebra of a free module of rank one is a polynomial ring. The module is given
with a generator `η` and its coordinate form `l`. -/
noncomputable def symEquiv (l : M →ₗ[A] A) (η : M) (h : l η = 1) (hl : Function.Injective l) :
    SymmetricAlgebra A M ≃ₐ[A] Polynomial A :=
  AlgEquiv.ofAlgHom
    (SymmetricAlgebra.lift ((LinearMap.mulRight A Polynomial.X).comp
      (Polynomial.CAlgHom.toLinearMap.comp l)))
    (Polynomial.aeval (SymmetricAlgebra.ι A M η))
    (Polynomial.algHom_ext (by
      rw [AlgHom.comp_apply, Polynomial.aeval_X, SymmetricAlgebra.lift_ι_apply]
      change Polynomial.C (l η) * Polynomial.X = Polynomial.X
      rw [h, Polynomial.C_1, one_mul]))
    (SymmetricAlgebra.algHom_ext (LinearMap.ext fun m => by
      change Polynomial.aeval _ (SymmetricAlgebra.lift _ (SymmetricAlgebra.ι A M m)) =
        SymmetricAlgebra.ι A M m
      rw [SymmetricAlgebra.lift_ι_apply]
      change Polynomial.aeval _ (Polynomial.C (l m) * Polynomial.X) = _
      rw [map_mul, Polynomial.aeval_C, Polynomial.aeval_X, ← Algebra.smul_def, ← map_smul]
      congr 1
      exact hl (by rw [map_smul, h, smul_eq_mul, mul_one])))

theorem symEquiv_ι (l : M →ₗ[A] A) (η : M) (h : l η = 1) (hl : Function.Injective l) (m : M) :
    symEquiv l η h hl (SymmetricAlgebra.ι A M m) = Polynomial.C (l m) * Polynomial.X :=
  SymmetricAlgebra.lift_ι_apply _ m

/-- The `m`-th symmetric power goes to the multiples of the `m`-th power of the variable. -/
theorem mem_range_pow_iff (l : M →ₗ[A] A) (η : M) (h : l η = 1) (hl : Function.Injective l)
    (m : ℕ) (s : SymmetricAlgebra A M) :
    s ∈ LinearMap.range (SymmetricAlgebra.ι A M) ^ m ↔
      ∃ a, symEquiv l η h hl s = Polynomial.C a * Polynomial.X ^ m := by
  have h1 : (LinearMap.range (SymmetricAlgebra.ι A M)).map (symEquiv l η h hl).toLinearMap =
      Submodule.span A {Polynomial.X} := by
    ext p
    rw [Submodule.mem_span_singleton]
    constructor
    · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
      exact ⟨l x, by rw [Polynomial.smul_eq_C_mul]; exact (symEquiv_ι l η h hl x).symm⟩
    · rintro ⟨a, rfl⟩
      refine ⟨_, ⟨a • η, rfl⟩, (symEquiv_ι l η h hl _).trans ?_⟩
      rw [map_smul, h, smul_eq_mul, mul_one, Polynomial.smul_eq_C_mul]
  have h2 : (LinearMap.range (SymmetricAlgebra.ι A M) ^ m).map (symEquiv l η h hl).toLinearMap =
      Submodule.span A {Polynomial.X ^ m} := by
    have := Submodule.map_pow (LinearMap.range (SymmetricAlgebra.ι A M))
      (symEquiv l η h hl).toAlgHom m
    refine this.trans ?_
    refine (congrArg (· ^ m) h1).trans ?_
    rw [Submodule.span_pow, Set.singleton_pow]
  have h3 : s ∈ LinearMap.range (SymmetricAlgebra.ι A M) ^ m ↔
      symEquiv l η h hl s ∈ Submodule.span A {Polynomial.X ^ m} := by
    rw [← h2]
    exact ⟨fun hs => ⟨s, hs, rfl⟩, fun ⟨t, ht, e⟩ => (symEquiv l η h hl).injective e ▸ ht⟩
  rw [h3, Submodule.mem_span_singleton]
  exact exists_congr fun a => by rw [Polynomial.smul_eq_C_mul, eq_comm]

end Functor

end MathlibExt.SymmetricDifferentials
