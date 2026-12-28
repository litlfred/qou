/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/

import QOU.Transcendental.MathlibExt.TopologicalSimplex
import Mathlib.AlgebraicTopology.SingularSet
import Mathlib.AlgebraicTopology.AlternatingFaceMapComplex
import Mathlib.Algebra.Category.ModuleCat.Adjunctions
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Data.Set.Card
import Mathlib.Algebra.Order.Ring.Abs

/-!
# Singular chains, the ℓ¹ norm and the transfer of a finite covering

The algebra behind Gromov's simplicial volume [gromov1982]: chains and the transfer over
any commutative ring `R`, and the ℓ¹ norm and the bounds on representatives over a
linearly ordered one (the real numbers in the application). The seminorm itself, an infimum over the
reals, is taken in `QOU/Transcendental/MathlibExt/GromovSeminorm.lean`; everything here is
the finite, algebraic part that the infimum is applied to.

* `GromovNorm.l1`: the ℓ¹ norm `∑ |c σ|` of a finitely supported chain. It is subadditive,
  absolutely homogeneous and does not increase under `Finsupp.mapDomain`.
* `GromovNorm.Chain R X n = Simp X n →₀ R`: singular chains with coefficients in `R`, from
  Mathlib's singular simplicial set `TopCat.toSSet`, the free module functor and the
  alternating face map complex. `push f` is the chain map of a continuous map, and
  `boundaries R X n` the image of the boundary map.
* Lifting lemmas: through a covering map, maps out of a simply connected, locally
  path-connected space lift uniquely from one point, so the lifts of a map correspond to a
  fibre, and restricting lifts along any map is a bijection onto the lifts of the restriction.
* `GromovNorm.tr`: the transfer of a covering map with finite fibres, sending a simplex to
  the sum of its lifts. It is a morphism of simplicial `R`-modules (`trNat`), hence a chain
  map (`trChain`). If all fibres have `k` points, `push p ∘ tr = k` and `l1 ∘ tr ≤ k · l1`.
  The topological simplices are assumed simply connected and locally path-connected as
  instance arguments; the transcendental file supplies them.
* Representative bounds, the algebraic content of each seminorm statement: for every
  representative `z + b` of a class there is a representative of `a` times the image class
  with `l1` at most `c` times as large: `a = c = 1` for a continuous map, `a = d, c = 1` for
  a self-map multiplying the class by `d`, and `a = 1, c = k` and `a = k, c = 1` for the
  transfer of a `k`-sheeted cover.

Everything is proved, with no `sorry`, no axiom beyond Lean's three, and no use of
`Classical` in the file.
-/

open CategoryTheory

noncomputable section

namespace GromovNorm

variable {R : Type}

