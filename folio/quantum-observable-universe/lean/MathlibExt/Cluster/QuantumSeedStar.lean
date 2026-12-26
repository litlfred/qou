import MathlibExt.Cluster.QuantumSeedMaps
import Mathlib.Algebra.Star.StarAlgHom
import Mathlib.Algebra.Star.Module

/-!
# Isomorphisms of seeds, the star structure and positivity

* `isoHom` is the map of an isomorphism of seeds.
* `starMap` is the antiautomorphism of `SeedField q s` over the involution of `K` that fixes the
  coordinates. It exists when the involution of `K` sends `q` to `q⁻¹`.
* `mutHom_starMap`: the quantum mutation map respects it, Lemma 3.3.

## References

* V. V. Fock, A. B. Goncharov, *Cluster ensembles, quantization and the dilogarithm*, Ann. Sci.
  Éc. Norm. Supér. 42 (2009), 865–930, section 3. [fock-goncharov2009]
-/

set_option autoImplicit false

namespace MathlibExt.Cluster.QuantumTorusField

open QuantumMutation QuantumYSystem QuantumSeed Seed

section Independent

variable {K : Type*} [CommRing K] {Λ : Type*} [AddCommGroup Λ] {A : Type*} [Ring A] [Algebra K A]
variable {q : Kˣ} {ω : Λ →+ Λ →+ ℤ} {Y : Λ → A}

theorem torusHom_injective (hY : IsTorus q ω Y) (h : LinearIndependent K Y) :
    Function.Injective (torusHom hY) := by
  intro x y hxy
  have e : ∀ x, torusHom hY x = Finsupp.linearCombination K Y ((QTorus.basis q ω).repr x) :=
    fun x => (QTorus.basis q ω).constr_apply K Y x
  rw [e, e] at hxy
  exact (QTorus.basis q ω).repr.injective (h hxy)

end Independent

variable {I : Type*} [DecidableEq I] {F : Set I} {K : Type*} [CommRing K] [IsDomain K]

theorem gen_linearIndependent (q : Kˣ) (s : QSeed F) :
    LinearIndependent K fun v => (gen q s.form v : SeedField q s) :=
  (QTorus.basis q s.form).linearIndependent.map' (incl q s.form).toLinearMap
    (LinearMap.ker_eq_bot.2 (incl_injective q s.form))

/-! ### Isomorphisms of seeds -/

/-- The permutation `σ` of the indices is an isomorphism from the seed `s` to the seed `t`. -/
structure QSeed.IsIso (s t : QSeed F) (σ : Equiv.Perm I) : Prop where
  mem : ∀ a, σ a ∈ F ↔ a ∈ F
  ω : ∀ a b, t.ω (σ a) (σ b) = s.ω a b
  m : ∀ a, t.m (σ a) = s.m a

variable (q : Kˣ) {s t : QSeed F} {σ : Equiv.Perm I}

/-- The relabelling of the lattice. -/
noncomputable def relabel (σ : Equiv.Perm I) : (I →₀ ℤ) →+ (I →₀ ℤ) :=
  Finsupp.mapDomain.addMonoidHom σ.symm

theorem isoFamily (h : s.IsIso t σ) : UTorus q t.form fun v => gen q s.form (relabel σ v) := by
  have : t.form = ((s.form.comp (relabel σ)).flip.comp (relabel σ)).flip := by
    refine Finsupp.addHom_ext fun i a => Finsupp.addHom_ext fun j b => ?_
    simp only [AddMonoidHom.flip_apply, AddMonoidHom.comp_apply, relabel,
      Finsupp.mapDomain.addMonoidHom_apply, Finsupp.mapDomain_single, QSeed.form_single]
    rw [← h.ω, σ.apply_symm_apply, σ.apply_symm_apply]
  intro v w
  dsimp only
  rw [gen_uTorus q s.form, map_add, this]; rfl

