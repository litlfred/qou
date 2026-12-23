import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import MathlibExt.LieCohomology.CountDimension
import MathlibExt.LieCohomology.StarAlgebra

/-!
# Places over a commutative ring

Let `R` be a commutative ring and `S` a commutative `R`-algebra with an involution. A linear map
`re : S → R` makes `S` a *place* over `R` (`IsPlace re`) if `re 1 = 1` and `2 re(s) = s + s*`, the
number `2` is a unit in `R`, and the involution is trivial or changes the sign of some unit `ε`.

In the first case `S = R` (`IsPlace.bijective_of_trivial`). In the second case `S = R ⊕ R ε` is a quadratic
extension of `R` (`IsPlace.isQuadratic`, `IsPlace.equivProd`). The rank of `S` tells the two cases apart.
The fields `ℝ` and `ℂ` with their real parts are examples over `ℝ`.

Let `V` be a free `S`-module with a finite basis. An involution of `End_S(V)` for which this basis is a star
basis (`IsStarBasis`) is the conjugate transpose. `IsPlace.hasCount` counts the alternating forms on the
self-adjoint elements of `End_S(V)` that are invariant under the unitary elements and under the
skew-adjoint elements.
-/

set_option autoImplicit false

namespace LieCohomology

open Finset

universe u

variable {R S : Type*} [CommRing R] [CommRing S] [StarRing S] [Algebra R S]

/-- The inverse of a skew unit is skew. -/
theorem star_inv_of_skew {S : Type*} [CommRing S] [StarRing S] {ε : Sˣ} (hε : star (ε : S) = -ε) : star ((ε⁻¹ : Sˣ) : S) = -((ε⁻¹ : Sˣ) : S) := by
  have h1 : star ((ε⁻¹ : Sˣ) : S) * -(ε : S) = 1 := by
    rw [← hε, ← star_mul, ε.mul_inv, star_one]
  rw [mul_neg, ← neg_mul] at h1
  exact neg_eq_iff_eq_neg.mp (Units.eq_inv_of_mul_eq_one_left ((mul_comm _ _).trans h1))

/-- `S` is a place over `R`, with real part `re`: it is `R` itself, or a quadratic extension of `R` with
its involution. -/
structure IsPlace (re : S →ₗ[R] R) : Prop where
  map_one : re 1 = 1
  two_mul_re : ∀ s, 2 * algebraMap R S (re s) = s + star s
  isUnit_two : IsUnit (2 : R)
  trivial_or_skew : (∀ s : S, star s = s) ∨ ∃ ε : Sˣ, star (ε : S) = -ε

namespace IsPlace

variable {re : S →ₗ[R] R} (h : IsPlace re)
include h

theorem re_algebraMap (r : R) : re (algebraMap R S r) = r := by
  rw [Algebra.algebraMap_eq_smul_one, map_smul, h.map_one, smul_eq_mul, mul_one]

theorem two_mul_injective {s t : S} (hst : 2 * s = 2 * t) : s = t := by
  have h2 : IsUnit (2 : S) := by
    have := h.isUnit_two.map (algebraMap R S)
    rwa [map_ofNat] at this
  exact h2.mul_left_cancel hst

theorem star_algebraMap (r : R) : star (algebraMap R S r) = algebraMap R S r := by
  have h1 := h.two_mul_re (algebraMap R S r)
  rw [h.re_algebraMap, two_mul] at h1
  exact (add_left_cancel h1).symm

theorem algebraMap_re {s : S} (hs : star s = s) : algebraMap R S (re s) = s :=
  h.two_mul_injective (by rw [h.two_mul_re, hs, two_mul])

theorem re_star (s : S) : re (star s) = re s := by
  have h1 : algebraMap R S (re (star s)) = algebraMap R S (re s) :=
    h.two_mul_injective (by rw [h.two_mul_re, h.two_mul_re, star_star, add_comm])
  rw [← h.re_algebraMap (re (star s)), h1, h.re_algebraMap]

theorem re_eq_zero {s : S} (hs : star s = -s) : re s = 0 := by
  have h1 : algebraMap R S (re s) = 0 :=
    h.two_mul_injective (by rw [h.two_mul_re, hs, add_neg_cancel, mul_zero])
  rw [← h.re_algebraMap (re s), h1, map_zero]

/-- A place with trivial involution is `R`. -/
theorem bijective_of_trivial (ht : ∀ s : S, star s = s) : Function.Bijective (algebraMap R S) :=
  ⟨fun a b hab => by rw [← h.re_algebraMap a, hab, h.re_algebraMap],
    fun s => ⟨re s, h.algebraMap_re (ht s)⟩⟩