section L1
variable [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- ℓ¹ norm of a chain. -/
def l1 {S : Type} (c : S →₀ R) : R := c.sum fun _ a => |a|

lemma l1_nonneg {S : Type} (c : S →₀ R) : 0 ≤ l1 c :=
  Finset.sum_nonneg (fun _ _ => abs_nonneg _)

lemma l1_eq_of_subset {S : Type} (c : S →₀ R) {T : Finset S} (h : c.support ⊆ T) :
    l1 c = ∑ s ∈ T, |c s| :=
  Finsupp.sum_of_support_subset c h (fun _ a => |a|) (fun _ _ => abs_zero)

/-- The ℓ¹ norm of `single s b + e`, when `e` vanishes at `s`. -/
lemma l1_single_add_of_eq_zero {S : Type} (s : S) (b : R) (e : S →₀ R) (hs : e s = 0) :
    l1 (Finsupp.single s b + e) = |b| + l1 e := by
  have hd : Disjoint (Finsupp.single s b).support e.support := by
    rw [Finset.disjoint_left]
    intro x hx hxe
    have := Finsupp.support_single_subset hx
    rw [Finset.mem_singleton] at this
    subst this
    exact (Finsupp.mem_support_iff.1 hxe) hs
  rw [l1, Finsupp.sum_add_index_of_disjoint hd, ← l1, ← l1]
  by_cases hb : b = 0
  · simp [hb, l1]
  · simp [l1, Finsupp.sum_single_index]

lemma l1_single_add_le {S : Type} (s : S) (a : R) (e : S →₀ R) :
    l1 (Finsupp.single s a + e) ≤ |a| + l1 e := by
  have he : e = Finsupp.single s (e s) + e.erase s := (Finsupp.single_add_erase s e).symm
  have h0 : (e.erase s) s = 0 := Finsupp.erase_same
  calc l1 (Finsupp.single s a + e) = l1 (Finsupp.single s (a + e s) + e.erase s) := by
        conv_lhs => rw [he]
        rw [← add_assoc, ← Finsupp.single_add]
    _ = |a + e s| + l1 (e.erase s) := l1_single_add_of_eq_zero _ _ _ h0
    _ ≤ |a| + |e s| + l1 (e.erase s) := by gcongr; exact abs_add_le _ _
    _ = |a| + l1 e := by
        rw [add_assoc, ← l1_single_add_of_eq_zero _ _ _ h0, ← he]

lemma l1_add_le {S : Type} (c d : S →₀ R) : l1 (c + d) ≤ l1 c + l1 d := by
  induction c using Finsupp.induction with
  | zero => simp [l1]
  | single_add s a c hs ha ih =>
    rw [add_assoc, l1_single_add_of_eq_zero _ _ _ (Finsupp.notMem_support_iff.1 hs)]
    linarith [l1_single_add_le s a (c + d)]

lemma l1_smul {S : Type} (r : R) (c : S →₀ R) : l1 (r • c) = |r| * l1 c := by
  rw [l1_eq_of_subset _ (Finsupp.support_smul), l1, Finsupp.sum, Finset.mul_sum]
  exact Finset.sum_congr rfl fun s _ => by simp [abs_mul]

lemma l1_neg {S : Type} (c : S →₀ R) : l1 (-c) = l1 c := by
  simpa using l1_smul (-1) c

lemma l1_mapDomain_le {S T : Type} (g : S → T) (c : S →₀ R) :
    l1 (Finsupp.mapDomain g c) ≤ l1 c := by
  induction c using Finsupp.induction with
  | zero => simp [l1]
  | single_add s a c hs ha ih =>
    rw [Finsupp.mapDomain_add, Finsupp.mapDomain_single]
    calc l1 (Finsupp.single (g s) a + Finsupp.mapDomain g c)
        ≤ l1 (Finsupp.single (g s) a) + l1 (Finsupp.mapDomain g c) := l1_add_le _ _
      _ ≤ l1 (Finsupp.single s a) + l1 c := by
          gcongr
          · simp [l1, Finsupp.sum_single_index]
      _ = l1 (Finsupp.single s a + c) := by
          have hd : Disjoint (Finsupp.single s a).support c.support := by
            rw [Finset.disjoint_left]
            intro x hx
            have := Finsupp.support_single_subset hx
            rw [Finset.mem_singleton] at this
            subst this
            simpa using hs
          rw [l1, l1, l1, Finsupp.sum_add_index_of_disjoint hd]


lemma l1_single (S : Type) (s : S) (a : R) : l1 (Finsupp.single s a) = |a| := by
  by_cases ha : a = 0
  · simp [ha, l1]
  · simp [l1, Finsupp.sum_single_index]

lemma l1_finset_sum_le {S ι : Type} (s : Finset ι) (f : ι → S →₀ R) :
    l1 (∑ i ∈ s, f i) ≤ ∑ i ∈ s, l1 (f i) := by
  induction s using Finset.cons_induction with
  | empty => simp [l1]
  | cons i s hi ih =>
    rw [Finset.sum_cons, Finset.sum_cons]
    exact (l1_add_le _ _).trans (by linarith)


end L1

/-! ### Singular chains with coefficients in `R` -/

section Chains
variable [CommRing R]

/-- The singular `n`-simplices of `X`: continuous maps from the standard `n`-simplex. -/
abbrev Simp (X : TopCat.{0}) (n : ℕ) : Type :=
  (TopCat.toSSet.obj X).obj (Opposite.op (SimplexCategory.mk n))

variable (R) in
/-- The singular chain functor with coefficients in `R`. -/
def chainsFunctor : TopCat.{0} ⥤ ChainComplex (ModuleCat.{0} R) ℕ :=
  TopCat.toSSet ⋙ (SimplicialObject.whiskering _ _).obj (ModuleCat.free R) ⋙
    AlgebraicTopology.alternatingFaceMapComplex (ModuleCat.{0} R)

variable (R) in
/-- Singular chains of `X` in degree `n`: `Simp X n →₀ R`. -/
abbrev Chain (X : TopCat.{0}) (n : ℕ) : Type := Simp X n →₀ R

example (X : TopCat.{0}) (n : ℕ) : ((chainsFunctor R).obj X).X n = ModuleCat.of R (Chain R X n) :=
  rfl

variable (R) in
/-- The boundary map `C_{n+1} → C_n`. -/
def bd (X : TopCat.{0}) (n : ℕ) : Chain R X (n + 1) →ₗ[R] Chain R X n :=
  (((chainsFunctor R).obj X).d (n + 1) n).hom

variable (R) in
/-- Boundaries in degree `n`. -/
def boundaries (X : TopCat.{0}) (n : ℕ) : Submodule R (Chain R X n) :=
  LinearMap.range (bd R X n)

variable (R) in
/-- The map of chains induced by a continuous map. -/
def push {X Y : TopCat.{0}} (f : X ⟶ Y) (n : ℕ) : Chain R X n →ₗ[R] Chain R Y n :=
  (((chainsFunctor R).map f).f n).hom

lemma push_eq {X Y : TopCat.{0}} (f : X ⟶ Y) (n : ℕ) (c : Chain R X n) :
    push R f n c = Finsupp.mapDomain ((TopCat.toSSet.map f).app _) c := rfl

lemma push_bd {X Y : TopCat.{0}} (f : X ⟶ Y) (n : ℕ) (c : Chain R X (n + 1)) :
    push R f n (bd R X n c) = bd R Y n (push R f (n + 1) c) := by
  have := ((chainsFunctor R).map f).comm (n + 1) n
  exact congrArg (fun g => (ModuleCat.Hom.hom g) c) this.symm

lemma push_boundaries {X Y : TopCat.{0}} (f : X ⟶ Y) (n : ℕ) :
    ∀ b ∈ boundaries R X n, push R f n b ∈ boundaries R Y n := by
  rintro _ ⟨c, rfl⟩
  exact ⟨push R f (n + 1) c, (push_bd f n c).symm⟩

lemma l1_push_le [LinearOrder R] [IsStrictOrderedRing R] {X Y : TopCat.{0}} (f : X ⟶ Y) (n : ℕ) (c : Chain R X n) :
    l1 (push R f n c) ≤ l1 c := by
  rw [push_eq]; exact l1_mapDomain_le _ c

end Chains

section Lifts
variable {E X : Type} [TopologicalSpace E] [TopologicalSpace X] {p : E → X} (hp : IsCoveringMap p)
variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
  [SimplyConnectedSpace A] [LocallyPathConnectedSpace A] [SimplyConnectedSpace B] [LocallyPathConnectedSpace B]
include hp

/-- Two lifts of the same map from a simply connected, locally path-connected space agree
once they agree at one point. -/
lemma lift_eq_of_eq_at {σ : C(A, X)} {F G : C(A, E)} (hF : p ∘ F = σ) (hG : p ∘ G = σ) (a : A)
    (h : F a = G a) : F = G := by
  have hpa : p (F a) = σ a := congrFun hF a
  exact (hp.existsUnique_continuousMap_lifts σ a (F a) hpa).unique ⟨rfl, hF⟩ ⟨h.symm, hG⟩

/-- Restricting lifts along a map `θ : B → A` is a bijection between the lifts of `σ` and
the lifts of `σ ∘ θ`. -/
lemma comp_bijOn [Nonempty B] (σ : C(A, X)) (θ : C(B, A)) :
    Set.BijOn (fun F : C(A, E) => F.comp θ) {F | p ∘ F = σ} {G | p ∘ G = σ.comp θ} := by
  obtain ⟨b⟩ := ‹Nonempty B›
  refine ⟨fun F hF => ?_, fun F hF G hG h => ?_, fun H hH => ?_⟩
  · simp only [Set.mem_ofPred_eq] at hF ⊢
    ext x; exact congrFun hF (θ x)
  · exact lift_eq_of_eq_at hp hF hG (θ b) (congrArg (fun K : C(B, E) => K b) h)
  · have hHb : p (H b) = σ (θ b) := congrFun hH b
    obtain ⟨F, ⟨hF0, hF⟩, -⟩ := hp.existsUnique_continuousMap_lifts σ (θ b) (H b) hHb
    refine ⟨F, hF, ?_⟩
    have h1 : p ∘ (F.comp θ) = σ.comp θ := by ext x; exact congrFun hF (θ x)
    exact lift_eq_of_eq_at hp h1 hH b hF0

/-- Evaluating at a point is a bijection between the lifts of `σ` and the fibre over `σ a`. -/
lemma eval_bijOn (σ : C(A, X)) (a : A) :
    Set.BijOn (fun F : C(A, E) => F a) {F | p ∘ F = σ} (p ⁻¹' {σ a}) := by
  refine ⟨fun F hF => ?_, fun F hF G hG h => lift_eq_of_eq_at hp hF hG a h, fun e he => ?_⟩
  · simp only [Set.mem_ofPred_eq] at hF; simp [← hF]
  · obtain ⟨F, ⟨hF0, hF⟩, -⟩ := hp.existsUnique_continuousMap_lifts σ a e he
    exact ⟨F, hF, hF0⟩

end Lifts

/-! ### The transfer of a finite covering -/

section Transfer
variable {E X : TopCat.{0}} (p : E ⟶ X) (hp : IsCoveringMap p) (hfin : ∀ x, (p ⁻¹' {x}).Finite)
variable [CommRing R]

/-- The simplices of the singular simplicial set at the object `x`. -/
abbrev SS (Y : TopCat.{0}) (x : SimplexCategory) : Type := (TopCat.toSSet.obj Y).obj (Opposite.op x)

/-- The simplex `σ` as a continuous map. -/
abbrev toMap {Y : TopCat.{0}} {x : SimplexCategory} : SS Y x ≃ C(x.toTopObj, Y) :=
  Y.toSSetCoordEquiv (Opposite.op x)

/-- The first vertex of the topological simplex. -/
def vertex (x : SimplexCategory) : x.toTopObj :=
  ⟨Pi.single 0 1, by simp [SimplexCategory.toTopObj]⟩

/-- The lifts of a singular simplex `σ` of `X` through `p`. -/
def liftSet {x : SimplexCategory} (σ : SS X x) : Set (SS E x) :=
  {τ | (TopCat.toSSet.map p).app _ τ = σ}

lemma mem_liftSet_iff {x : SimplexCategory} (σ : SS X x) (τ : SS E x) :
    τ ∈ liftSet p σ ↔ ⇑p ∘ toMap τ = toMap σ := by
  simp only [liftSet, Set.mem_ofPred_eq]
  constructor
  · rintro rfl; rfl
  · intro h
    apply toMap.injective
    exact ContinuousMap.ext (fun a => congrFun h a)

variable [∀ x : SimplexCategory, SimplyConnectedSpace x.toTopObj]
  [∀ x : SimplexCategory, LocallyPathConnectedSpace x.toTopObj]

include hp

lemma liftSet_bijOn {x : SimplexCategory} (σ : SS X x) (a : x.toTopObj) :
    Set.BijOn (fun τ => toMap τ a) (liftSet p σ) (p ⁻¹' {toMap σ a}) := by
  have h := eval_bijOn hp (toMap σ) a
  refine ⟨fun τ hτ => h.mapsTo ((mem_liftSet_iff p σ τ).1 hτ),
    fun τ hτ τ' hτ' e => toMap.injective (h.injOn ((mem_liftSet_iff p σ τ).1 hτ)
      ((mem_liftSet_iff p σ τ').1 hτ') e), fun e he => ?_⟩
  obtain ⟨F, hF, rfl⟩ := h.surjOn he
  exact ⟨toMap.symm F, (mem_liftSet_iff p σ _).2 (by simpa using hF), by simp⟩

include hfin

lemma liftSet_finite {x : SimplexCategory} (σ : SS X x) : (liftSet p σ).Finite := by
  obtain ⟨a⟩ := (inferInstance : Nonempty x.toTopObj)
  have h := liftSet_bijOn p hp σ a
  exact Set.Finite.of_finite_image (h.image_eq ▸ hfin _) h.injOn

/-- The lifts of `σ`, as a finite set. -/
def liftFinset {x : SimplexCategory} (σ : SS X x) : Finset (SS E x) :=
  (liftSet_finite p hp hfin σ).toFinset

lemma mem_liftFinset {x : SimplexCategory} (σ : SS X x) (τ : SS E x) :
    τ ∈ liftFinset p hp hfin σ ↔ τ ∈ liftSet p σ := Set.Finite.mem_toFinset _

lemma card_liftFinset {x : SimplexCategory} (σ : SS X x) :
    (liftFinset p hp hfin σ).card = Set.ncard (⇑p ⁻¹' {toMap σ (vertex x)}) := by
  have h := liftSet_bijOn p hp σ (vertex x)
  rw [liftFinset, ← Set.ncard_eq_toFinset_card _ (liftSet_finite p hp hfin σ), ← h.image_eq,
    Set.InjOn.ncard_image h.injOn]

variable (R) in
/-- The transfer on one simplex: the sum of its lifts. -/
def trSimplex {x : SimplexCategory} (σ : SS X x) : SS E x →₀ R :=
  ∑ τ ∈ liftFinset p hp hfin σ, Finsupp.single τ 1

variable (R) in
/-- The transfer `C_•(X; R) → C_•(E; R)` of a covering with finite fibres, in one degree. -/
def tr (x : SimplexCategory) : (SS X x →₀ R) →ₗ[R] (SS E x →₀ R) :=
  Finsupp.linearCombination R (trSimplex R p hp hfin)

lemma tr_single {x : SimplexCategory} (σ : SS X x) (a : R) :
    tr R p hp hfin x (Finsupp.single σ a) = a • trSimplex R p hp hfin σ := by
  simp [tr]

omit hp hfin [∀ x : SimplexCategory, SimplyConnectedSpace x.toTopObj]
  [∀ x : SimplexCategory, LocallyPathConnectedSpace x.toTopObj] in
/-- A simplicial operator restricts the continuous map. -/
lemma toMap_map {Y : TopCat.{0}} {x y : SimplexCategory} (θ : y ⟶ x) (τ : SS Y x) :
    toMap ((TopCat.toSSet.obj Y).map θ.op τ) = (toMap τ).comp
      ⟨SimplexCategory.toTopMap θ, SimplexCategory.continuous_toTopMap θ⟩ :=
  ContinuousMap.ext fun p => TopCat.toSSetCoordEquiv_map θ.op τ p

/-- Lifting commutes with every simplicial operator. -/
lemma mapDomain_trSimplex {x y : SimplexCategory} (θ : y ⟶ x) (σ : SS X x) :
    Finsupp.mapDomain ((TopCat.toSSet.obj E).map θ.op) (trSimplex R p hp hfin σ) =
      trSimplex R p hp hfin ((TopCat.toSSet.obj X).map θ.op σ) := by
  simp only [trSimplex, Finsupp.mapDomain_finsetSum, Finsupp.mapDomain_single]
  have hb := comp_bijOn hp (toMap σ) ⟨SimplexCategory.toTopMap θ, SimplexCategory.continuous_toTopMap θ⟩
  refine Finset.sum_nbij ((TopCat.toSSet.obj E).map θ.op) (fun τ hτ => ?_) (fun τ hτ τ' hτ' h => ?_)
    (fun ρ hρ => ?_) (fun _ _ => rfl)
  · rw [mem_liftFinset, mem_liftSet_iff] at hτ ⊢
    rw [toMap_map, toMap_map]
    exact hb.mapsTo hτ
  · rw [Finset.mem_coe, mem_liftFinset, mem_liftSet_iff] at hτ hτ'
    exact toMap.injective (hb.injOn hτ hτ'
      ((toMap_map θ τ).symm.trans ((congrArg toMap h).trans (toMap_map θ τ'))))
  · rw [Finset.mem_coe, mem_liftFinset, mem_liftSet_iff, toMap_map] at hρ
    obtain ⟨F, hF, hFρ⟩ := hb.surjOn hρ
    refine ⟨toMap.symm F, ?_, toMap.injective ?_⟩
    · rw [Finset.mem_coe, mem_liftFinset, mem_liftSet_iff]; simpa using hF
    · rw [toMap_map, Equiv.apply_symm_apply]
      exact hFρ

lemma tr_naturality {x y : SimplexCategory} (θ : y ⟶ x) (c : SS X x →₀ R) :
    Finsupp.mapDomain ((TopCat.toSSet.obj E).map θ.op) (tr R p hp hfin x c) =
      tr R p hp hfin y (Finsupp.mapDomain ((TopCat.toSSet.obj X).map θ.op) c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add c d hc hd => simp [Finsupp.mapDomain_add, hc, hd]
  | single σ a =>
    rw [tr_single, Finsupp.mapDomain_single, tr_single, Finsupp.mapDomain_smul,
      mapDomain_trSimplex]

variable (R) in
/-- The transfer as a morphism of simplicial real vector spaces. -/
def trNat : ((SimplicialObject.whiskering _ _).obj (ModuleCat.free R)).obj (TopCat.toSSet.obj X) ⟶
    ((SimplicialObject.whiskering _ _).obj (ModuleCat.free R)).obj (TopCat.toSSet.obj E) where
  app x := ModuleCat.ofHom (tr R p hp hfin x.unop)
  naturality x y θ := by
    ext1
    apply LinearMap.ext
    intro c
    exact (tr_naturality p hp hfin θ.unop c).symm

variable (R) in
/-- The transfer as a chain map. -/
def trChain : (chainsFunctor R).obj X ⟶ (chainsFunctor R).obj E :=
  (AlgebraicTopology.alternatingFaceMapComplex (ModuleCat.{0} R)).map (trNat R p hp hfin)

lemma trChain_f (n : ℕ) : ((trChain R p hp hfin).f n).hom = tr R p hp hfin (SimplexCategory.mk n) := rfl

lemma tr_bd (n : ℕ) (c : Chain R X (n + 1)) :
    tr R p hp hfin _ (bd R X n c) = bd R E n (tr R p hp hfin _ c) := by
  have := congrArg (fun g => (ModuleCat.Hom.hom g) c) ((trChain R p hp hfin).comm (n + 1) n)
  exact this.symm

lemma tr_boundaries (n : ℕ) : ∀ b ∈ boundaries R X n, tr R p hp hfin _ b ∈ boundaries R E n := by
  rintro _ ⟨c, rfl⟩
  exact ⟨tr R p hp hfin _ c, (tr_bd p hp hfin n c).symm⟩

/-- Pushing the transfer down again multiplies by the number of sheets. -/
lemma push_tr (k : ℕ) (hk : ∀ x, Set.ncard (⇑p ⁻¹' {x}) = k) (n : ℕ) (c : Chain R X n) :
    push R p n (tr R p hp hfin _ c) = (k : R) • c := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add c d hc hd => simp [hc, hd, smul_add]
  | single σ a =>
    rw [tr_single, map_smul, push_eq, trSimplex, Finsupp.mapDomain_finsetSum]
    have h1 : ∀ τ ∈ liftFinset p hp hfin σ,
        Finsupp.mapDomain ((TopCat.toSSet.map p).app _) (Finsupp.single τ (1 : R)) =
          Finsupp.single σ 1 := by
      intro τ hτ
      rw [Finsupp.mapDomain_single, (mem_liftFinset p hp hfin σ τ).1 hτ]
    rw [Finset.sum_congr rfl h1, Finset.sum_const, card_liftFinset, hk]
    simp [Finsupp.smul_single, mul_comm]

lemma l1_trSimplex_le [LinearOrder R] [IsStrictOrderedRing R] (k : ℕ) (hk : ∀ x, Set.ncard (⇑p ⁻¹' {x}) = k) {x : SimplexCategory}
    (σ : SS X x) : l1 (trSimplex R p hp hfin σ) ≤ k := by
  refine (l1_finset_sum_le _ _).trans ?_
  simp only [l1_single, abs_one, Finset.sum_const, nsmul_eq_mul, mul_one]
  rw [card_liftFinset, hk]

lemma l1_tr_le [LinearOrder R] [IsStrictOrderedRing R] (k : ℕ) (hk : ∀ x, Set.ncard (⇑p ⁻¹' {x}) = k) {x : SimplexCategory}
    (c : SS X x →₀ R) : l1 (tr R p hp hfin x c) ≤ k * l1 c := by
  induction c using Finsupp.induction with
  | zero => simp [l1]
  | single_add σ a c hσ ha ih =>
    have hsum : l1 (Finsupp.single σ a + c) = |a| + l1 c :=
      l1_single_add_of_eq_zero _ _ _ (Finsupp.notMem_support_iff.1 hσ)
    rw [map_add, hsum, tr_single]
    refine (l1_add_le _ _).trans ?_
    rw [l1_smul]
    have := l1_trSimplex_le (R := R) p hp hfin k hk σ
    nlinarith [abs_nonneg a]

end Transfer

section Bounds
variable [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-! ### Representative bounds

Each statement below is the algebraic content of one property of the Gromov seminorm: for
every representative `z + b` of a homology class, there is a representative of `a` times the
image class whose ℓ¹ norm is at most `c` times as large. Taking the infimum over the reals
(in the transcendental file) turns it into `|a| ‖w‖ ≤ c ‖z‖`. No division is needed here. -/

/-- A continuous map: `a = c = 1`. -/
theorem exists_rep_push_le {X Y : TopCat.{0}} (f : X ⟶ Y) (n : ℕ) (z : Chain R X n) :
    ∀ b ∈ boundaries R X n, ∃ b' ∈ boundaries R Y n, l1 (push R f n z + b') ≤ l1 (z + b) :=
  fun b hb => ⟨push R f n b, push_boundaries f n b hb, by rw [← map_add]; exact l1_push_le f n _⟩

/-- A self-map multiplying the class of `z` by `d`: `a = d`, `c = 1`. -/
theorem exists_rep_of_push_eq_smul {X : TopCat.{0}} (f : X ⟶ X) (n : ℕ) (z : Chain R X n)
    (d : R) (hz : push R f n z - d • z ∈ boundaries R X n) :
    ∀ b ∈ boundaries R X n, ∃ b' ∈ boundaries R X n, l1 (d • z + b') ≤ l1 (z + b) := by
  intro b hb
  refine ⟨push R f n b + (push R f n z - d • z),
    Submodule.add_mem _ (push_boundaries f n b hb) hz, ?_⟩
  have h : d • z + (push R f n b + (push R f n z - d • z)) = push R f n (z + b) := by
    rw [map_add]; abel
  rw [h]
  exact l1_push_le f n _

section TransferBounds
variable {E X : TopCat.{0}} (p : E ⟶ X) (hp : IsCoveringMap p) (hfin : ∀ x, (p ⁻¹' {x}).Finite)
variable [∀ x : SimplexCategory, SimplyConnectedSpace x.toTopObj]
  [∀ x : SimplexCategory, LocallyPathConnectedSpace x.toTopObj]
variable (k : ℕ) (hk : ∀ x, Set.ncard (⇑p ⁻¹' {x}) = k)
include hk

/-- The transfer of a `k`-sheeted cover, upwards: `a = 1`, `c = k`. -/
theorem exists_rep_tr_le (n : ℕ) (z : Chain R X n) :
    ∀ b ∈ boundaries R X n, ∃ b' ∈ boundaries R E n,
      l1 (tr R p hp hfin _ z + b') ≤ k * l1 (z + b) :=
  fun b hb => ⟨tr R p hp hfin _ b, tr_boundaries p hp hfin n b hb, by
    rw [← map_add]; exact l1_tr_le p hp hfin k hk _⟩

/-- The transfer of a `k`-sheeted cover, downwards: `a = k`, `c = 1`. -/
theorem exists_rep_le_tr (n : ℕ) (z : Chain R X n) :
    ∀ b' ∈ boundaries R E n, ∃ b ∈ boundaries R X n,
      l1 ((k : R) • z + b) ≤ l1 (tr R p hp hfin _ z + b') := by
  intro b' hb'
  refine ⟨push R p n b', push_boundaries p n b' hb', ?_⟩
  rw [← push_tr p hp hfin k hk, ← map_add]
  exact l1_push_le p n _

end TransferBounds

/-- A self-cover with `k` sheets whose transfer fixes the class of `z`: `a = k`, `c = 1`. -/
theorem exists_rep_of_selfCover {X : TopCat.{0}} (p : X ⟶ X) (hp : IsCoveringMap p)
    (hfin : ∀ x, (p ⁻¹' {x}).Finite) [∀ x : SimplexCategory, SimplyConnectedSpace x.toTopObj]
    [∀ x : SimplexCategory, LocallyPathConnectedSpace x.toTopObj] (k : ℕ)
    (hk : ∀ x, Set.ncard (⇑p ⁻¹' {x}) = k) (n : ℕ) (z : Chain R X n)
    (hz : tr R p hp hfin _ z - z ∈ boundaries R X n) :
    ∀ b ∈ boundaries R X n, ∃ b₀ ∈ boundaries R X n, l1 ((k : R) • z + b₀) ≤ l1 (z + b) := by
  intro b hb
  obtain ⟨b₀, hb₀, h⟩ := exists_rep_le_tr p hp hfin k hk n z (b - (tr R p hp hfin _ z - z))
    (Submodule.sub_mem _ hb hz)
  refine ⟨b₀, hb₀, h.trans (le_of_eq ?_)⟩
  congr 1
  abel

end Bounds

end GromovNorm