/-- **The map of an isomorphism of seeds**: it sends `X_{σ i}` to `X_i`. -/
noncomputable def isoHom (h : s.IsIso t σ) : SeedField q t →ₐ[K] SeedField q s :=
  fieldHom (torusHom (isoFamily q h).isTorus)
    (isUnit_of_injective _ (torusHom_injective _ ((gen_linearIndependent q s).comp (relabel σ)
      (Finsupp.mapDomain_injective σ.symm.injective))))

theorem isoHom_coord (h : s.IsIso t σ) (i : I) :
    isoHom q h (coord q t (σ i)) = coord q s i := by
  refine ((fieldHom_incl _ _ _).trans (torusHom_basis _ _)).trans ?_
  simp [relabel, coord]

/-! ### The star structure -/

section Star

/-- The opposite ring, with the scalars acting through the involution of `K`. -/
def OpTwist (F : Type*) : Type _ := Fᵐᵒᵖ

instance (F : Type*) [Ring F] : Ring (OpTwist F) :=
  inferInstanceAs (Ring Fᵐᵒᵖ)

variable [StarRing K]

noncomputable instance (F : Type*) [Ring F] [Algebra K F] : Algebra K (OpTwist F) :=
  ((algebraMap K Fᵐᵒᵖ).comp (starRingEnd K) : K →+* OpTwist F).toAlgebra' fun a x => by
    exact Algebra.commutes (R := K) (A := Fᵐᵒᵖ) _ _

variable {q}

/-- `x ↦ x` as a map to the opposite ring. -/
def toOp {F : Type*} (x : F) : OpTwist F := MulOpposite.op x

/-- The inverse of `toOp`. -/
def ofOp {F : Type*} (x : OpTwist F) : F := MulOpposite.unop x

section

variable {F : Type*} [Ring F] [Algebra K F]

omit [IsDomain K] in
theorem toOp_smul (a : K) (x : F) : toOp (a • x) = star a • (toOp x : OpTwist F) := by
  rw [Algebra.smul_def, Algebra.smul_def]
  change MulOpposite.op _ = (MulOpposite.op (algebraMap K F (star (star a))) : Fᵐᵒᵖ) * MulOpposite.op x
  rw [star_star, ← MulOpposite.op_mul, Algebra.commutes]

end

omit [IsDomain K] in
/-- The involution of `K` inverts the powers of `q`. -/
theorem star_zpow_unit (hq : star (q : K) = ((q⁻¹ : Kˣ) : K)) (n : ℤ) :
    star ((q ^ n : Kˣ) : K) = ((q ^ (-n) : Kˣ) : K) := by
  have h : star q = q⁻¹ := Units.ext hq
  rw [← Units.coe_star, star_zpow, h, inv_zpow, zpow_neg]

theorem starFamily (hq : star (q : K) = ((q⁻¹ : Kˣ) : K)) (s : QSeed F) :
    IsTorus q s.form fun v => toOp (gen q s.form v : SeedField q s) where
  zero := by rw [(gen_uTorus q s.form).zero]; rfl
  mul v w := by
    have h := (gen_uTorus q s.form).isTorus.mul w v
    have h' := congrArg toOp h
    rw [toOp_smul, star_zpow_unit hq, s.form_swap w v, neg_neg, add_comm w v] at h'
    exact h'

theorem starFamily_linearIndependent (q : Kˣ) (s : QSeed F) :
    LinearIndependent K fun v => toOp (gen q s.form v : SeedField q s) := by
  rw [linearIndependent_iff']
  intro S c hc v hv
  have h := linearIndependent_iff'.1 (gen_linearIndependent q s) S (fun v => star (c v)) (by
    have e : toOp (∑ v ∈ S, star (c v) • (gen q s.form v : SeedField q s))
        = ∑ v ∈ S, c v • toOp (gen q s.form v : SeedField q s) := by
      have : ∀ S : Finset (I →₀ ℤ), toOp (∑ v ∈ S, star (c v) • (gen q s.form v : SeedField q s))
          = ∑ v ∈ S, toOp (star (c v) • (gen q s.form v : SeedField q s)) := fun S =>
        map_sum (MulOpposite.opAddEquiv : SeedField q s ≃+ _) _ _
      rw [this]
      exact Finset.sum_congr rfl fun v _ => by rw [toOp_smul, star_star]
    exact MulOpposite.op_injective (e.trans hc)) v hv
  exact star_eq_zero.1 h

