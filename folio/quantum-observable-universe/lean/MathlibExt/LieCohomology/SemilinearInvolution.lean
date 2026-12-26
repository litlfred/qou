import Mathlib.Algebra.Star.SelfAdjoint
import Mathlib.LinearAlgebra.Complex.Module
import MathlibExt.LieCohomology.AlternatingInvariants
import MathlibExt.LieCohomology.FormDescent
import Mathlib.Tactic.LinearCombination

/-!
# Relative cohomology with respect to the fixed points of a semilinear involution

Let `S` be a commutative ring with an involution `star`, quadratic over the subring `R` of its
fixed points, with `2` and some `ε` with `star ε = -ε` invertible (`IsQuadratic`). The example to
keep in mind is `R = ℝ`, `S = ℂ`. Let `θ` be a `star`-semilinear involution of a Lie algebra `L`
over `S`, and `K` its fixed points, a Lie algebra over `R`. Then `L`, as a Lie algebra over `R`,
is a symmetric pair with `P = {x | θ x = -x}`, and

* `SemilinearInvolution.relCohomologyEquiv`: `Hⁿ(L, K; M)` is the module of `L`-invariant
  alternating `S`-multilinear maps `Lⁿ → M`, for an `S`-module `M` with trivial action;
* `SemilinearInvolution.relCohomologyEndEquiv`: for `L = End_S(V)`, `V` free of rank at least `n`,
  it is the module of functions from the partitions of `n` into distinct odd parts to `M`.

For `S = ℂ` and `θ X = -X^*` the subalgebra `K` is `𝔲(N)`; an indefinite Hermitian form gives
`𝔲(p, q)`.
-/

set_option autoImplicit false

namespace LieCohomology

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open Function

/-- `S` is quadratic over the fixed points `R` of its involution, and `2` is invertible. The unit
`ε` plays the role of `√-1`. -/
structure IsQuadratic (R S : Type*) [CommRing R] [CommRing S] [StarRing S] [Algebra R S]
    (ε : Sˣ) : Prop where
  star_algebraMap : ∀ r : R, star (algebraMap R S r) = algebraMap R S r
  exists_of_star_eq : ∀ s : S, star s = s → ∃ r : R, algebraMap R S r = s
  star_eps : star (ε : S) = -ε
  isUnit_two : IsUnit (2 : R)

/-- `ℂ` is quadratic over `ℝ`, with `ε = i`. -/
theorem isQuadratic_complex : IsQuadratic ℝ ℂ (Units.mk0 Complex.I Complex.I_ne_zero) where
  star_algebraMap r := Complex.conj_ofReal r
  exists_of_star_eq s hs := by
    obtain ⟨r, hr⟩ := Complex.conj_eq_iff_real.mp hs
    exact ⟨r, hr.symm⟩
  star_eps := Complex.conj_I
  isUnit_two := isUnit_iff_ne_zero.mpr two_ne_zero

/-- A semilinear involution of a Lie algebra. -/
structure SemilinearInvolution (S L : Type*) [CommRing S] [StarRing S] [LieRing L]
    [LieAlgebra S L] extends L →+ L where
  map_smul' : ∀ (s : S) (x : L), toFun (s • x) = star s • toFun x
  map_lie' : ∀ x y : L, toFun ⁅x, y⁆ = ⁅toFun x, toFun y⁆
  apply_apply' : ∀ x : L, toFun (toFun x) = x

namespace SemilinearInvolution

universe u v w

variable {R : Type u} {S : Type*} {L : Type v} [CommRing R] [CommRing S] [StarRing S] [Algebra R S]
variable [LieRing L] [LieAlgebra R L] [LieAlgebra S L] [IsScalarTower R S L]
variable (θ : SemilinearInvolution S L) {ε : Sˣ} (hq : IsQuadratic R S ε)

theorem smul (s : S) (x : L) : θ.toAddMonoidHom (s • x) = star s • θ.toAddMonoidHom x :=
  θ.map_smul' s x

theorem lie (x y : L) :
    θ.toAddMonoidHom ⁅x, y⁆ = ⁅θ.toAddMonoidHom x, θ.toAddMonoidHom y⁆ := θ.map_lie' x y

theorem invol (x : L) : θ.toAddMonoidHom (θ.toAddMonoidHom x) = x := θ.apply_apply' x

include hq in
theorem smul_base (r : R) (x : L) : θ.toAddMonoidHom (r • x) = r • θ.toAddMonoidHom x := by
  rw [← algebraMap_smul S r x, θ.smul, hq.star_algebraMap, algebraMap_smul]

