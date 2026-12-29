import MathlibExt.RelativeCycles
import MathlibExt.FundamentalClass
import QOU.Transcendental.MathlibExt.SimplexConstant

/-!
# Dimension zero

`MathlibExt.FundamentalClass` treats manifolds of dimension `n + 1`. In dimension `0` the same statements
hold, and for more spaces. Let `X` be a totally disconnected space and `k` a commutative ring.

* `H_i(X, X ∖ K; k) = 0` for `i > 0` and every `K ⊆ X` (`isZero_pos`), and `H_i(X; k) = 0` for `i > 0`
  (`vanishing_above_zero`).
* `H_0(X, X ∖ x; k)` is free of rank one on the class of the point `x` (`bijective_smul_point`).
* If `X` is finite, any choice of classes `μ x ∈ H_0(X, X ∖ x; k)` comes from exactly one class of
  `H_0(X; k)` (`fundamental_class_zero`). When each `μ x` is a generator this is the fundamental class.

A space locally homeomorphic to a point, that is to a real vector space of dimension `0`, is discrete, and
it is finite if it is compact, so this covers closed manifolds of dimension `0`
(`discrete_of_locally_point`).

**Why.** Every singular simplex is constant. So the boundary from degree `n + 1` to degree `n` is `0` for
even `n` and carries the constant simplex at `x` to the constant simplex at `x` for odd `n`. Hence no
class survives in positive degree, and in degree `0` nothing is a boundary: the class of a chain
relative to `X ∖ K` is `0` exactly when the chain misses `K`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.DimensionZero

open Set CategoryTheory CategoryTheory.Limits Finsupp MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains
  MathlibExt.RelativeChains MathlibExt.TripleChains MathlibExt.SingularAffine
  MathlibExt.SingularNaturality MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology
  MathlibExt.RelativeCycles MathlibExt.FundamentalClass

variable {k : Type} [CommRing k] {X : Type} [TopologicalSpace X]

/-- The constant simplex at a point. -/
def cst (n : ℕ) (x : X) : (singular X).S n := (ContinuousMap.const _ x : C(Δ n, X))

/-- The base point of a simplex. -/
def pt {n : ℕ} (σ : (singular X).S n) : X := (show C(Δ n, X) from σ) (vert n 0)

theorem inS_cst {A : Set X} {n : ℕ} {x : X} : (inS A).P (cst n x) ↔ x ∈ A :=
  ⟨fun ⟨_, h⟩ => h ⟨vert n 0, rfl⟩, fun h => ⟨(), by rintro _ ⟨t, rfl⟩; exact h⟩⟩

theorem sbd_cst (n : ℕ) (x : X) : sbd n (single (cst (n + 1) x) (1 : k)) =
    (if Even n then (0 : k) else 1) • single (cst n x) 1 := by
  rw [sbd_single]
  have h : ∀ i : Fin (n + 2), (singular X).act (fv n i) (cst (n + 1) x) = cst n x := fun _ => rfl
  simp only [h]
  rw [← Finset.sum_smul, Fin.sum_neg_one_pow]
  simp [Nat.even_add]

variable [TotallyDisconnectedSpace X]

theorem eq_cst {n : ℕ} (σ : (singular X).S n) : σ = cst n (pt σ) :=
  SimplexConstant.eq_const (show C(Δ n, X) from σ) (vert n 0)

/-- Replace each simplex by the constant simplex of the next dimension at the same point. -/
def up (n : ℕ) : SC (singular X) k n →ₗ[k] SC (singular X) k (n + 1) :=
  lmapDomain k k fun σ => cst (n + 1) (pt σ)

omit [TotallyDisconnectedSpace X] in
theorem up_cst (n : ℕ) (x : X) : up n (single (cst n x) (1 : k)) = single (cst (n + 1) x) 1 :=
  mapDomain_single

/-- Two linear maps of chains agree if they agree on constant simplices. -/
theorem ext_cst {n : ℕ} {N : Type*} [AddCommMonoid N] [Module k N]
    {f g : SC (singular X) k n →ₗ[k] N}
    (h : ∀ x, f (single (cst n x) 1) = g (single (cst n x) 1)) : f = g :=
  Finsupp.lhom_ext' fun σ => LinearMap.ext_ring (by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, lsingle_apply, eq_cst σ]; exact h _)

theorem sbd_even {n : ℕ} (hn : Even n) (y : SC (singular X) k (n + 1)) : sbd n y = 0 := by
  have : sbd (A := singular X) (k := k) n = 0 := ext_cst fun x => by
    rw [sbd_cst, if_pos hn, zero_smul, LinearMap.zero_apply]
  rw [this, LinearMap.zero_apply]

theorem sbd_up {n : ℕ} (hn : ¬ Even n) (y : SC (singular X) k n) : sbd n (up n y) = y := by
  have : (sbd (A := singular X) (k := k) n).comp (up n) = LinearMap.id := ext_cst fun x => by
    rw [LinearMap.comp_apply, up_cst, sbd_cst, if_neg hn, one_smul, LinearMap.id_apply]
  exact LinearMap.congr_fun this y

