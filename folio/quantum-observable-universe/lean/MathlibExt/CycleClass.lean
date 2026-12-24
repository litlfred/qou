import MathlibExt.ManifoldLocalHomology

/-!
# Classes of cycles

For a chain complex `K` of modules over a commutative ring, every cycle has a class
(`cls : ker d → H`), the class map is surjective (`cls_surjective`), it is natural
(`homologyMap_cls`), and it vanishes exactly on boundaries (`cls_eq_zero_iff`). For the relative
chains `C / C^P` this reads: a chain `c` with `∂ c` in `P` has a class (`relCls`), every relative
class arises so (`relCls_surjective`), and the class is zero exactly when `c = ∂ b + e` with `e`
in `P` (`relCls_eq_zero_iff`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CycleClass

open CategoryTheory CategoryTheory.Limits MathlibExt.SingularSubdivision
  MathlibExt.MayerVietorisChains MathlibExt.RelativeChains MathlibExt.SingularAffine
  MathlibExt.SingularNaturality MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology

universe u

variable {k : Type u} [CommRing k]

section general

variable (K L : ChainComplex (ModuleCat.{u} k) ℕ) (n : ℕ)

/-- The cycles of degree `n + 1`, as a submodule. -/
abbrev cyc : Submodule k (K.X (n + 1)) := LinearMap.ker (K.d (n + 1) n).hom

/-- The inclusion of the cycles, lifted to Mathlib's object of cycles. -/
def toCyc : ModuleCat.of k (cyc K n) ⟶ K.cycles (n + 1) :=
  K.liftCycles (ModuleCat.ofHom (cyc K n).subtype) n (by simp)
    (ModuleCat.hom_ext (LinearMap.ext fun x => x.2))

theorem iCycles_toCyc (x : cyc K n) : (K.iCycles (n + 1)).hom ((toCyc K n).hom x) = x.1 := by
  have := K.liftCycles_i (ModuleCat.ofHom (cyc K n).subtype) n (by simp)
    (ModuleCat.hom_ext (LinearMap.ext fun x => x.2))
  exact LinearMap.congr_fun (congrArg ModuleCat.Hom.hom this) x

/-- **The class of a cycle.** -/
def cls : cyc K n →ₗ[k] K.homology (n + 1) := (toCyc K n ≫ K.homologyπ (n + 1)).hom

theorem iCycles_injective : Function.Injective (K.iCycles (n + 1)).hom :=
  (ModuleCat.mono_iff_injective _).1 inferInstance

/-- Every homology class is the class of a cycle. -/
theorem cls_surjective : Function.Surjective (cls K n) := by
  intro h
  obtain ⟨z, rfl⟩ := (ModuleCat.epi_iff_surjective (K.homologyπ (n + 1))).1 inferInstance h
  have hz : (K.d (n + 1) n).hom ((K.iCycles (n + 1)).hom z) = 0 :=
    LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (K.iCycles_d (n + 1) n)) z
  refine ⟨⟨_, hz⟩, congrArg (K.homologyπ (n + 1)).hom ?_⟩
  exact iCycles_injective K n (iCycles_toCyc K n ⟨_, hz⟩)