/-- The fixed points of `θ`, a Lie algebra over `R`. -/
def fixed : LieSubalgebra R L where
  carrier := {x | θ.toAddMonoidHom x = x}
  add_mem' {x y} hx hy := by
    change θ.toAddMonoidHom (x + y) = x + y
    rw [map_add]; exact congrArg₂ _ hx hy
  zero_mem' := map_zero _
  smul_mem' r x hx := (θ.smul_base hq r x).trans (congrArg _ hx)
  lie_mem' {x y} hx hy := (θ.lie x y).trans (congrArg₂ _ hx hy)

/-- The elements with `θ x = -x`. -/
def antifixed : Submodule R L where
  carrier := {x | θ.toAddMonoidHom x = -x}
  add_mem' {x y} hx hy := by
    change θ.toAddMonoidHom (x + y) = -(x + y)
    rw [map_add, neg_add]; exact congrArg₂ _ hx hy
  zero_mem' := by change θ.toAddMonoidHom 0 = -0; simp
  smul_mem' r x hx := by
    change θ.toAddMonoidHom (r • x) = -(r • x)
    rw [θ.smul_base hq, ← smul_neg]; exact congrArg _ hx

theorem mem_fixed {x : L} : x ∈ θ.fixed hq ↔ θ.toAddMonoidHom x = x := Iff.rfl

theorem mem_antifixed {x : L} : x ∈ θ.antifixed hq ↔ θ.toAddMonoidHom x = -x := Iff.rfl