theorem up_sbd {n : ℕ} (hn : ¬ Even n) (y : SC (singular X) k (n + 1)) : up n (sbd n y) = y := by
  have : (up n).comp (sbd (A := singular X) (k := k) n) = LinearMap.id := ext_cst fun x => by
    rw [LinearMap.comp_apply, sbd_cst, if_neg hn, one_smul, up_cst, LinearMap.id_apply]
  exact LinearMap.congr_fun this y

theorem up_mem {A : Set X} {n : ℕ} {y : SC (singular X) k n} (hy : y ∈ onSet (inS A) n) :
    up n y ∈ onSet (k := k) (inS A) (n + 1) :=
  map_mem_Csm _ (fun σ hσ => by
    rw [eq_cst σ] at hσ ⊢
    rw [up_cst]
    exact single_mem_supported k _ (inS_cst.2 (inS_cst.1 hσ))) hy

/-- **The homology of a totally disconnected space relative to any subset vanishes in positive
degrees.** -/
theorem isZero_pos (K : Set X) {i : ℕ} (hi : 0 < i) : IsZero (relHS k X Kᶜ i) := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hi.ne'
  refine ModuleCat.isZero_iff_subsingleton.2 (subsingleton_of_forall_eq 0 fun α => ?_)
  obtain ⟨y, rfl⟩ := cls_surjective _ _ α
  by_cases hj : Even j
  · refine (cls_eq_zero_iff _ y).2 ⟨up _ y.1, ?_⟩
    rw [sbd_up (by rw [Nat.succ_eq_add_one, Nat.even_add_one, not_not]; exact hj), sub_self]
    exact Submodule.zero_mem _
  · refine cls_eq_zero_of_mem _ y ?_
    rw [← up_sbd hj y.1]
    exact up_mem y.2

/-- **In degree `0` nothing is a boundary.** -/
theorem cls_zero_iff (K : Set X) (y : relCycles (onSetCpx k (inS Kᶜ)) 0) :
    cls (onSetCpx k (inS Kᶜ)) 0 y = 0 ↔ (y : SC (singular X) k 0) ∈ onSet (inS Kᶜ) 0 := by
  rw [cls_eq_zero_iff]
  constructor
  · rintro ⟨w, hw⟩
    rwa [sbd_even Even.zero, sub_zero] at hw
  · exact fun h => ⟨0, by rwa [map_zero, sub_zero]⟩

variable (k) in
/-- The class of the point `x` in `H_0(X, X ∖ K)`. -/
def point (K : Set X) (x : X) : relHS k X Kᶜ 0 :=
  cls (onSetCpx k (inS Kᶜ)) 0 ⟨single (cst 0 x) 1, Submodule.mem_top⟩

omit [TotallyDisconnectedSpace X] in
theorem restrict_point {K L : Set X} (h : K ⊆ L) (x : X) :
    restrictHS k h 0 (point k L x) = point k K x := relH_cls (le_compl k h) _

omit [TotallyDisconnectedSpace X] in
theorem point_eq_zero {K : Set X} {x : X} (h : x ∉ K) : point k K x = 0 :=
  cls_eq_zero_of_mem _ _ (single_mem_supported k _ (inS_cst.2 h))

/-- Every class of degree `0` is a combination of classes of points. -/
theorem exists_eq_sum (K : Set X) (α : relHS k X Kᶜ 0) :
    ∃ y : SC (singular X) k 0, α = y.sum fun σ r => r • point k K (pt σ) := by
  obtain ⟨⟨y, hy⟩, rfl⟩ := cls_surjective _ _ α
  refine ⟨y, ?_⟩
  let L : SC (singular X) k 0 →ₗ[k] relHS k X Kᶜ 0 :=
    (cls (onSetCpx k (inS Kᶜ)) 0).comp (LinearMap.codRestrict _ LinearMap.id fun _ => Submodule.mem_top)
  have hL : L = linearCombination k fun σ => point k K (pt σ) := ext_cst fun x => by
    rw [linearCombination_single, one_smul]
    rfl
  exact LinearMap.congr_fun hL y

