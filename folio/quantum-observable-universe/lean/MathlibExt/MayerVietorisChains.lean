import MathlibExt.SmallChainsRetraction
import Mathlib.Algebra.Homology.HomologySequence
import Mathlib.Algebra.Homology.HomologicalComplexAbelian
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Category.ModuleCat.Abelian

/-!
# The Mayer–Vietoris short exact sequence of singular chains

For subsets `A` and `B` of `X`, write `C^A` for the singular chains supported on simplices with
image in `A`. With `U = (A, B)`, the `U`-small chains are `C^A + C^B`, and

  `0 ⟶ C^{A ∩ B} ⟶ C^A × C^B ⟶ C^{U} ⟶ 0`,   `x ↦ (x, -x)`,   `(a, b) ↦ a + b`

is a short exact sequence of chain complexes (`mv_shortExact`). When the interiors of `A` and `B`
cover `X`, the inclusion `C^{U} ⟶ C(X)` is a homotopy equivalence
(`MathlibExt.SmallChainsRetraction`), which gives the Mayer–Vietoris long exact sequence.

**Why.** If `a + b = 0` with `a` supported in `A` and `b` in `B`, then `a = -b` is supported in
`A ∩ B`; a `U`-small chain splits as the part on simplices in `A` plus the rest, which lies in
`B`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.MayerVietorisChains

open CategoryTheory Finsupp Set MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains

universe u

variable (k : Type u) [CommRing k] {X : Type u} [TopologicalSpace X]

/-- A family of submodules of singular chains closed under the boundary. -/
structure SubCpx (X : Type u) [TopologicalSpace X] where
  N : ∀ n : ℕ, Submodule k (SC k X n)
  bd_mem : ∀ n (y : SC k X (n + 1)), y ∈ N (n + 1) → sbd n y ∈ N n

variable {k}

/-- The chain complex of a family of submodules closed under the boundary. -/
def SubCpx.cpx (P : SubCpx k X) : ChainComplex (ModuleCat.{u} k) ℕ :=
  ChainComplex.of (fun n => ModuleCat.of k (P.N n))
    (fun n => ModuleCat.ofHom ((sbd n).restrict (P.bd_mem n)))
    (fun n => by
      ext y : 2
      exact Subtype.ext (sbd_sbd n y.1))

/-- Chains on simplices with image in `A`. -/
def onSet (A : Set X) (n : ℕ) : Submodule k (SC k X n) := supported k k {σ : Sing X n | range σ ⊆ A}

theorem sbd_mem_onSet (A : Set X) (n : ℕ) (y : SC k X (n + 1)) (hy : y ∈ onSet A (n + 1)) :
    sbd n y ∈ onSet A n := by
  have := sbd_mem_Csm (U := fun _ : Unit => A) (k := k) (y := y) (by
    refine supported_mono ?_ hy
    intro σ hσ; exact ⟨(), hσ⟩)
  refine supported_mono ?_ this
  rintro σ ⟨_, h⟩; exact h

variable (k) in
/-- The subcomplex of chains in `A`. -/
def onSetCpx (A : Set X) : SubCpx k X := ⟨onSet A, sbd_mem_onSet A⟩

/-- The cover `(A, B)`. -/
def cov (A B : Set X) : Bool → Set X := fun b => cond b A B

variable (k) in
/-- The subcomplex of `(A, B)`-small chains. -/
def smallCpx (A B : Set X) : SubCpx k X := ⟨fun n => Csm (cov A B) k n, fun _ _ h => sbd_mem_Csm h⟩

theorem small_eq_sup (A B : Set X) (n : ℕ) :
    Csm (cov A B) k n = onSet A n ⊔ onSet B n := by
  rw [onSet, onSet, ← supported_union]
  show supported k k _ = supported k k _
  congr 1
  ext σ
  simp only [mem_setOf_eq, mem_union, IsSmall, cov, Bool.exists_bool, cond_true, cond_false]
  exact or_comm

theorem onSet_inter (A B : Set X) (n : ℕ) :
    onSet (k := k) (A ∩ B) n = onSet A n ⊓ onSet B n := by
  rw [onSet, onSet, onSet, ← supported_inter]
  congr 1
  ext σ
  simp [subset_inter_iff]

theorem onSet_mono {A B : Set X} (h : A ⊆ B) (n : ℕ) : onSet (k := k) A n ≤ onSet B n :=
  supported_mono fun _ hσ => (show _ ⊆ _ from hσ).trans h

theorem onSet_le_small_left (A B : Set X) (n : ℕ) : onSet (k := k) A n ≤ Csm (cov A B) k n := by
  rw [small_eq_sup]; exact le_sup_left

theorem onSet_le_small_right (A B : Set X) (n : ℕ) : onSet (k := k) B n ≤ Csm (cov A B) k n := by
  rw [small_eq_sup]; exact le_sup_right

/-- The boundary on `C^A × C^B`. -/
def prodD (A B : Set X) (n : ℕ) :
    onSet (k := k) A (n + 1) × onSet (k := k) B (n + 1) →ₗ[k] onSet (k := k) A n × onSet (k := k) B n :=
  ((sbd n).restrict (sbd_mem_onSet A n)).prodMap ((sbd n).restrict (sbd_mem_onSet B n))

variable (k) in
/-- The chain complex `C^A × C^B`. -/
def prodCpx (A B : Set X) : ChainComplex (ModuleCat.{u} k) ℕ :=
  ChainComplex.of (fun n => ModuleCat.of k (onSet (k := k) A n × onSet (k := k) B n))
    (fun n => ModuleCat.ofHom (prodD A B n))
    (fun n => by
      refine ModuleCat.hom_ext (LinearMap.ext fun x => ?_)
      exact Prod.ext (Subtype.ext (sbd_sbd n x.1.1)) (Subtype.ext (sbd_sbd n x.2.1)))