include hq in
theorem star_eps_inv : star ((ε⁻¹ : Sˣ) : S) = -((ε⁻¹ : Sˣ) : S) := by
  have h : star (ε : S) * star ((ε⁻¹ : Sˣ) : S) = 1 := by
    rw [← star_mul', Units.mul_inv, star_one]
  rw [hq.star_eps] at h
  calc star ((ε⁻¹ : Sˣ) : S) = ((ε⁻¹ : Sˣ) : S) * (ε * star ((ε⁻¹ : Sˣ) : S)) := by
        rw [← mul_assoc, Units.inv_mul, one_mul]
    _ = -((ε⁻¹ : Sˣ) : S) := by
        rw [show (ε : S) * star ((ε⁻¹ : Sˣ) : S) = -1 by linear_combination -h, mul_neg_one]

/-- `ε` exchanges the two parts. -/
theorem eps_smul_mem_fixed {x : L} (hx : x ∈ θ.antifixed hq) : (ε : S) • x ∈ θ.fixed hq := by
  rw [mem_fixed, θ.smul, hq.star_eps, (θ.mem_antifixed hq).1 hx, smul_neg, neg_smul, neg_neg]

theorem eps_inv_smul_mem_antifixed {x : L} (hx : x ∈ θ.fixed hq) :
    ((ε⁻¹ : Sˣ) : S) • x ∈ θ.antifixed hq := by
  rw [mem_antifixed, θ.smul, star_eps_inv hq, (θ.mem_fixed hq).1 hx, neg_smul]

/-- `x = p + ε q` with `p = (x - θ x)/2` and `q = ε⁻¹ (x + θ x)/2` in `P`; here `c = 1/2`. -/
def partP (c : R) : L →ₗ[R] θ.antifixed hq where
  toFun x := ⟨c • (x - θ.toAddMonoidHom x), by
    rw [mem_antifixed, θ.smul_base hq, map_sub, θ.invol, ← smul_neg, neg_sub]⟩
  map_add' x y := Subtype.ext <| by
    change c • (x + y - θ.toAddMonoidHom (x + y)) =
      c • (x - θ.toAddMonoidHom x) + c • (y - θ.toAddMonoidHom y)
    rw [map_add]; module
  map_smul' r x := Subtype.ext <| by
    change c • (r • x - θ.toAddMonoidHom (r • x)) = r • c • (x - θ.toAddMonoidHom x)
    rw [θ.smul_base hq]; module

/-- The second component, see `partP`. -/
def partQ (c : R) : L →ₗ[R] θ.antifixed hq where
  toFun x := ⟨((ε⁻¹ : Sˣ) : S) • c • (x + θ.toAddMonoidHom x),
    θ.eps_inv_smul_mem_antifixed hq (by
      rw [mem_fixed, θ.smul_base hq, map_add, θ.invol, add_comm])⟩
  map_add' x y := Subtype.ext <| by
    change ((ε⁻¹ : Sˣ) : S) • c • (x + y + θ.toAddMonoidHom (x + y)) =
      ((ε⁻¹ : Sˣ) : S) • c • (x + θ.toAddMonoidHom x) +
        ((ε⁻¹ : Sˣ) : S) • c • (y + θ.toAddMonoidHom y)
    rw [map_add, ← smul_add, ← smul_add]; congr 2; abel
  map_smul' r x := Subtype.ext <| by
    change ((ε⁻¹ : Sˣ) : S) • c • (r • x + θ.toAddMonoidHom (r • x)) =
      r • ((ε⁻¹ : Sˣ) : S) • c • (x + θ.toAddMonoidHom x)
    rw [θ.smul_base hq, ← smul_add, smul_comm c r, smul_comm _ r]

theorem coe_partP (c : R) (x : L) : (θ.partP hq c x : L) = c • (x - θ.toAddMonoidHom x) := rfl

theorem coe_partQ (c : R) (x : L) :
    (θ.partQ hq c x : L) = ((ε⁻¹ : Sˣ) : S) • c • (x + θ.toAddMonoidHom x) := rfl

theorem partP_add_partQ {c : R} (hc : 2 * c = 1) (x : L) :
    (θ.partP hq c x : L) + (ε : S) • (θ.partQ hq c x : L) = x := by
  rw [coe_partP, coe_partQ, smul_smul, Units.mul_inv, one_smul, ← smul_add]
  have : x - θ.toAddMonoidHom x + (x + θ.toAddMonoidHom x) = (2 : R) • x := by
    rw [two_smul]; abel
  rw [this, smul_smul, mul_comm c, hc, one_smul]

theorem partP_of_mem {c : R} (hc : 2 * c = 1) (y : θ.antifixed hq) : θ.partP hq c y = y := by
  refine Subtype.ext ?_
  rw [coe_partP, (θ.mem_antifixed hq).1 y.2, sub_neg_eq_add, ← two_smul R (y : L), smul_smul,
    mul_comm, hc, one_smul]

theorem partQ_of_mem {c : R} (y : θ.antifixed hq) : θ.partQ hq c y = 0 := by
  refine Subtype.ext ?_
  rw [coe_partQ, (θ.mem_antifixed hq).1 y.2, add_neg_cancel, smul_zero, smul_zero]; rfl

theorem partQ_eps (c : R) (x : L) : θ.partQ hq c ((ε : S) • x) = θ.partP hq c x := by
  refine Subtype.ext ?_
  rw [coe_partQ, coe_partP, θ.smul, hq.star_eps, neg_smul, ← sub_eq_add_neg, ← smul_sub,
    smul_comm c, smul_smul, Units.inv_mul, one_smul]

include hq in
theorem exists_sq : ∃ e : R, algebraMap R S e = (ε : S) * ε :=
  hq.exists_of_star_eq _ (by rw [star_mul', hq.star_eps, neg_mul_neg])

theorem partP_eps (c : R) {e : R} (he : algebraMap R S e = (ε : S) * ε) (x : L) :
    θ.partP hq c ((ε : S) • x) = e • θ.partQ hq c x := by
  refine Subtype.ext ?_
  rw [Submodule.coe_smul, coe_partQ, coe_partP, θ.smul, hq.star_eps, neg_smul, sub_neg_eq_add,
    ← smul_add, ← algebraMap_smul S e, he, smul_smul, mul_assoc, Units.mul_inv, mul_one,
    smul_comm c]

include hq in
/-- Every scalar is `a + ε b` with `a` and `b` in `R`. -/
theorem exists_decomp (s : S) :
    ∃ a b : R, s = algebraMap R S a + algebraMap R S b * ε := by
  obtain ⟨c, hc⟩ := hq.isUnit_two.exists_right_inv
  have hc' : 2 * algebraMap R S c = 1 := by
    rw [← map_ofNat (algebraMap R S) 2, ← map_mul, hc, map_one]
  obtain ⟨a, ha⟩ := hq.exists_of_star_eq (algebraMap R S c * (s + star s)) (by
    rw [star_mul', hq.star_algebraMap, star_add, star_star, add_comm])
  obtain ⟨b, hb⟩ := hq.exists_of_star_eq (algebraMap R S c * ((s - star s) * (ε⁻¹ : Sˣ))) (by
    rw [star_mul', star_mul', hq.star_algebraMap, star_sub, star_star, star_eps_inv hq]; ring)
  refine ⟨a, b, ?_⟩
  rw [ha, hb]
  have h : ((ε⁻¹ : Sˣ) : S) * ε = 1 := Units.inv_mul ε
  linear_combination (-s) * hc' - algebraMap R S c * (s - star s) * h

/-- `P` is an `R`-form of `L`. -/
theorem isBaseChange : IsBaseChange S (θ.antifixed hq).subtype := by
  obtain ⟨c, hc⟩ := hq.isUnit_two.exists_right_inv
  obtain ⟨e, he⟩ := exists_sq hq
  refine IsBaseChange.of_lift_unique _ fun Q _ _ _ _ g => ?_
  let T : L →ₗ[R] Q := g ∘ₗ θ.partP hq c +
    ((ε : S) • LinearMap.id : Q →ₗ[S] Q).restrictScalars R ∘ₗ g ∘ₗ θ.partQ hq c
  have hT : ∀ x, T x = g (θ.partP hq c x) + (ε : S) • g (θ.partQ hq c x) := fun _ => rfl
  have hε : ∀ x, T ((ε : S) • x) = (ε : S) • T x := fun x => by
    rw [hT, hT, partP_eps _ hq c he, partQ_eps, map_smul, smul_add, smul_smul, ← he,
      algebraMap_smul, add_comm]
  refine ⟨{ T with map_smul' := fun s x => ?_ }, ?_, ?_⟩
  · obtain ⟨a, b, rfl⟩ := exists_decomp hq s
    change T _ = _ • T x
    rw [RingHom.id_apply, add_smul, mul_smul, algebraMap_smul, algebraMap_smul, map_add,
      map_smul, map_smul, hε,
      add_smul, mul_smul, algebraMap_smul, algebraMap_smul]
  · ext y
    change T y = g y
    rw [hT, θ.partP_of_mem hq hc, θ.partQ_of_mem hq, map_zero, smul_zero, add_zero]
  · intro g' hg'
    ext x
    have h : ∀ y : θ.antifixed hq, g' y = g y := fun y => LinearMap.congr_fun hg' y
    change g' x = T x
    rw [hT, ← h, ← h, ← map_smul, ← map_add, θ.partP_add_partQ hq hc]

/-- `K` spans `L` over `S`. -/
theorem span_fixed : Submodule.span S (θ.fixed hq : Set L) = ⊤ := by
  obtain ⟨c, hc⟩ := hq.isUnit_two.exists_right_inv
  refine eq_top_iff.mpr fun x _ => ?_
  have h : ∀ y : θ.antifixed hq, (y : L) ∈ Submodule.span S (θ.fixed hq : Set L) := fun y => by
    have := Submodule.smul_mem _ ((ε⁻¹ : Sˣ) : S)
      (Submodule.subset_span (s := (θ.fixed hq : Set L)) (θ.eps_smul_mem_fixed hq y.2))
    rwa [smul_smul, Units.inv_mul, one_smul] at this
  rw [← θ.partP_add_partQ hq hc x]
  exact add_mem (h _) (Submodule.smul_mem _ _ (h _))

variable {M : Type w} [AddCommGroup M] [Module R M] [Module S M] [IsScalarTower R S M]
variable [LieRingModule L M] [LieModule R L M]
variable {G : Type*} (T : Symmetries R L M G)

omit [Module S M] [IsScalarTower R S M] [LieModule R L M] in
/-- `L = K ⊕ P` is a symmetric pair, for symmetries that commute with `θ`. -/
theorem isSymmetricPair
    (hT : ∀ g x, T.onLie g (θ.toAddMonoidHom x) = θ.toAddMonoidHom (T.onLie g x)) :
    IsSymmetricPair (θ.fixed hq) (θ.antifixed hq) T where
  isCompl := by
    obtain ⟨c, hc⟩ := hq.isUnit_two.exists_right_inv
    refine ⟨Submodule.disjoint_def.mpr fun x hx hx' => ?_, codisjoint_iff.mpr ?_⟩
    · have h : x = -x := ((θ.mem_fixed hq).1 hx).symm.trans ((θ.mem_antifixed hq).1 hx')
      have h' : (2 : R) • x = 0 := by rw [two_smul]; nth_rw 1 [h]; exact neg_add_cancel x
      rw [← one_smul R x, ← hc, mul_comm, mul_smul, h', smul_zero]
    · refine eq_top_iff.mpr fun x _ => ?_
      rw [← θ.partP_add_partQ hq hc x, add_comm]
      exact Submodule.add_mem_sup (θ.eps_smul_mem_fixed hq (θ.partQ hq c x).2) (θ.partP hq c x).2
  lie_KP x hx y hy := by
    rw [mem_antifixed, θ.lie, (θ.mem_fixed hq).1 hx, (θ.mem_antifixed hq).1 hy, lie_neg]
  lie_PP x hx y hy := by
    rw [mem_fixed, θ.lie, (θ.mem_antifixed hq).1 hx, (θ.mem_antifixed hq).1 hy, lie_neg, neg_lie,
      neg_neg]
  symm_K g x hx := by rw [mem_fixed, ← hT, (θ.mem_fixed hq).1 hx]
  symm_P g x hx := by rw [mem_antifixed, ← hT, (θ.mem_antifixed hq).1 hx, map_neg]

variable [LieModule.IsTrivial L M]

omit [Module S M] [IsScalarTower R S M] in
include hq in
theorem eq_zero_of_two_nsmul (x : M) (h : (2 : ℕ) • x = 0) : x = 0 := by
  obtain ⟨c, hc⟩ := hq.isUnit_two.exists_right_inv
  rw [← one_smul R x, ← hc, mul_comm, mul_smul, two_smul, ← two_nsmul, h, smul_zero]

/-- **Cohomology relative to the fixed points of a semilinear involution**, with trivial
coefficients in an `S`-module: it is the module of `L`-invariant alternating forms over `S`. -/
noncomputable def relCohomologyEquiv (n : ℕ)
    (hT : ∀ g x, T.onLie g (θ.toAddMonoidHom x) = θ.toAddMonoidHom (T.onLie g x))
    (hsymm : ∀ g, ∀ F ∈ lieInvariantForms S L M n, ∀ X : Fin n → L,
      T.onMod g (F fun i => T.onLie g (X i)) = F X) :
    relCohomology (θ.fixed hq) T n ≃ₗ[R] lieInvariantForms S L M n :=
  (θ.isSymmetricPair hq T hT).relCohomologyEquivInvariant n
    (fun g F hF p => hsymm g F hF fun i => (p i : L)) (θ.span_fixed hq) (θ.isBaseChange hq)
    (eq_zero_of_two_nsmul hq)

end SemilinearInvolution

/-! ## Endomorphisms -/

section End

universe u v w

theorem lieInvariantForms_end (S V M : Type*) [CommRing S] [AddCommGroup V] [Module S V]
    [AddCommGroup M] [Module S M] (n : ℕ) :
    lieInvariantForms S (Module.End S V) M n = altInvariants S V M (Fin n) := by
  ext F
  refine forall_congr' fun y => ?_
  rw [AlternatingMap.ext_iff]
  exact forall_congr' fun X => by rw [sumUpdate_apply]; rfl

variable {R : Type u} {S : Type*} {V : Type v} [CommRing R] [CommRing S] [StarRing S] [Algebra R S]
variable [AddCommGroup V] [Module S V] [Module R V] [IsScalarTower R S V]
variable {ε : Sˣ} (hq : IsQuadratic R S ε) (θ : SemilinearInvolution S (Module.End S V))
variable {M : Type w} [AddCommGroup M] [Module R M] [Module S M] [IsScalarTower R S M]
variable [LieRingModule (Module.End S V) M] [LieModule R (Module.End S V) M]
variable [LieModule.IsTrivial (Module.End S V) M]
variable {G : Type*} (T : Symmetries R (Module.End S V) M G)

/-- **The complex place, in general form.** Let `V` be free over `S` with a basis of at least `n`
elements, and let `K ⊆ End_S(V)` be the fixed points of a semilinear Lie involution `θ`. Let the
symmetries act by inner automorphisms commuting with `θ`, and trivially on `M`. Then
`Hⁿ(End_S(V), K, T; M)` is the module of functions to `M` from the partitions of `n` into distinct
odd parts. -/
noncomputable def SemilinearInvolution.relCohomologyEndEquiv {ι : Type*} [Fintype ι]
    [DecidableEq ι] (b : Module.Basis ι S V) (n : ℕ) (e : Fin n ↪ ι)
    (hT : ∀ g x, T.onLie g (θ.toAddMonoidHom x) = θ.toAddMonoidHom (T.onLie g x))
    (hinner : ∀ g, ∃ u : (Module.End S V)ˣ, ∀ X, T.onLie g X = u * X * (u⁻¹ : (Module.End S V)ˣ))
    (hmod : ∀ g m, T.onMod g m = m) :
    relCohomology (θ.fixed hq) T n ≃ₗ[R] (OddDistinct (Fintype.card (Fin n)) → M) :=
  (θ.relCohomologyEquiv hq T n hT fun g F hF X => by
      obtain ⟨u, hu⟩ := hinner g
      rw [lieInvariantForms_end] at hF
      simp only [hu, hmod]
      exact IsInvariant.conj b e hF u X).trans <|
    ((LinearEquiv.ofEq _ _ (lieInvariantForms_end S V M n)).trans
      (altInvariantEquivPartition b e
        (SemilinearInvolution.eq_zero_of_two_nsmul hq))).restrictScalars R

end End

end LieCohomology