/-- A place with a skew unit is a quadratic extension. -/
theorem isQuadratic {ε : Sˣ} (hε : star (ε : S) = -ε) : IsQuadratic R S ε where
  star_algebraMap := h.star_algebraMap
  exists_of_star_eq s hs := ⟨re s, h.algebraMap_re hs⟩
  star_eps := hε
  isUnit_two := h.isUnit_two

/-- The coordinates for the basis `1, ε`. -/
theorem re_add_re_mul {ε : Sˣ} (hε : star (ε : S) = -ε) (s : S) :
    algebraMap R S (re s) + algebraMap R S (re (((ε⁻¹ : Sˣ) : S) * s)) * ε = s :=
  h.two_mul_injective (by
    rw [mul_add, ← mul_assoc, h.two_mul_re, h.two_mul_re, star_mul', star_inv_of_skew hε, add_mul,
      mul_right_comm, ε.inv_mul, one_mul, neg_mul, neg_mul, mul_right_comm, ε.inv_mul]
    ring)

/-- A place with a skew unit `ε` is `R ⊕ R ε`. -/
def equivProd {ε : Sˣ} (hε : star (ε : S) = -ε) : S ≃ₗ[R] R × R where
  toFun s := (re s, re (((ε⁻¹ : Sˣ) : S) * s))
  map_add' s t := by rw [mul_add, map_add, map_add]; rfl
  map_smul' r s := by rw [mul_smul_comm, map_smul, map_smul]; rfl
  invFun p := algebraMap R S p.1 + algebraMap R S p.2 * ε
  left_inv := h.re_add_re_mul hε
  right_inv p := by
    have h1 : ((ε⁻¹ : Sˣ) : S) * (algebraMap R S p.1 + algebraMap R S p.2 * ε) =
        p.1 • ((ε⁻¹ : Sˣ) : S) + algebraMap R S p.2 := by
      rw [mul_add, mul_left_comm, ε.inv_mul, mul_one, Algebra.smul_def, mul_comm]
    refine Prod.ext ?_ ?_
    · change re (algebraMap R S p.1 + algebraMap R S p.2 * ε) = p.1
      rw [map_add, h.re_algebraMap, ← Algebra.smul_def, map_smul, h.re_eq_zero hε, smul_zero, add_zero]
    · change re (((ε⁻¹ : Sˣ) : S) * (algebraMap R S p.1 + algebraMap R S p.2 * ε)) = p.2
      rw [h1, map_add, map_smul, h.re_eq_zero (star_inv_of_skew hε), smul_zero, zero_add, h.re_algebraMap]

theorem finrank_eq_one [Nontrivial R] (ht : ∀ s : S, star s = s) : Module.finrank R S = 1 :=
  (LinearEquiv.ofBijective (Algebra.linearMap R S) (h.bijective_of_trivial ht)).finrank_eq.symm.trans
    (Module.finrank_self R)

theorem finrank_ne_one [Nontrivial R] {ε : Sˣ} (hε : star (ε : S) = -ε) : ¬Module.finrank R S = 1 := by
  rw [(h.equivProd hε).finrank_eq, Module.finrank_prod, Module.finrank_self]
  decide

end IsPlace

/-! ## Star bases -/

variable {V : Type u} [AddCommGroup V] [Module S V] [Module R V] [IsScalarTower R S V]
variable [StarRing (Module.End S V)] {κ : Type*}

/-- The involution of `End_S(V)` is the conjugate transpose in the basis `b`. -/
def IsStarBasis (b : Module.Basis κ S V) : Prop :=
  ∀ (X : Module.End S V) i j, b.repr (star X (b j)) i = star (b.repr (X (b i)) j)

variable {b : Module.Basis κ S V}

namespace IsStarBasis

variable (hb : IsStarBasis b)
include hb

