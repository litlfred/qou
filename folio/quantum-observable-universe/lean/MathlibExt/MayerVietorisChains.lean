import MathlibExt.SmallChainsRetraction
import Mathlib.Algebra.Homology.QuasiIso
import Mathlib.Algebra.Homology.HomologySequence
import Mathlib.Algebra.Homology.HomologicalComplexAbelian
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Category.ModuleCat.Abelian

/-!
# The Mayer–Vietoris short exact sequence of chains

Let `Y` be an affine simplicial set (`MathlibExt.SingularSubdivision.AffineSimplicial`) and
`A`, `B` sieves on it (`MathlibExt.SmallSingularChains.Sieve`); write `C^A` for the chains
supported on `A`. For singular simplices of a space, `A` and `B` are the simplices with image in
two subsets. Then `C^{A ∩ B} = C^A ⊓ C^B`, `C^{A ∪ B} = C^A ⊔ C^B`, and

  `0 ⟶ C^{A ∩ B} ⟶ C^A × C^B ⟶ C^{A ∪ B} ⟶ 0`,   `x ↦ (x, -x)`,   `(a, b) ↦ a + b`

is a short exact sequence of chain complexes (`mv_shortExact`). When every simplex satisfies the
Lebesgue condition for a sieve `V` (for singular simplices: the interiors of the sets of a family
cover the space), the inclusion `C^V ⟶ C(Y)` is a homotopy equivalence (`smallHomotopyEquiv`),
which gives the Mayer–Vietoris long exact sequence.

**Why.** If `a + b = 0` with `a` supported in `A` and `b` in `B`, then `a = -b` is supported in
`A ∩ B`; a chain on `A ∪ B` splits as its part on `A` plus the rest, which lies on `B`. The
homotopy equivalence is the retraction of `MathlibExt.SmallChainsRetraction`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.MayerVietorisChains

open CategoryTheory Finsupp Set MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains
  MathlibExt.SmallChainsRetraction

universe u

variable (k : Type u) [CommRing k] {Y : AffineSimplicial.{u}}

/-- A family of submodules of chains closed under the boundary. -/
structure SubCpx (Y : AffineSimplicial.{u}) where
  N : ∀ n : ℕ, Submodule k (SC Y k n)
  bd_mem : ∀ n (y : SC Y k (n + 1)), y ∈ N (n + 1) → sbd n y ∈ N n

variable {k}

/-- The chain complex of a family of submodules closed under the boundary. -/
def SubCpx.cpx (P : SubCpx k Y) : ChainComplex (ModuleCat.{u} k) ℕ :=
  ChainComplex.of (fun n => ModuleCat.of k (P.N n))
    (fun n => ModuleCat.ofHom ((sbd n).restrict (P.bd_mem n)))
    (fun n => by
      ext y : 2
      exact Subtype.ext (sbd_sbd n y.1))

theorem SubCpx.cpx_d (P : SubCpx k Y) (n : ℕ) :
    P.cpx.d (n + 1) n = ModuleCat.ofHom ((sbd n).restrict (P.bd_mem n)) :=
  ChainComplex.of_d (fun n => ModuleCat.of k (P.N n))
    (fun n => ModuleCat.ofHom ((sbd n).restrict (P.bd_mem n))) n

/-- Chains on the sieve `A`. -/
abbrev onSet (A : Sieve Y) (n : ℕ) : Submodule k (SC Y k n) := Csm A k n

theorem sbd_mem_onSet (A : Sieve Y) (n : ℕ) (y : SC Y k (n + 1)) (hy : y ∈ onSet A (n + 1)) :
    sbd n y ∈ onSet A n := sbd_mem_Csm hy

variable (k) in
/-- The subcomplex of chains on `A`. -/
def onSetCpx (A : Sieve Y) : SubCpx k Y := ⟨onSet A, sbd_mem_onSet A⟩

variable (k) in
/-- The subcomplex of chains on `A ∪ B`. -/
def smallCpx (A B : Sieve Y) : SubCpx k Y := onSetCpx k (A.sup B)