/-- **`H_0(X, X ∖ x)` is free of rank one on the class of the point `x`.** -/
theorem bijective_smul_point (x : X) : Function.Bijective fun r : k => r • point k {x} x := by
  constructor
  · refine (injective_iff_map_eq_zero (LinearMap.toSpanSingleton k _ (point k {x} x))).2
      fun r hr => ?_
    have h := (cls_zero_iff {x} (r • ⟨single (cst 0 x) (1 : k), Submodule.mem_top⟩)).1
      ((map_smul _ _ _).trans hr)
    by_contra hne
    exact inS_cst.1 ((mem_supported k _).1 h (Finsupp.mem_support_iff.2 (by
      change (r • single (cst 0 x) (1 : k)) (cst 0 x) ≠ 0
      rwa [Finsupp.smul_apply, single_eq_same, smul_eq_mul, mul_one]))) rfl
  · intro α
    have : α ∈ Submodule.span k {point k {x} x} := by
      obtain ⟨y, rfl⟩ := exists_eq_sum {x} α
      refine Submodule.sum_mem _ fun σ _ => Submodule.smul_mem _ _ ?_
      by_cases h : pt σ = x
      · rw [h]; exact Submodule.subset_span rfl
      · rw [point_eq_zero (K := {x}) h]; exact Submodule.zero_mem _
    exact Submodule.mem_span_singleton.1 this

/-- **A class of degree `0` is determined by its restrictions to points**, for every `K`. -/
theorem eq_zero_of_points (K : Set X) (α : relHS k X Kᶜ 0)
    (h : ∀ (x : X) (hx : x ∈ K), restrictHS k (singleton_subset_iff.2 hx) 0 α = 0) : α = 0 := by
  obtain ⟨y, rfl⟩ := cls_surjective _ _ α
  refine (cls_zero_iff K y).2 ((mem_supported k _).2 fun σ hσ => ?_)
  change (inS Kᶜ).P σ
  rw [eq_cst σ, inS_cst]
  intro hK
  have h0 := (cls_zero_iff {pt σ} _).1
    ((relH_cls (le_compl k (singleton_subset_iff.2 hK)) y).symm.trans (h _ hK))
  have h1 : (inS ({pt σ}ᶜ : Set X)).P σ := (mem_supported k _).1 h0 hσ
  rw [eq_cst σ, inS_cst] at h1
  exact h1 rfl

/-- **The homology of a totally disconnected space vanishes in positive degrees.** -/
theorem vanishing_above_zero {i : ℕ} (hi : 0 < i) : IsZero ((fullCpx k (singular X)).homology i) :=
  haveI := isIso_toRelHS_univ k (M := X) i
  IsZero.of_iso (isZero_pos univ hi) (asIso (toRelHS k (univ : Set X) i))

/-- **The fundamental class in dimension zero.** On a finite space of this kind, any choice of a class in
`H_0(X, X ∖ x)` for each `x` comes from exactly one class of `H_0(X)`. -/
theorem fundamental_class_zero [Finite X] (μ : ∀ x : X, relHS k X {x}ᶜ 0) :
    ∃! c : (fullCpx k (singular X)).homology 0, ∀ x, toRelHS k {x} 0 c = μ x := by
  haveI := isIso_toRelHS_univ k (M := X) 0
  have hbij := ConcreteCategory.bijective_of_isIso (toRelHS k (univ : Set X) 0)
  choose r hr using fun x => (bijective_smul_point (k := k) x).2 (μ x)
  obtain ⟨c, hc⟩ := hbij.2 (∑ᶠ x, r x • point k univ x)
  have hcμ : ∀ x, toRelHS k {x} 0 c = μ x := fun x => by
    rw [← restrict_toRelHS (subset_univ {x}) 0 c, hc, ← hr x]
    refine ((restrictHS k (subset_univ {x}) 0).hom.toAddMonoidHom.map_finsum
      (Set.toFinite _)).trans ?_
    refine (finsum_eq_single _ x fun y hy => ?_).trans ?_
    · refine (map_smul (restrictHS k (subset_univ {x}) 0).hom (r y) (point k univ y)).trans ?_
      rw [show (restrictHS k (subset_univ {x}) 0).hom (point k univ y) = point k {x} y from
        restrict_point _ y, point_eq_zero (K := {x}) hy, smul_zero]
    · refine (map_smul (restrictHS k (subset_univ {x}) 0).hom (r x) (point k univ x)).trans ?_
      rw [show (restrictHS k (subset_univ {x}) 0).hom (point k univ x) = point k {x} x from
        restrict_point _ x]
  exact ⟨c, hcμ, fun d hd => hbij.1 (sub_eq_zero.1 (eq_zero_of_points univ _ fun x _ => by
    rw [map_sub, restrict_toRelHS, restrict_toRelHS, hd x, hcμ x, sub_self]))⟩

omit [TotallyDisconnectedSpace X] in
/-- A space locally homeomorphic to a point is discrete. -/
theorem discrete_of_locally_point {E : Type*} [TopologicalSpace E] [Subsingleton E]
    (hloc : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E)) : DiscreteTopology X :=
  discreteTopology_iff_isOpen_singleton.2 fun x => by
    obtain ⟨U, hU, hx, ⟨h⟩⟩ := hloc x
    have : U = {x} := subset_antisymm (fun y hy => congrArg Subtype.val
      (h.injective (Subsingleton.elim (h ⟨y, hy⟩) (h ⟨x, hx⟩)))) (singleton_subset_iff.2 hx)
    exact this ▸ hU

end MathlibExt.DimensionZero

end
