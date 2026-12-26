import MathlibExt.RelativeCycleLift

/-!
# Relative homology by relative cycles

Let `P` be a subcomplex of the chains `C` of an affine simplicial set, over a commutative ring `k`.
A relative cycle of degree `i` is a chain `y` with `∂y ∈ P` (`relCycles`; no condition in degree `0`).
Its class `cls P i y ∈ H_i(C/P)` is linear in `y`, every class arises (`cls_surjective`), and
`cls P i y = 0` exactly when `y - ∂w ∈ P` for some chain `w` (`cls_eq_zero_iff`). Enlarging `P` keeps
the representative (`relH_cls`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.RelativeCycles

open CategoryTheory MathlibExt.SingularSubdivision MathlibExt.MayerVietorisChains
  MathlibExt.RelativeChains MathlibExt.TripleChains MathlibExt.RelativeMayerVietoris
  MathlibExt.RelativeCycleLift

universe u

variable {k : Type u} [CommRing k] {Y : AffineSimplicial.{u}}

/-- Relative cycles: chains whose boundary lies in `P`. -/
def relCycles (P : SubCpx k Y) : ∀ i : ℕ, Submodule k (SC Y k i)
  | 0 => ⊤
  | j + 1 => (P.N j).comap (sbd j)

theorem relCycles_mono {P P' : SubCpx k Y} (h : Le P P') : ∀ i, relCycles P i ≤ relCycles P' i
  | 0 => le_rfl
  | j + 1 => fun _ hy => h j hy

theorem mem_relCycles_of_mem {P : SubCpx k Y} : ∀ {i : ℕ} {y : SC Y k i}, y ∈ P.N i →
    y ∈ relCycles P i
  | 0, _, _ => Submodule.mem_top
  | j + 1, y, hy => P.bd_mem j y hy

theorem sbd_mem_relCycles (P : SubCpx k Y) : ∀ (i : ℕ) (w : SC Y k (i + 1)),
    sbd i w ∈ relCycles P i
  | 0, _ => Submodule.mem_top
  | j + 1, w => by
    change sbd j (sbd (j + 1) w) ∈ P.N j
    rw [sbd_sbd]
    exact Submodule.zero_mem _

variable (P : SubCpx k Y)

/-- A chain, as an element of the relative complex. -/
def toRel (i : ℕ) : SC Y k i →ₗ[k] ((topCpx k Y).N i ⧸ relN P (topCpx k Y) i) :=
  (relN P (topCpx k Y) i).mkQ ∘ₗ LinearMap.codRestrict _ LinearMap.id fun _ => Submodule.mem_top

theorem toRel_eq_zero {i : ℕ} {y : SC Y k i} : toRel P i y = 0 ↔ y ∈ P.N i :=
  Submodule.Quotient.mk_eq_zero (relN P (topCpx k Y) i)

theorem toRel_surjective (i : ℕ) : Function.Surjective (toRel P i) := fun x => by
  obtain ⟨y, rfl⟩ := Submodule.Quotient.mk_surjective (relN P (topCpx k Y) i) x
  exact ⟨y.1, rfl⟩

theorem d_toRel (i : ℕ) (w : SC Y k (i + 1)) :
    (relCpx P (topCpx k Y)).d (i + 1) i (toRel P (i + 1) w) = toRel P i (sbd i w) :=
  relCpx_d_mk P (topCpx k Y) i ⟨w, Submodule.mem_top⟩

/-- Relative cycles, as a map to the relative complex. -/
def cycMap (i : ℕ) : ModuleCat.of k (relCycles P i) ⟶ (relCpx P (topCpx k Y)).X i :=
  ModuleCat.ofHom (toRel P i ∘ₗ (relCycles P i).subtype)

theorem cycMap_d : ∀ i : ℕ,
    cycMap P i ≫ (relCpx P (topCpx k Y)).d i ((ComplexShape.down ℕ).next i) = 0
  | 0 => by rw [(relCpx P (topCpx k Y)).shape _ _ (by simp), Limits.comp_zero]
  | j + 1 => by
    rw [ChainComplex.next_nat_succ]
    refine ModuleCat.hom_ext (LinearMap.ext fun y => ?_)
    exact (d_toRel P j y.1).trans ((toRel_eq_zero P).2 y.2)

/-- A relative cycle, as a cycle of the relative complex. -/
def cyc (i : ℕ) : ModuleCat.of k (relCycles P i) ⟶ (relCpx P (topCpx k Y)).cycles i :=
  (relCpx P (topCpx k Y)).liftCycles (cycMap P i) _ rfl (cycMap_d P i)

theorem iCycles_cyc {i : ℕ} (y : relCycles P i) :
    (relCpx P (topCpx k Y)).iCycles i (cyc P i y) = toRel P i y :=
  ConcreteCategory.congr_hom ((relCpx P (topCpx k Y)).liftCycles_i (cycMap P i) _ rfl
    (cycMap_d P i)) y

/-- **The class of a relative cycle.** -/
def cls (i : ℕ) : relCycles P i →ₗ[k] (relCpx P (topCpx k Y)).homology i :=
  (cyc P i ≫ (relCpx P (topCpx k Y)).homologyπ i).hom

/-- Two cycles with the same underlying chain are equal. -/
theorem iCycles_injective (K : ChainComplex (ModuleCat.{u} k) ℕ) (i : ℕ) :
    Function.Injective (K.iCycles i) :=
  (ModuleCat.mono_iff_injective (K.iCycles i)).1 inferInstance

theorem cls_eq {i : ℕ} (y : relCycles P i) (z : (relCpx P (topCpx k Y)).cycles i)
    (h : (relCpx P (topCpx k Y)).iCycles i z = toRel P i y) :
    cls P i y = (relCpx P (topCpx k Y)).homologyπ i z :=
  congrArg ((relCpx P (topCpx k Y)).homologyπ i)
    (iCycles_injective _ i ((iCycles_cyc P y).trans h.symm))

theorem cls_surjective : ∀ i, Function.Surjective (cls P i) := fun i α => by
  obtain ⟨z, rfl⟩ := (ModuleCat.epi_iff_surjective
    ((relCpx P (topCpx k Y)).homologyπ i)).1 inferInstance α
  obtain ⟨y, hy⟩ := toRel_surjective P i ((relCpx P (topCpx k Y)).iCycles i z)
  have hmem : y ∈ relCycles P i := by
    rcases i with _ | j
    · exact Submodule.mem_top
    · refine (toRel_eq_zero P).1 ((d_toRel P j y).symm.trans ?_)
      rw [hy, ← ConcreteCategory.comp_apply, HomologicalComplex.iCycles_d]
      rfl
  exact ⟨⟨y, hmem⟩, cls_eq P ⟨y, hmem⟩ z hy.symm⟩

/-- **A relative cycle is zero in homology exactly when it is a boundary modulo `P`.** -/
theorem cls_eq_zero_iff {i : ℕ} (y : relCycles P i) :
    cls P i y = 0 ↔ ∃ w : SC Y k (i + 1), (y : SC Y k i) - sbd i w ∈ P.N i := by
  let K := relCpx P (topCpx k Y)
  let z : K.cycles i := cyc P i y
  have hz : K.iCycles i z = toRel P i y := iCycles_cyc P y
  have hprev : (ComplexShape.down ℕ).prev i = i + 1 := ChainComplex.prev ℕ i
  constructor
  · intro h
    have hex : (ShortComplex.mk (K.toCycles (i + 1) i) (K.homologyπ i) (by simp)).Exact :=
      ShortComplex.exact_of_g_is_cokernel _ (K.homologyIsCokernel (i + 1) i hprev)
    obtain ⟨w', hw'⟩ := (ShortComplex.moduleCat_exact_iff _).1 hex z h
    obtain ⟨w, rfl⟩ := toRel_surjective P (i + 1) w'
    refine ⟨w, (toRel_eq_zero P).1 ?_⟩
    rw [map_sub, sub_eq_zero, ← hz, ← d_toRel]
    refine (congrArg (K.iCycles i) hw').symm.trans ?_
    change K.iCycles i (K.toCycles (i + 1) i (toRel P (i + 1) w)) = _
    rw [← ConcreteCategory.comp_apply, HomologicalComplex.toCycles_i]
  · rintro ⟨w, hw⟩
    have h1 : z = K.toCycles (i + 1) i (toRel P (i + 1) w) := iCycles_injective _ i (by
      rw [hz, ← ConcreteCategory.comp_apply, HomologicalComplex.toCycles_i]
      refine Eq.trans ?_ (d_toRel P i w).symm
      exact sub_eq_zero.1 ((map_sub (toRel P i) _ _).symm.trans ((toRel_eq_zero P).2 hw)))
    rw [cls_eq P y z hz, h1, ← ConcreteCategory.comp_apply,
      HomologicalComplex.toCycles_comp_homologyπ]
    rfl

/-- A chain of `P` has class zero. -/
theorem cls_eq_zero_of_mem {i : ℕ} (y : relCycles P i) (hy : (y : SC Y k i) ∈ P.N i) :
    cls P i y = 0 :=
  (cls_eq_zero_iff P y).2 ⟨0, by rwa [map_zero, sub_zero]⟩

variable {P}

/-- **Enlarging `P` keeps representatives.** -/
theorem relH_cls {P' : SubCpx k Y} (h : Le P P') {i : ℕ} (y : relCycles P i) :
    relH h (le_refl' (topCpx k Y)) i (cls P i y) =
      cls P' i ⟨y, relCycles_mono h i y.2⟩ := by
  let K := relCpx P (topCpx k Y)
  let z : K.cycles i := cyc P i y
  have hz : K.iCycles i z = toRel P i y := iCycles_cyc P y
  rw [cls_eq P y z hz, relH, ← ConcreteCategory.comp_apply,
    HomologicalComplex.homologyπ_naturality, ConcreteCategory.comp_apply]
  refine (cls_eq P' _ _ ?_).symm
  rw [← ConcreteCategory.comp_apply, HomologicalComplex.cyclesMap_i, ConcreteCategory.comp_apply,
    hz, relMap, ChainComplex.ofHom_f]
  rfl

end MathlibExt.RelativeCycles

end