/-- **A cycle has class zero exactly when it is a boundary.** -/
theorem cls_eq_zero_iff (x : cyc K n) :
    cls K n x = 0 ↔ ∃ b : K.X (n + 2), (K.d (n + 2) (n + 1)).hom b = x.1 := by
  have hex : (ShortComplex.mk (K.toCycles (n + 2) (n + 1)) (K.homologyπ (n + 1))
      (K.toCycles_comp_homologyπ _ _)).Exact :=
    ShortComplex.exact_of_g_is_cokernel _ (K.homologyIsCokernel (n + 2) (n + 1) (by simp))
  have hi : ∀ b, (K.iCycles (n + 1)).hom ((K.toCycles (n + 2) (n + 1)).hom b) =
      (K.d (n + 2) (n + 1)).hom b := fun b =>
    LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (K.toCycles_i (n + 2) (n + 1))) b
  constructor
  · intro h
    obtain ⟨b, hb⟩ := (ShortComplex.moduleCat_exact_iff _).1 hex ((toCyc K n).hom x) h
    refine ⟨b, ?_⟩
    rw [← hi, ← iCycles_toCyc K n x]
    exact congrArg _ hb
  · rintro ⟨b, hb⟩
    have : (toCyc K n).hom x = (K.toCycles (n + 2) (n + 1)).hom b :=
      iCycles_injective K n (by rw [iCycles_toCyc, hi, hb])
    show (K.homologyπ (n + 1)).hom ((toCyc K n).hom x) = 0
    rw [this]
    exact LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (K.toCycles_comp_homologyπ _ _)) b

variable {K L}

theorem map_mem_cyc (f : K ⟶ L) {x : K.X (n + 1)} (hx : x ∈ cyc K n) :
    (f.f (n + 1)).hom x ∈ cyc L n := by
  have h := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (f.comm (n + 1) n)) x
  have h' : (L.d (n + 1) n).hom ((f.f (n + 1)).hom x) = (f.f n).hom ((K.d (n + 1) n).hom x) := h
  rw [LinearMap.mem_ker, h', LinearMap.mem_ker.1 hx, map_zero]

/-- The class map is natural. -/
theorem homologyMap_cls (f : K ⟶ L) (x : cyc K n) :
    (HomologicalComplex.homologyMap f (n + 1)).hom (cls K n x) =
      cls L n ⟨(f.f (n + 1)).hom x.1, map_mem_cyc n f x.2⟩ := by
  have h1 : (HomologicalComplex.homologyMap f (n + 1)).hom (cls K n x) =
      (L.homologyπ (n + 1)).hom ((HomologicalComplex.cyclesMap f (n + 1)).hom ((toCyc K n).hom x)) :=
    LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
      (HomologicalComplex.homologyπ_naturality f (n + 1))) ((toCyc K n).hom x)
  rw [h1]
  refine congrArg (L.homologyπ (n + 1)).hom (iCycles_injective L n ?_)
  have h2 := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
      (HomologicalComplex.cyclesMap_i f (n + 1))) ((toCyc K n).hom x)
  exact (h2.trans (congrArg (f.f (n + 1)).hom (iCycles_toCyc K n x))).trans
    (iCycles_toCyc L n ⟨(f.f (n + 1)).hom x.1, map_mem_cyc n f x.2⟩).symm

end general

section relative

variable {Y : AffineSimplicial.{u}} (P : SubCpx k Y) (n : ℕ)

/-- The relative cycles of degree `n + 1`: chains whose boundary lies in `P`. -/
abbrev relCyc : Submodule k (SC Y k (n + 1)) := (P.N n).comap (sbd n)

/-- A chain, as a relative chain. -/
def relMk (n : ℕ) : SC Y k n →ₗ[k] ((relCpx P (topCpx k Y)).X n) :=
  (relN P (topCpx k Y) n).mkQ ∘ₗ LinearMap.codRestrict ⊤ LinearMap.id fun _ => Submodule.mem_top

theorem relMk_eq_zero {n : ℕ} {c : SC Y k n} : relMk P n c = 0 ↔ c ∈ P.N n :=
  Submodule.Quotient.mk_eq_zero (relN P (topCpx k Y) n)

theorem relMk_surjective (n : ℕ) : Function.Surjective (relMk P n) := fun y => by
  induction y using Submodule.Quotient.induction_on with
  | H x => exact ⟨x.1, rfl⟩

theorem d_relMk (n : ℕ) (c : SC Y k (n + 1)) :
    ((relCpx P (topCpx k Y)).d (n + 1) n).hom (relMk P (n + 1) c) = relMk P n (sbd n c) := by
  have h : (relCpx P (topCpx k Y)).d (n + 1) n = ModuleCat.ofHom (relD P (topCpx k Y) n) :=
    ChainComplex.of_d _ _ _ _
  rw [h]
  rfl