theorem small_eq_sup (A B : Sieve Y) (n : ℕ) :
    onSet (k := k) (A.sup B) n = onSet A n ⊔ onSet B n := by
  rw [onSet, onSet, onSet, Csm, Csm, Csm, ← supported_union]
  rfl

theorem onSet_inter (A B : Sieve Y) (n : ℕ) :
    onSet (k := k) (A.inf B) n = onSet A n ⊓ onSet B n := by
  rw [onSet, onSet, onSet, Csm, Csm, Csm, ← supported_inter]
  rfl

theorem onSet_mono {A B : Sieve Y} (h : ∀ {n} (σ : Y.S n), A.P σ → B.P σ) (n : ℕ) :
    onSet (k := k) A n ≤ onSet B n :=
  supported_mono fun σ hσ => h σ hσ

theorem onSet_le_small_left (A B : Sieve Y) (n : ℕ) : onSet (k := k) A n ≤ onSet (A.sup B) n :=
  onSet_mono (fun _ => Or.inl) n

theorem onSet_le_small_right (A B : Sieve Y) (n : ℕ) : onSet (k := k) B n ≤ onSet (A.sup B) n :=
  onSet_mono (fun _ => Or.inr) n

/-- The boundary on `C^A × C^B`. -/
def prodD (A B : Sieve Y) (n : ℕ) :
    onSet (k := k) A (n + 1) × onSet (k := k) B (n + 1) →ₗ[k] onSet (k := k) A n × onSet (k := k) B n :=
  ((sbd n).restrict (sbd_mem_onSet A n)).prodMap ((sbd n).restrict (sbd_mem_onSet B n))

variable (k) in
/-- The chain complex `C^A × C^B`. -/
def prodCpx (A B : Sieve Y) : ChainComplex (ModuleCat.{u} k) ℕ :=
  ChainComplex.of (fun n => ModuleCat.of k (onSet (k := k) A n × onSet (k := k) B n))
    (fun n => ModuleCat.ofHom (prodD A B n))
    (fun n => by
      refine ModuleCat.hom_ext (LinearMap.ext fun x => ?_)
      exact Prod.ext (Subtype.ext (sbd_sbd n x.1.1)) (Subtype.ext (sbd_sbd n x.2.1)))

theorem prodCpx_d (A B : Sieve Y) (n : ℕ) :
    (prodCpx k A B).d (n + 1) n = ModuleCat.ofHom (prodD A B n) :=
  ChainComplex.of_d (fun n => ModuleCat.of k (onSet (k := k) A n × onSet (k := k) B n))
    (fun n => ModuleCat.ofHom (prodD A B n)) n

/-- `x ↦ (x, -x)`. -/
def mvF (A B : Sieve Y) (n : ℕ) :
    onSet (k := k) (A.inf B) n →ₗ[k] onSet (k := k) A n × onSet (k := k) B n :=
  (Submodule.inclusion (onSet_mono (A := A.inf B) (B := A) (fun _ h => h.1) n)).prod
    ((-LinearMap.id : SC Y k n →ₗ[k] SC Y k n).restrict fun _ hx =>
      neg_mem (onSet_mono (A := A.inf B) (B := B) (fun _ h => h.2) n hx))

/-- `(a, b) ↦ a + b`. -/
def mvG (A B : Sieve Y) (n : ℕ) :
    onSet (k := k) A n × onSet (k := k) B n →ₗ[k] onSet (k := k) (A.sup B) n :=
  (Submodule.inclusion (onSet_le_small_left A B n)).coprod
    (Submodule.inclusion (onSet_le_small_right A B n))

theorem mvF_apply (A B : Sieve Y) (n : ℕ) (x : onSet (k := k) (A.inf B) n) :
    ((mvF A B n x).1 : SC Y k n) = x ∧ ((mvF A B n x).2 : SC Y k n) = -x := ⟨rfl, rfl⟩

theorem mvG_apply (A B : Sieve Y) (n : ℕ) (y : onSet (k := k) A n × onSet (k := k) B n) :
    ((mvG A B n y : onSet (k := k) (A.sup B) n) : SC Y k n) = y.1 + y.2 := rfl