/-- The star structure as a homomorphism to the opposite ring. -/
noncomputable def starHom (hq : star (q : K) = ((q⁻¹ : Kˣ) : K)) (s : QSeed F) :
    SeedField q s →ₐ[K] OpTwist (SeedField q s) :=
  fieldHom (torusHom (starFamily hq s)) fun t => by
    have h := (map_ne_zero_iff _ (torusHom_injective (starFamily hq s)
      (starFamily_linearIndependent q s))).2
      (nonZeroDivisors.coe_ne_zero t)
    have h' : (ofOp (torusHom (starFamily hq s) t) : SeedField q s) ≠ 0 := fun h0 =>
      h (MulOpposite.unop_injective h0)
    exact (isUnit_iff_ne_zero.2 h').op

/-- **The involution of the skew field of a seed**: the antiautomorphism over the involution of
`K` that fixes all `X_v`. -/
noncomputable def starMap (hq : star (q : K) = ((q⁻¹ : Kˣ) : K)) (s : QSeed F) (x : SeedField q s) :
    SeedField q s := ofOp (starHom hq s x)

variable (hq : star (q : K) = ((q⁻¹ : Kˣ) : K)) (s : QSeed F)

theorem starMap_gen (v : I →₀ ℤ) : starMap hq s (gen q s.form v) = gen q s.form v :=
  congrArg ofOp ((fieldHom_incl _ _ _).trans (torusHom_basis _ _))

theorem starMap_coord (i : I) : starMap hq s (coord q s i) = coord q s i := starMap_gen hq s _

theorem starMap_add (x y : SeedField q s) :
    starMap hq s (x + y) = starMap hq s x + starMap hq s y :=
  congrArg ofOp (map_add (starHom hq s) x y)

theorem starMap_mul (x y : SeedField q s) :
    starMap hq s (x * y) = starMap hq s y * starMap hq s x :=
  congrArg ofOp (map_mul (starHom hq s) x y)

theorem starMap_one : starMap hq s 1 = 1 := congrArg ofOp (map_one (starHom hq s))

theorem starMap_zero : starMap hq s 0 = 0 := congrArg ofOp (map_zero (starHom hq s))

theorem starMap_algebraMap (a : K) :
    starMap hq s (algebraMap K _ a) = algebraMap K _ (star a) :=
  congrArg ofOp ((starHom hq s).commutes a)

/-- Two applications of the star around a homomorphism give a homomorphism. -/
noncomputable def starConj {s t : QSeed F} (φ : SeedField q t →ₐ[K] SeedField q s) :
    SeedField q t →ₐ[K] SeedField q s where
  toFun x := starMap hq s (φ (starMap hq t x))
  map_one' := by rw [starMap_one, map_one, starMap_one]
  map_mul' x y := by rw [starMap_mul, map_mul, starMap_mul]
  map_zero' := by rw [starMap_zero, map_zero, starMap_zero]
  map_add' x y := by rw [starMap_add, map_add, starMap_add]
  commutes' a := by rw [starMap_algebraMap, φ.commutes, starMap_algebraMap, star_star]

theorem starMap_starMap (x : SeedField q s) : starMap hq s (starMap hq s x) = x := by
  have : starConj hq (AlgHom.id K (SeedField q s)) = AlgHom.id K _ := hom_ext_coord fun i => by
    change starMap hq s (starMap hq s _) = _
    rw [starMap_coord, starMap_coord]; rfl
  exact DFunLike.congr_fun this x

/-- A homomorphism that maps the coordinates to self-adjoint elements respects the star. -/
theorem map_starMap {s t : QSeed F} (φ : SeedField q t →ₐ[K] SeedField q s)
    (h : ∀ i, starMap hq s (φ (coord q t i)) = φ (coord q t i)) (x : SeedField q t) :
    φ (starMap hq t x) = starMap hq s (φ x) := by
  have : starConj hq φ = φ := hom_ext_coord fun i => by
    change starMap hq s (φ (starMap hq t _)) = _
    rw [starMap_coord, h]
  have h1 : starMap hq s (φ (starMap hq t x)) = φ x := DFunLike.congr_fun this x
  rw [← h1, starMap_starMap]

theorem starMap_facs (k : I) (i : ℤ) :
    starMap hq s (facs q s k i) = facs q s k (-i - 1) := by
  change starMap hq s (1 + _ • _) = 1 + _ • _
  rw [starMap_add, starMap_one, Algebra.smul_def, Algebra.smul_def, starMap_mul, starMap_coord,
    starMap_algebraMap, ← Algebra.commutes]
  congr 3
  rw [← zpow_mul, ← zpow_mul, star_zpow_unit hq]
  congr 2; ring

/-- The star of the factors. -/
theorem starMap_shift (k : I) (n : ℤ) :
    starMap hq s (shift (facs q s k) n : (SeedField q s)ˣ)
      = ((shift (facs q s k) (-n))⁻¹ : (SeedField q s)ˣ) := by
  -- the star as a homomorphism of groups to the opposite units
  let S : (SeedField q s)ˣ → (SeedField q s)ˣ := fun x =>
    ⟨starMap hq s x, starMap hq s (x⁻¹ : (SeedField q s)ˣ),
      by rw [← starMap_mul, Units.inv_mul, starMap_one],
      by rw [← starMap_mul, Units.mul_inv, starMap_one]⟩
  have F := facs_factors q s k
  have key : ∀ n, S (shift (facs q s k) n) = (shift (facs q s k) (-n))⁻¹ :=
    eq_of_recursion (fun n => facs q s k (-n - 1))
      (by rw [neg_zero, shift_zero, inv_one]; exact Units.ext (starMap_one hq s))
      (fun n => by
        ext
        change starMap hq s _ = starMap hq s _ * _
        rw [shift_add_one, ((commute_shift (fun j => F.commute n j) n).eq).symm, Units.val_mul,
          starMap_mul, starMap_facs])
      (fun n => by
        have := shift_add_one (facs q s k) (-n - 1)
        rw [sub_add_cancel] at this
        rw [this, show -(n + 1) = -n - 1 by ring, mul_inv_rev]
        have c := (commute_shift (fun j => F.commute (-n - 1) j) (-n - 1)).inv_left.inv_right.eq
        rw [c, mul_assoc, inv_mul_cancel, mul_one])
  exact congrArg Units.val (key n)

/-- **Lemma 3.3**: the mutation map respects the star. -/
theorem mutHom_starMap [DecidablePred (· ∈ F)] (k : ↥Fᶜ) (x : SeedField q (s.mutate k)) :
    mutHom q s k (starMap hq (s.mutate k) x) = starMap hq s (mutHom q s k x) := by
  refine map_starMap hq _ (fun i => ?_) x
  have e := congrArg Units.val (mutHom_gen q s k (Finsupp.single i 1))
  change mutHom q s k (coord q (s.mutate k) i) = _ at e
  rw [e, Units.val_mul, starMap_mul, starMap_gen, starMap_shift, ← Units.val_mul, ← Units.val_mul]
  congr 1
  set v := Finsupp.single i (1 : ℤ)
  have h1 : QC (q ^ s.m k) (-(2 * -s.exponent k v)) (coord q s k)
      (gen q s.form (s.baseChange k v)) := by
    have := (gen_uTorus q s.form).qc s.form_self (Finsupp.single (k : I) 1) (s.baseChange k v)
    rw [QC] at this ⊢
    rw [coord, this, ← zpow_mul, ← s.exponent_spec]
    congr 3; ring
  have h2 := shift_mul_of_qc (facs_factors q s k) h1 (-s.exponent k v)
  rw [neg_neg, add_neg_cancel, shift_zero, mul_one] at h2
  rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, h2, inv_mul_cancel_right]

end Star

end MathlibExt.Cluster.QuantumTorusField