theorem relMk_mem_cyc {c : SC Y k (n + 1)} : relMk P (n + 1) c ∈ cyc (relCpx P (topCpx k Y)) n ↔
    c ∈ relCyc P n := by
  rw [LinearMap.mem_ker, d_relMk, relMk_eq_zero]; rfl

/-- **The class of a relative cycle.** -/
def relCls : relCyc P n →ₗ[k] (relCpx P (topCpx k Y)).homology (n + 1) :=
  cls _ n ∘ₗ ((relMk P (n + 1)).restrict (p := relCyc P n) fun _ h => (relMk_mem_cyc P n).2 h)

/-- Every relative class is the class of a relative cycle. -/
theorem relCls_surjective : Function.Surjective (relCls P n) := fun h => by
  obtain ⟨⟨x, hx⟩, rfl⟩ := cls_surjective _ n h
  obtain ⟨c, rfl⟩ := relMk_surjective P (n + 1) x
  exact ⟨⟨c, (relMk_mem_cyc P n).1 hx⟩, rfl⟩

/-- **A relative cycle has class zero exactly when it is a boundary plus a chain on `P`.** -/
theorem relCls_eq_zero_iff (c : relCyc P n) :
    relCls P n c = 0 ↔ ∃ b : SC Y k (n + 2), c.1 - sbd (n + 1) b ∈ P.N (n + 1) := by
  refine (cls_eq_zero_iff _ n _).trans ⟨?_, ?_⟩
  · rintro ⟨b, hb⟩
    obtain ⟨b, rfl⟩ := relMk_surjective P (n + 2) b
    refine ⟨b, (relMk_eq_zero P).1 ?_⟩
    rw [map_sub, ← d_relMk, sub_eq_zero]
    exact hb.symm
  · rintro ⟨b, hb⟩
    refine ⟨relMk P (n + 2) b, ?_⟩
    rw [d_relMk]
    have := (relMk_eq_zero P).2 hb
    rw [map_sub, sub_eq_zero] at this
    exact this.symm

end relative

section global

variable {X : Type} [TopologicalSpace X] {k : Type} [CommRing k] (n : ℕ)

/-- The absolute cycles of degree `n + 1`. -/
abbrev absCyc : Submodule k (SC (singular X) k (n + 1)) := LinearMap.ker (sbd n)

/-- The class of a cycle in the singular homology of `X`. -/
def absCls : absCyc (X := X) (k := k) n →ₗ[k] (fullCpx k (singular X)).homology (n + 1) :=
  cls _ n ∘ₗ Submodule.inclusion (fun c hc => by
    show ((fullCpx k (singular X)).d (n + 1) n).hom c = 0
    rw [fullCpx_d]; exact hc)

theorem absCls_surjective : Function.Surjective (absCls (X := X) (k := k) n) := fun h => by
  obtain ⟨⟨x, hx⟩, rfl⟩ := cls_surjective _ n h
  refine ⟨⟨x, ?_⟩, rfl⟩
  have : ((fullCpx k (singular X)).d (n + 1) n).hom x = 0 := hx
  rw [fullCpx_d] at this
  exact this

/-- The image of the class of a cycle `z` in `H(X, X ∖ A)` is the relative class of `z`. -/
theorem toRelHS_absCls (A : Set X) (z : absCyc (X := X) (k := k) n) :
    (toRelHS k A (n + 1)).hom (absCls n z) =
      relCls (onSetCpx k (inS Aᶜ)) n ⟨z.1, by
        show sbd n z.1 ∈ (onSetCpx k (inS Aᶜ)).N n
        rw [LinearMap.mem_ker.1 z.2]; exact Submodule.zero_mem _⟩ := by
  rw [toRelHS, absCls, LinearMap.comp_apply, homologyMap_cls]
  rfl

end global

end MathlibExt.CycleClass