theorem mvG_mvF (A B : Sieve Y) (n : ℕ) (x : onSet (k := k) (A.inf B) n) : mvG A B n (mvF A B n x) = 0 :=
  Subtype.ext (by simp [mvG_apply, (mvF_apply A B n x).1, (mvF_apply A B n x).2])

theorem mvF_injective (A B : Sieve Y) (n : ℕ) : Function.Injective (mvF (k := k) A B n) :=
  fun x y h => Subtype.ext (by
    have := congrArg (fun z => (z.1 : SC Y k n)) h
    simpa [(mvF_apply A B n x).1, (mvF_apply A B n y).1] using this)

theorem mvG_surjective (A B : Sieve Y) (n : ℕ) : Function.Surjective (mvG (k := k) A B n) := by
  rintro ⟨y, hy⟩
  rw [small_eq_sup] at hy
  obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.1 hy
  exact ⟨(⟨a, ha⟩, ⟨b, hb⟩), rfl⟩

theorem mv_exact_middle (A B : Sieve Y) (n : ℕ) (y : onSet (k := k) A n × onSet (k := k) B n)
    (hy : mvG A B n y = 0) : ∃ x, mvF A B n x = y := by
  have h0 : (y.1 : SC Y k n) + y.2 = 0 := by
    have := congrArg Subtype.val hy; simpa [mvG_apply] using this
  have hb : (y.2 : SC Y k n) = -y.1 := eq_neg_of_add_eq_zero_right h0
  have hmem : (y.1 : SC Y k n) ∈ onSet (A.inf B) n := by
    rw [onSet_inter]
    refine ⟨y.1.2, ?_⟩
    have := Submodule.neg_mem _ y.2.2
    rwa [hb, neg_neg] at this
  refine ⟨⟨y.1, hmem⟩, Prod.ext (Subtype.ext rfl) (Subtype.ext ?_)⟩
  show -(y.1 : SC Y k n) = y.2
  rw [hb]

variable (k) in
/-- `x ↦ (x, -x)` as a chain map. -/
def mvFHom (A B : Sieve Y) : (onSetCpx k (A.inf B)).cpx ⟶ prodCpx k A B :=
  ChainComplex.ofHom (fun n => ModuleCat.ofHom (mvF A B n)) (fun n => by
    rw [prodCpx_d, SubCpx.cpx_d]
    refine ModuleCat.hom_ext (LinearMap.ext fun x => ?_)
    refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)
    · rfl
    · exact map_neg (sbd n) x.1)

variable (k) in
/-- `(a, b) ↦ a + b` as a chain map. -/
def mvGHom (A B : Sieve Y) : prodCpx k A B ⟶ (smallCpx k A B).cpx :=
  ChainComplex.ofHom (fun n => ModuleCat.ofHom (mvG A B n)) (fun n => by
    rw [prodCpx_d, SubCpx.cpx_d]
    refine ModuleCat.hom_ext (LinearMap.ext fun x => Subtype.ext ?_)
    exact map_add (sbd n) x.1.1 x.2.1)

variable (k) in
/-- The Mayer–Vietoris short complex of chain complexes. -/
def mvSC (A B : Sieve Y) : ShortComplex (ChainComplex (ModuleCat.{u} k) ℕ) :=
  ShortComplex.mk (mvFHom k A B) (mvGHom k A B) (by
    ext n : 1
    refine ModuleCat.hom_ext (LinearMap.ext fun x => ?_)
    exact mvG_mvF A B n x)

/-- The Mayer–Vietoris sequence of chain complexes is short exact. -/
theorem mv_shortExact (A B : Sieve Y) : (mvSC k A B).ShortExact := by
  refine HomologicalComplex.shortExact_of_degreewise_shortExact _ fun n => ?_
  refine ShortComplex.ShortExact.mk' ?_ ?_ ?_
  · rw [ShortComplex.moduleCat_exact_iff]
    intro y hy
    exact mv_exact_middle A B n y hy
  · exact (ModuleCat.mono_iff_injective _).2 (mvF_injective A B n)
  · exact (ModuleCat.epi_iff_surjective _).2 (mvG_surjective A B n)

section retraction