/-- `x ↦ (x, -x)`. -/
def mvF (A B : Set X) (n : ℕ) :
    onSet (k := k) (A ∩ B) n →ₗ[k] onSet (k := k) A n × onSet (k := k) B n :=
  (Submodule.inclusion (onSet_mono inter_subset_left n)).prod
    (-Submodule.inclusion (onSet_mono inter_subset_right n))

/-- `(a, b) ↦ a + b`. -/
def mvG (A B : Set X) (n : ℕ) :
    onSet (k := k) A n × onSet (k := k) B n →ₗ[k] Csm (cov A B) k n :=
  (Submodule.inclusion (onSet_le_small_left A B n)).coprod
    (Submodule.inclusion (onSet_le_small_right A B n))

theorem mvF_apply (A B : Set X) (n : ℕ) (x : onSet (k := k) (A ∩ B) n) :
    ((mvF A B n x).1 : SC k X n) = x ∧ ((mvF A B n x).2 : SC k X n) = -x := ⟨rfl, rfl⟩

theorem mvG_apply (A B : Set X) (n : ℕ) (y : onSet (k := k) A n × onSet (k := k) B n) :
    ((mvG A B n y : Csm (cov A B) k n) : SC k X n) = y.1 + y.2 := rfl

theorem mvG_mvF (A B : Set X) (n : ℕ) (x : onSet (k := k) (A ∩ B) n) : mvG A B n (mvF A B n x) = 0 :=
  Subtype.ext (by simp [mvG_apply, (mvF_apply A B n x).1, (mvF_apply A B n x).2])

theorem mvF_injective (A B : Set X) (n : ℕ) : Function.Injective (mvF (k := k) A B n) :=
  fun x y h => Subtype.ext (by
    have := congrArg (fun z => (z.1 : SC k X n)) h
    simpa [(mvF_apply A B n x).1, (mvF_apply A B n y).1] using this)

theorem mvG_surjective (A B : Set X) (n : ℕ) : Function.Surjective (mvG (k := k) A B n) := by
  rintro ⟨y, hy⟩
  rw [small_eq_sup] at hy
  obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.1 hy
  exact ⟨(⟨a, ha⟩, ⟨b, hb⟩), rfl⟩

theorem mv_exact_middle (A B : Set X) (n : ℕ) (y : onSet (k := k) A n × onSet (k := k) B n)
    (hy : mvG A B n y = 0) : ∃ x, mvF A B n x = y := by
  have h0 : (y.1 : SC k X n) + y.2 = 0 := by
    have := congrArg Subtype.val hy; simpa [mvG_apply] using this
  have hb : (y.2 : SC k X n) = -y.1 := eq_neg_of_add_eq_zero_right h0
  have hmem : (y.1 : SC k X n) ∈ onSet (A ∩ B) n := by
    rw [onSet_inter]
    refine ⟨y.1.2, ?_⟩
    have := Submodule.neg_mem _ y.2.2
    rwa [hb, neg_neg] at this
  refine ⟨⟨y.1, hmem⟩, Prod.ext (Subtype.ext rfl) (Subtype.ext ?_)⟩
  show -(y.1 : SC k X n) = y.2
  rw [hb]

variable (k) in
/-- `x ↦ (x, -x)` as a chain map. -/
def mvFHom (A B : Set X) : (onSetCpx k (A ∩ B)).cpx ⟶ prodCpx k A B :=
  ChainComplex.ofHom _ _ _ _ _ _ (fun n => ModuleCat.ofHom (mvF A B n)) (fun n => by
    refine ModuleCat.hom_ext (LinearMap.ext fun x => ?_)
    refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)
    · rfl
    · exact map_neg (sbd n) x.1)

variable (k) in
/-- `(a, b) ↦ a + b` as a chain map. -/
def mvGHom (A B : Set X) : prodCpx k A B ⟶ (smallCpx k A B).cpx :=
  ChainComplex.ofHom _ _ _ _ _ _ (fun n => ModuleCat.ofHom (mvG A B n)) (fun n => by
    refine ModuleCat.hom_ext (LinearMap.ext fun x => Subtype.ext ?_)
    exact map_add (sbd n) x.1.1 x.2.1)

variable (k) in
/-- The Mayer–Vietoris short complex of chain complexes. -/
def mvSC (A B : Set X) : ShortComplex (ChainComplex (ModuleCat.{u} k) ℕ) :=
  ShortComplex.mk (mvFHom k A B) (mvGHom k A B) (by
    ext n : 1
    refine ModuleCat.hom_ext (LinearMap.ext fun x => ?_)
    exact mvG_mvF A B n x)

/-- The Mayer–Vietoris sequence of chain complexes is short exact. -/
theorem mv_shortExact (A B : Set X) : (mvSC k A B).ShortExact := by
  refine HomologicalComplex.shortExact_of_degreewise_shortExact _ fun n => ?_
  refine ShortComplex.ShortExact.mk' ?_ ?_ ?_
  · rw [ShortComplex.moduleCat_exact_iff]
    intro y hy
    exact mv_exact_middle A B n y hy
  · exact (ModuleCat.mono_iff_injective _).2 (mvF_injective A B n)
  · exact (ModuleCat.epi_iff_surjective _).2 (mvG_surjective A B n)

end MathlibExt.MayerVietorisChains

end