omit [Algebra R S] [Module R V] [IsScalarTower R S V] in
theorem starModule : StarModule S (Module.End S V) := ⟨fun s X => b.ext fun j =>
  b.repr.injective (Finsupp.ext fun i => by
    rw [hb, LinearMap.smul_apply, LinearMap.smul_apply, map_smul, map_smul, Finsupp.smul_apply,
      Finsupp.smul_apply, hb, smul_eq_mul, smul_eq_mul, star_mul'])⟩

theorem starModule_base [StarRing R] [TrivialStar R] {re : S →ₗ[R] R} (h : IsPlace re) :
    StarModule R (Module.End S V) := ⟨fun r X => by
  have h1 : ∀ Y : Module.End S V, r • Y = algebraMap R S r • Y := fun Y =>
    LinearMap.ext fun x => (algebraMap_smul S r (Y x)).symm
  have := hb.starModule
  rw [star_trivial r, h1, h1, star_smul, h.star_algebraMap]⟩

end IsStarBasis

/-- If `S = R`, every `R`-linear map is `S`-linear. -/
def endRestrictScalars (hs : Function.Surjective (algebraMap R S)) :
    Module.End S V ≃ₐ[R] Module.End R V where
  toFun X := X.restrictScalars R
  invFun X :=
    { toFun := X
      map_add' := X.map_add
      map_smul' := fun z x => by
        obtain ⟨r, rfl⟩ := hs z
        rw [RingHom.id_apply, algebraMap_smul, algebraMap_smul, X.map_smul] }
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl
  map_add' _ _ := rfl
  commutes' _ := rfl

/-- At a place with trivial involution, a star basis is an orthonormal basis of a symmetric form for
which the involution is the adjoint. -/
theorem IsStarBasis.exists_isOrthonormalBasis [Fintype κ] [DecidableEq κ] (hb : IsStarBasis b)
    (hs : Function.Bijective (algebraMap R S)) (ht : ∀ s : S, star s = s) :
    ∃ (B : LinearMap.BilinForm R V) (c : Module.Basis κ R V), IsOrthonormalBasis B c ∧
      ∀ (X : Module.End S V) x y, B (endRestrictScalars hs.2 X x) y =
        B x (endRestrictScalars hs.2 (star X) y) := by
  let f : S ≃+* R := (RingEquiv.ofBijective (algebraMap R S) hs).symm
  have hf : ∀ s, algebraMap R S (f s) = s := (RingEquiv.ofBijective (algebraMap R S) hs).apply_symm_apply
  let c : Module.Basis κ R V := b.mapCoeffs f fun s x => by rw [← algebraMap_smul S (f s) x, hf]
  have hc : ∀ i, c i = b i := fun i => b.mapCoeffs_apply f _ i
  have hr : ∀ x i, algebraMap R S (c.repr x i) = b.repr x i := fun x i => hf _
  let B : LinearMap.BilinForm R V := ∑ k, (LinearMap.mul R R).compl₁₂ (c.coord k) (c.coord k)
  have hB : ∀ x y, B x y = ∑ k, c.repr x k * c.repr y k := fun x y => by
    simp only [B, LinearMap.sum_apply]
    rfl
  have h1 : ∀ x j, B x (c j) = c.repr x j := fun x j => by
    rw [hB, sum_eq_single j, c.repr_self, Finsupp.single_eq_same, mul_one]
    · intro k _ hk
      rw [c.repr_self, Finsupp.single_eq_of_ne hk, mul_zero]
    · exact fun h => absurd (mem_univ j) h
  have h2 : ∀ j y, B (c j) y = c.repr y j := fun j y => by
    rw [← h1, hB, hB]
    exact sum_congr rfl fun k _ => mul_comm _ _
  refine ⟨B, c, fun i j => ?_, fun X x y => ?_⟩
  · rw [h1, c.repr_self, Finsupp.single_apply]
  · have h3 : B.compl₁₂ (endRestrictScalars hs.2 X) LinearMap.id =
        B.compl₁₂ LinearMap.id (endRestrictScalars hs.2 (star X)) := by
      refine c.ext fun i => c.ext fun j => hs.1 ?_
      change algebraMap R S (B (X (c i)) (c j)) = algebraMap R S (B (c i) (star X (c j)))
      rw [h1, h2, hr, hr, hc, hc, hb, ht]
    exact LinearMap.congr_fun₂ h3 x y

/-! ## The count at one place -/

variable (R S) in
/-- The power series that counts the invariant forms at a place: `realSeries` if `S = R`, and
`complexSeries` if `S` is a quadratic extension. -/
noncomputable def placeSeries (N : ℕ) : PowerSeries ℕ :=
  if Module.finrank R S = 1 then realSeries N else complexSeries N

variable [StarRing R] [TrivialStar R] [StarModule R (Module.End S V)] [Fintype κ] [DecidableEq κ]

/-- **The count at one place.** The values of the forms are in modules over any commutative `R`-algebra
`T` that receives `S`. -/
theorem IsPlace.hasCount [Nontrivial R] {re : S →ₗ[R] R} (h : IsPlace re) (hb : IsStarBasis b)
    {T : Type*} [CommRing T] [Algebra R T] (f : S →ₐ[R] T) {N : ℕ} (hN : N ≤ Fintype.card κ) :
    HasCount T (commDer R (Module.End S V)) (unitarySubst R (Module.End S V)) N
      (placeSeries R S N) := by
  rw [placeSeries]
  rcases h.trivial_or_skew with ht | ⟨ε, hε⟩
  · rw [if_pos (h.finrank_eq_one ht)]
    obtain ⟨B, c, hc, hs⟩ := hb.exists_isOrthonormalBasis (h.bijective_of_trivial ht) ht
    exact hasCount_herm_symmetric T hc h.isUnit_two _ hs hN
  · rw [if_neg (h.finrank_ne_one hε)]
    have := hb.starModule
    exact (hasCount_herm_quadratic (h.isQuadratic hε) b hN).of_algHom f

end LieCohomology