variable (k Y) in
/-- The chain complex `C(Y)` with coefficients in `k`. -/
def fullCpx : ChainComplex (ModuleCat.{u} k) ℕ :=
  ChainComplex.of (fun n => ModuleCat.of k (SC Y k n)) (fun n => ModuleCat.ofHom (sbd n))
    (fun n => ModuleCat.hom_ext (LinearMap.ext fun y => sbd_sbd n y))

theorem fullCpx_d (n : ℕ) : (fullCpx k Y).d (n + 1) n = ModuleCat.ofHom (sbd n) :=
  ChainComplex.of_d (fun n => ModuleCat.of k (SC Y k n)) (fun n => ModuleCat.ofHom (sbd n)) n

variable (k) in
/-- The inclusion of a subcomplex. -/
def SubCpx.incl (P : SubCpx k Y) : P.cpx ⟶ fullCpx k Y :=
  ChainComplex.ofHom (fun n => ModuleCat.ofHom (P.N n).subtype)
    (fun _ => by
      rw [fullCpx_d, SubCpx.cpx_d]
      exact ModuleCat.hom_ext (LinearMap.ext fun _ => rfl))

variable {U : Sieve Y} (hU : ∀ {n : ℕ} (σ : Y.S n), ∃ r, Leb U σ r)

variable (k U) in
/-- The `U`-small chains. -/
def smallU : SubCpx k Y := ⟨fun n => Csm U k n, fun _ _ h => sbd_mem_Csm h⟩

include hU in
/-- The retraction `ρ` as a chain map onto the small chains. -/
def ρHom : fullCpx k Y ⟶ (smallU k U).cpx :=
  ChainComplex.ofHom (fun n => ModuleCat.ofHom ((ρ U n).codRestrict _ (ρ_mem hU n)))
    (fun n => by
      rw [fullCpx_d, SubCpx.cpx_d]
      exact ModuleCat.hom_ext (LinearMap.ext fun y => Subtype.ext (sbd_ρ n y)))

/-- `D` as data for a null-homotopic map. -/
def Dhom : ∀ i j, (ComplexShape.down ℕ).Rel j i → ((fullCpx k Y).X i ⟶ (fullCpx k Y).X j) :=
  fun n m h => ModuleCat.ofHom (D U n) ≫ eqToHom (by
    have : n + 1 = m := h
    subst this; rfl)

theorem Dhom_eq (n : ℕ) : Dhom (k := k) (Y := Y) (U := U) n (n + 1) rfl = ModuleCat.ofHom (D U n) :=
  Category.comp_id _

include hU in
theorem id_sub_eq_nullHomotopic :
    𝟙 (fullCpx k Y) - ρHom hU ≫ (smallU k U).incl k = Homotopy.nullHomotopicMap' (Dhom (U := U)) := by
  ext n : 1
  rcases n with _ | m
  · rw [Homotopy.nullHomotopicMap'_f_of_not_rel_left (k₁ := 0 + 1) rfl (fun l hl => by
      simp only [ComplexShape.down_Rel] at hl; omega), Dhom_eq]
    refine ModuleCat.hom_ext (LinearMap.ext fun y => ?_)
    exact sub_ρ_zero y
  · rw [Homotopy.nullHomotopicMap'_f (k₂ := m + 1 + 1) (k₀ := m) rfl rfl, Dhom_eq, Dhom_eq,
      fullCpx_d, fullCpx_d]
    refine ModuleCat.hom_ext (LinearMap.ext fun y => ?_)
    exact (sub_ρ m y).trans (add_comm _ _)

include hU in
/-- The inclusion of the `U`-small chains is a homotopy equivalence. -/
def smallHomotopyEquiv : HomotopyEquiv (smallU k U).cpx (fullCpx k Y) where
  hom := (smallU k U).incl k
  inv := ρHom hU
  homotopyHomInvId := Homotopy.ofEq (by
    ext n : 1
    refine ModuleCat.hom_ext (LinearMap.ext fun y => Subtype.ext ?_)
    exact ρ_of_mem y.2)
  homotopyInvHomId := (Homotopy.equivSubZero.symm
    ((Homotopy.ofEq (id_sub_eq_nullHomotopic hU)).trans
      (Homotopy.nullHomotopy' _))).symm

end retraction

end MathlibExt.MayerVietorisChains

end
