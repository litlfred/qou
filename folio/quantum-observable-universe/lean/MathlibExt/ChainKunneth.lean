import Mathlib.Algebra.Module.Projective
import MathlibExt.ChainTensor
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.RingTheory.SimpleModule.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Künneth formula for split chain complexes

* `ChainTensor.cls`: the class of a cycle, and `ChainTensor.desc`, maps out of homology given on
  cycles.
* `ChainTensor.cross`: the cross product `H_p(C) ⊗ H_q(D) → H_{p+q}(C ⊗ D)`.
* `ChainTensor.IsSplit`: a complex is split if there are maps `s` with `d s d = d`. Over a
  semisimple ring every complex is split.
* `ChainTensor.kunneth_bijective`: for split complexes over any commutative ring, the sum of the
  cross products over `p + q = n` is bijective.
-/

open CategoryTheory TensorProduct

universe u

namespace ChainTensor

variable {k : Type u} [CommRing k]

section Cls

variable (A : ChainComplex (ModuleCat.{u} k) ℕ) (n : ℕ)

/-- The cycles of degree `n`. -/
noncomputable abbrev Z : Submodule k (A.X n) := LinearMap.ker (A.sc n).g.hom

/-- The class of a cycle. -/
noncomputable def cls : Z A n →ₗ[k] A.homology n :=
  ((A.sc n).moduleCatLeftHomologyData.π ≫ (A.sc n).moduleCatHomologyIso.inv).hom

theorem cls_surjective : Function.Surjective (cls A n) := by
  intro y
  obtain ⟨z, hz⟩ := Submodule.mkQ_surjective _ ((A.sc n).moduleCatHomologyIso.hom y)
  refine ⟨z, ?_⟩
  change (A.sc n).moduleCatHomologyIso.inv (Submodule.mkQ _ z) = y
  rw [hz]
  exact (A.sc n).moduleCatHomologyIso.hom_inv_id_apply y

variable {A n}

theorem mem_Z_iff (z : A.X n) : z ∈ Z A n ↔ A.d n (n - 1) z = 0 := by
  have h : ∀ j, j = n - 1 → (A.d n ((ComplexShape.down ℕ).next n) z = 0 ↔ A.d n j z = 0) := by
    rintro j rfl
    cases n with
    | zero => rw [ChainComplex.next_nat_zero]
    | succ n => rw [ChainComplex.next_nat_succ]; rfl
  exact h _ rfl

theorem mem_Z_succ {p : ℕ} (z : A.X (p + 1)) : z ∈ Z A (p + 1) ↔ dl A p z = 0 :=
  mem_Z_iff z

theorem mem_Z_zero (z : A.X 0) : z ∈ Z A 0 := by
  rw [mem_Z_iff, A.shape 0 (0 - 1) (by simp)]
  rfl

theorem d_mem_Z (w : A.X (n + 1)) : A.d (n + 1) n w ∈ Z A n := by
  rw [mem_Z_iff]
  cases n with
  | zero => rw [A.shape 0 (0 - 1) (by simp)]; rfl
  | succ n => exact dl_dl A n w

theorem toCycles_eq (w : (A.sc n).X₁) :
    ∃ w' : A.X (n + 1), ((A.sc n).moduleCatToCycles w).1 = A.d (n + 1) n w' := by
  have h : (ComplexShape.down ℕ).prev n = n + 1 := ChainComplex.prev ℕ n
  refine ⟨(A.XIsoOfEq h).hom w, ?_⟩
  change (A.d _ n).hom w = (A.d (n + 1) n).hom ((A.XIsoOfEq h).hom.hom w)
  rw [← LinearMap.comp_apply, ← ModuleCat.hom_comp, A.XIsoOfEq_hom_comp_d]

theorem range_le_ker {M : Type u} [AddCommGroup M] [Module k M] (φ : Z A n →ₗ[k] M)
    (hφ : ∀ w : A.X (n + 1), φ ⟨A.d (n + 1) n w, d_mem_Z w⟩ = 0) :
    LinearMap.range (A.sc n).moduleCatToCycles ≤ LinearMap.ker φ := by
  rintro _ ⟨w, rfl⟩
  obtain ⟨w', hw'⟩ := toCycles_eq w
  rw [LinearMap.mem_ker]
  have : (A.sc n).moduleCatToCycles w = ⟨A.d (n + 1) n w', d_mem_Z w'⟩ := Subtype.ext hw'
  rw [this]
  exact hφ w'

/-- A linear map out of homology, given on the cycles, vanishing on the boundaries. -/
noncomputable def desc {M : Type u} [AddCommGroup M] [Module k M] (φ : Z A n →ₗ[k] M)
    (hφ : ∀ w : A.X (n + 1), φ ⟨A.d (n + 1) n w, d_mem_Z w⟩ = 0) : A.homology n →ₗ[k] M :=
  (LinearMap.range (A.sc n).moduleCatToCycles).liftQ φ (range_le_ker φ hφ) ∘ₗ
    ((A.sc n).moduleCatHomologyIso.hom).hom

theorem desc_cls {M : Type u} [AddCommGroup M] [Module k M] (φ : Z A n →ₗ[k] M)
    (hφ : ∀ w : A.X (n + 1), φ ⟨A.d (n + 1) n w, d_mem_Z w⟩ = 0) (z : Z A n) :
    desc φ hφ (cls A n z) = φ z := by
  change (LinearMap.range _).liftQ φ (range_le_ker φ hφ) ((A.sc n).moduleCatHomologyIso.hom
    ((A.sc n).moduleCatHomologyIso.inv (Submodule.mkQ _ z))) = φ z
  rw [Iso.inv_hom_id_apply]
  rfl

theorem cls_d (w : A.X (n + 1)) : cls A n ⟨A.d (n + 1) n w, d_mem_Z w⟩ = 0 := by
  have h : (ComplexShape.down ℕ).prev n = n + 1 := ChainComplex.prev ℕ n
  change (A.sc n).moduleCatHomologyIso.inv (Submodule.mkQ _ _) = 0
  rw [Submodule.mkQ_apply, (Submodule.Quotient.mk_eq_zero _).2, map_zero]
  refine ⟨(A.XIsoOfEq h).inv w, Subtype.ext ?_⟩
  change (A.d _ n).hom ((A.XIsoOfEq h).inv.hom w) = (A.d (n + 1) n).hom w
  rw [← LinearMap.comp_apply, ← ModuleCat.hom_comp, A.XIsoOfEq_inv_comp_d]

theorem exists_of_cls_eq_zero (z : Z A n) (hz : cls A n z = 0) :
    ∃ w : A.X (n + 1), (z : A.X n) = A.d (n + 1) n w := by
  have hi : Function.Injective (A.sc n).moduleCatHomologyIso.inv :=
    (ModuleCat.mono_iff_injective (A.sc n).moduleCatHomologyIso.inv).1 inferInstance
  have h1 : Submodule.mkQ (LinearMap.range (A.sc n).moduleCatToCycles) z = 0 :=
    hi (hz.trans (map_zero _).symm)
  rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero] at h1
  obtain ⟨w, hw⟩ := h1
  obtain ⟨w', hw'⟩ := toCycles_eq w
  exact ⟨w', by rw [← hw', hw]⟩

theorem ext_cls {M : Type u} [AddCommGroup M] [Module k M] {a b : A.homology n →ₗ[k] M}
    (h : ∀ z, a (cls A n z) = b (cls A n z)) : a = b :=
  LinearMap.ext fun y => by
    obtain ⟨z, rfl⟩ := cls_surjective A n y
    exact h z

theorem cls_eq_homologyπ (z : Z A n) :
    cls A n z = A.homologyπ n ((A.sc n).moduleCatCyclesIso.inv z) :=
  (ShortComplex.moduleCatCyclesIso_inv_π_apply (A.sc n) z).symm

theorem f_mem_Z {B : ChainComplex (ModuleCat.{u} k) ℕ} (f : A ⟶ B) (z : Z A n) :
    (f.f n).hom z ∈ Z B n := by
  rw [mem_Z_iff]
  have := congrArg (fun φ => ModuleCat.Hom.hom φ (z : A.X n)) (f.comm n (n - 1))
  simp only [ModuleCat.hom_comp, LinearMap.comp_apply] at this
  change (B.d n (n - 1)).hom ((f.f n).hom z) = 0
  rw [this, (mem_Z_iff (z : A.X n)).1 z.2, map_zero]

theorem homologyMap_cls {B : ChainComplex (ModuleCat.{u} k) ℕ} (f : A ⟶ B) (z : Z A n) :
    HomologicalComplex.homologyMap f n (cls A n z) = cls B n ⟨(f.f n).hom z, f_mem_Z f z⟩ := by
  rw [cls_eq_homologyπ, cls_eq_homologyπ]
  rw [← ConcreteCategory.comp_apply, HomologicalComplex.homologyπ_naturality,
    ConcreteCategory.comp_apply]
  congr 1
  refine (ModuleCat.mono_iff_injective (B.iCycles n)).1 inferInstance ?_
  rw [← ConcreteCategory.comp_apply, HomologicalComplex.cyclesMap_i, ConcreteCategory.comp_apply]
  change (f.f n).hom ((A.sc n).iCycles ((A.sc n).moduleCatCyclesIso.inv z)) =
    (B.sc n).iCycles ((B.sc n).moduleCatCyclesIso.inv _)
  rw [← ConcreteCategory.comp_apply, ShortComplex.moduleCatCyclesIso_inv_iCycles,
    ← ConcreteCategory.comp_apply, ShortComplex.moduleCatCyclesIso_inv_iCycles]
  rfl

end Cls

/-! ## The cross product -/

section Cross

variable (C D : ChainComplex (ModuleCat.{u} k) ℕ)

theorem get_zero {n : ℕ} (p q : ℕ) (h : p + q = n) : get C D p q h 0 = 0 := map_zero _

theorem ins_mem_Z {p q n : ℕ} (h : p + q = n) (z : Z C p) (w : Z D q) :
    ins C D p q h ((z : C.X p) ⊗ₜ (w : D.X q)) ∈ Z (complex C D) n := by
  cases n with
  | zero => exact mem_Z_zero _
  | succ m =>
    rw [mem_Z_succ]
    change ((complex C D).d (m + 1) m).hom _ = 0
    rw [complex_d]
    refine get_ext C D fun a b hab => ?_
    rw [get_dAux, get_zero]
    by_cases h1 : a + 1 = p ∧ b = q
    · obtain ⟨rfl, rfl⟩ := h1
      rw [get_ins_self C D, get_ins_ne C D _ _ _ ?_, map_zero, smul_zero, add_zero,
        TensorProduct.map_tmul, (mem_Z_succ (z : C.X (a + 1))).1 z.2, TensorProduct.zero_tmul]
      all_goals try omega
    · rw [get_ins_ne C D _ _ _ h1, map_zero, zero_add]
      by_cases h2 : a = p ∧ b + 1 = q
      · obtain ⟨rfl, rfl⟩ := h2
        rw [get_ins_self C D, TensorProduct.map_tmul, (mem_Z_succ (w : D.X (b + 1))).1 w.2,
          TensorProduct.tmul_zero, smul_zero]
      · rw [get_ins_ne C D _ _ _ h2, map_zero, smul_zero]

theorem dAux_ins_left {p q m : ℕ} (h : p + q = m) (w' : C.X (p + 1)) (w : Z D q) :
    dAux C D m (ins C D (p + 1) q (by omega) (w' ⊗ₜ (w : D.X q))) =
      ins C D p q h (dl C p w' ⊗ₜ (w : D.X q)) := by
  refine get_ext C D fun a b hab => ?_
  rw [get_dAux]
  by_cases h1 : a = p ∧ b = q
  · obtain ⟨rfl, rfl⟩ := h1
    rw [get_ins_self C D, get_ins_self C D, TensorProduct.map_tmul, LinearMap.id_apply]
    rw [get_ins_ne C D _ _ _ ?_, map_zero, smul_zero, add_zero]
    omega
  · rw [get_ins_ne C D _ _ _ ?_, map_zero, zero_add, get_ins_ne C D _ _ _ h1]
    all_goals try omega
    by_cases h2 : a = p + 1 ∧ b + 1 = q
    · obtain ⟨rfl, rfl⟩ := h2
      rw [get_ins_self C D, TensorProduct.map_tmul, (mem_Z_succ (w : D.X (b + 1))).1 w.2,
        TensorProduct.tmul_zero, smul_zero]
    · rw [get_ins_ne C D _ _ _ h2, map_zero, smul_zero]

theorem dAux_ins_right {p q m : ℕ} (h : p + q = m) (z : Z C p) (w' : D.X (q + 1)) :
    dAux C D m (ins C D p (q + 1) (by omega) ((z : C.X p) ⊗ₜ w')) =
      ((-1 : k) ^ p) • ins C D p q h ((z : C.X p) ⊗ₜ dl D q w') := by
  refine get_ext C D fun a b hab => ?_
  rw [get_dAux, map_smul]
  by_cases h1 : a = p ∧ b = q
  · obtain ⟨rfl, rfl⟩ := h1
    rw [get_ins_self C D, get_ins_self C D, TensorProduct.map_tmul, LinearMap.id_apply,
      get_ins_ne C D _ _ _ ?_, map_zero, zero_add]
    omega
  · rw [get_ins_ne C D (a := a) (b := b + 1) _ _ _ ?_, map_zero, smul_zero, add_zero,
      get_ins_ne C D _ _ _ h1, smul_zero]
    · by_cases h2 : a + 1 = p ∧ b = q + 1
      · obtain ⟨rfl, rfl⟩ := h2
        rw [get_ins_self C D, TensorProduct.map_tmul, (mem_Z_succ (z : C.X (a + 1))).1 z.2,
          TensorProduct.zero_tmul]
      · rw [get_ins_ne C D _ _ _ h2, map_zero]
    · omega

variable {C D}

/-- The cross product of cycles. -/
noncomputable def crossZ {p q n : ℕ} (h : p + q = n) :
    Z C p →ₗ[k] Z D q →ₗ[k] Z (complex C D) n :=
  LinearMap.mk₂ k (fun z w => ⟨ins C D p q h ((z : C.X p) ⊗ₜ (w : D.X q)), ins_mem_Z C D h z w⟩)
    (fun z z' w => Subtype.ext (by simp [TensorProduct.add_tmul]))
    (fun c z w => Subtype.ext (by
      change ins C D p q h ((c • (z : C.X p)) ⊗ₜ (w : D.X q)) = c • ins C D p q h _
      rw [← TensorProduct.smul_tmul', map_smul]))
    (fun z w w' => Subtype.ext (by simp [TensorProduct.tmul_add]))
    (fun c z w => Subtype.ext (by simp [TensorProduct.tmul_smul]))

theorem crossZ_apply {p q n : ℕ} (h : p + q = n) (z : Z C p) (w : Z D q) :
    (crossZ h z w).1 = ins C D p q h ((z : C.X p) ⊗ₜ (w : D.X q)) := rfl

/-- The cross product with a fixed cycle, on homology. -/
noncomputable def crossR {p q n : ℕ} (h : p + q = n) (z : Z C p) :
    D.homology q →ₗ[k] (complex C D).homology n :=
  desc (cls (complex C D) n ∘ₗ crossZ h z) fun w' => by
    have e : crossZ h z ⟨D.d (q + 1) q w', d_mem_Z w'⟩ = ((-1 : k) ^ p) •
        ⟨(complex C D).d (n + 1) n (ins C D p (q + 1) (by omega) ((z : C.X p) ⊗ₜ w')),
          d_mem_Z _⟩ := by
      refine Subtype.ext ?_
      change ins C D p q h ((z : C.X p) ⊗ₜ dl D q w') =
        ((-1 : k) ^ p) • ((complex C D).d (n + 1) n).hom (ins C D p (q + 1) _ ((z : C.X p) ⊗ₜ w'))
      rw [complex_d, dAux_ins_right C D h, neg_one_pow_smul_smul]
    rw [LinearMap.comp_apply, e, map_smul, cls_d, smul_zero]

theorem crossR_cls {p q n : ℕ} (h : p + q = n) (z : Z C p) (w : Z D q) :
    crossR h z (cls D q w) = cls (complex C D) n (crossZ h z w) :=
  desc_cls _ _ w

/-- The cross product, linear in the first cycle. -/
noncomputable def crossL {p q n : ℕ} (h : p + q = n) :
    Z C p →ₗ[k] D.homology q →ₗ[k] (complex C D).homology n where
  toFun := crossR h
  map_add' z z' := ext_cls fun w => by
    rw [LinearMap.add_apply, crossR_cls, crossR_cls, crossR_cls, map_add, LinearMap.add_apply,
      map_add]
  map_smul' c z := ext_cls fun w => by
    rw [LinearMap.smul_apply, crossR_cls, crossR_cls, map_smul, LinearMap.smul_apply, map_smul,
      RingHom.id_apply]

/-- **The cross product** `H_p(C) ⊗ H_q(D) → H_n(C ⊗ D)`, for `p + q = n`. -/
noncomputable def cross {p q n : ℕ} (h : p + q = n) :
    C.homology p ⊗[k] D.homology q →ₗ[k] (complex C D).homology n :=
  TensorProduct.lift (desc (crossL h) fun w' => ext_cls fun w => by
    change crossR h _ (cls D q w) = 0
    rw [crossR_cls]
    have e : crossZ h ⟨C.d (p + 1) p w', d_mem_Z w'⟩ w =
        ⟨(complex C D).d (n + 1) n (ins C D (p + 1) q (by omega) (w' ⊗ₜ (w : D.X q))),
          d_mem_Z _⟩ := by
      refine Subtype.ext ?_
      change ins C D p q h (dl C p w' ⊗ₜ (w : D.X q)) = ((complex C D).d (n + 1) n).hom _
      rw [complex_d, dAux_ins_left C D h]
    rw [e, cls_d])

theorem cross_cls {p q n : ℕ} (h : p + q = n) (z : Z C p) (w : Z D q) :
    cross h (cls C p z ⊗ₜ cls D q w) = cls (complex C D) n (crossZ h z w) := by
  rw [cross, TensorProduct.lift.tmul, desc_cls]
  exact crossR_cls h z w

theorem mapAux_ins {C' D' : ChainComplex (ModuleCat.{u} k) ℕ} (f : C ⟶ C') (g : D ⟶ D')
    {p q n : ℕ} (h : p + q = n) (t : C.X p ⊗[k] D.X q) :
    mapAux f g n (ins C D p q h t) = ins C' D' p q h (TensorProduct.map (fl f p) (fl g q) t) := by
  refine get_ext C' D' fun a b hab => ?_
  rw [get_mapAux]
  by_cases h1 : a = p ∧ b = q
  · obtain ⟨rfl, rfl⟩ := h1
    rw [get_ins_self, get_ins_self]
  · rw [get_ins_ne C D _ _ _ h1, get_ins_ne C' D' _ _ _ h1, map_zero]

theorem cross_naturality {C' D' : ChainComplex (ModuleCat.{u} k) ℕ} (f : C ⟶ C') (g : D ⟶ D')
    {p q n : ℕ} (h : p + q = n) (x : C.homology p ⊗[k] D.homology q) :
    cross h (TensorProduct.map (HomologicalComplex.homologyMap f p).hom
      (HomologicalComplex.homologyMap g q).hom x) =
      HomologicalComplex.homologyMap (map f g) n (cross h x) := by
  induction x using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero, map_zero, map_zero]
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  | tmul x y =>
    obtain ⟨z, rfl⟩ := cls_surjective C p x
    obtain ⟨w, rfl⟩ := cls_surjective D q y
    rw [TensorProduct.map_tmul]
    change cross h (HomologicalComplex.homologyMap f p (cls C p z) ⊗ₜ
      HomologicalComplex.homologyMap g q (cls D q w)) = _
    rw [homologyMap_cls, homologyMap_cls, cross_cls, cross_cls, homologyMap_cls]
    congr 1
    refine Subtype.ext ?_
    change ins C' D' p q h _ = mapAux f g n (ins C D p q h _)
    rw [mapAux_ins, TensorProduct.map_tmul]

end Cross

/-! ## The Künneth map -/

section Kunneth

variable (C D : ChainComplex (ModuleCat.{u} k) ℕ)

/-- **The Künneth map** `⊕_{p + q = n} H_p(C) ⊗ H_q(D) → H_n(C ⊗ D)`. -/
noncomputable def kunneth (n : ℕ) :
    (∀ pq : Pair n, C.homology pq.1.1 ⊗[k] D.homology pq.1.2) →ₗ[k] (complex C D).homology n :=
  ∑ pq : Pair n, cross (sum_eq pq) ∘ₗ
    LinearMap.proj (R := k) (φ := fun pq : Pair n => C.homology pq.1.1 ⊗[k] D.homology pq.1.2) pq

variable {C D}

/-- The maps induced on the source of the Künneth map. -/
noncomputable def kunnethSrcMap {C' D' : ChainComplex (ModuleCat.{u} k) ℕ} (f : C ⟶ C') (g : D ⟶ D')
    (n : ℕ) : (∀ pq : Pair n, C.homology pq.1.1 ⊗[k] D.homology pq.1.2) →ₗ[k]
      (∀ pq : Pair n, C'.homology pq.1.1 ⊗[k] D'.homology pq.1.2) :=
  LinearMap.pi fun pq => TensorProduct.map (HomologicalComplex.homologyMap f pq.1.1).hom
    (HomologicalComplex.homologyMap g pq.1.2).hom ∘ₗ LinearMap.proj pq

theorem kunneth_naturality {C' D' : ChainComplex (ModuleCat.{u} k) ℕ} (f : C ⟶ C') (g : D ⟶ D')
    (n : ℕ) (x : ∀ pq : Pair n, C.homology pq.1.1 ⊗[k] D.homology pq.1.2) :
    kunneth C' D' n (kunnethSrcMap f g n x) =
      HomologicalComplex.homologyMap (map f g) n (kunneth C D n x) := by
  simp only [kunneth, LinearMap.sum_apply, LinearMap.comp_apply,
    LinearMap.proj_apply, map_sum]
  refine Finset.sum_congr rfl fun pq _ => ?_
  exact cross_naturality f g (sum_eq pq) (x pq)

end Kunneth

/-! ## Complexes with zero differential -/

section ZeroDiff

variable {A : ChainComplex (ModuleCat.{u} k) ℕ} (hA : ∀ n, A.d (n + 1) n = 0)

include hA in
theorem mem_Z_of_zero {n : ℕ} (x : A.X n) : x ∈ Z A n := by
  cases n with
  | zero => exact mem_Z_zero x
  | succ m =>
    rw [mem_Z_succ]
    change (A.d (m + 1) m).hom x = 0
    rw [hA]; rfl

include hA in
theorem cls_injective_of_zero (n : ℕ) : Function.Injective (cls A n) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro z hz
  obtain ⟨w, hw⟩ := exists_of_cls_eq_zero z hz
  refine Subtype.ext ?_
  rw [hw, hA]
  rfl

/-- For a complex with zero differential, the chains are the homology. -/
noncomputable def clsZero (n : ℕ) : A.X n ≃ₗ[k] A.homology n :=
  LinearEquiv.ofBijective (cls A n ∘ₗ LinearMap.codRestrict (Z A n) LinearMap.id
      (mem_Z_of_zero hA))
    ⟨(cls_injective_of_zero hA n).comp fun _ _ h => congrArg Subtype.val h,
      fun y => by
        obtain ⟨z, rfl⟩ := cls_surjective A n y
        exact ⟨z, congrArg (cls A n) (Subtype.ext rfl)⟩⟩

theorem clsZero_apply {n : ℕ} (x : A.X n) : clsZero hA n x = cls A n ⟨x, mem_Z_of_zero hA x⟩ :=
  rfl

variable {B : ChainComplex (ModuleCat.{u} k) ℕ} (hB : ∀ n, B.d (n + 1) n = 0)

include hA hB in
theorem complex_d_zero (n : ℕ) : (complex A B).d (n + 1) n = 0 := by
  ext x : 2
  rw [complex_d]
  refine get_ext A B fun p q h => ?_
  rw [get_dAux]
  have e1 : dl A p = 0 := by rw [dl, hA]; rfl
  have e2 : dl B q = 0 := by rw [dl, hB]; rfl
  rw [e1, e2, TensorProduct.map_zero_left, TensorProduct.map_zero_right, LinearMap.zero_apply,
    LinearMap.zero_apply, smul_zero, add_zero]
  rfl

theorem sum_ins {C D : ChainComplex (ModuleCat.{u} k) ℕ} {n : ℕ} (x : X C D n) :
    ∑ pq : Pair n, ins C D pq.1.1 pq.1.2 (sum_eq pq) (x pq) = x :=
  Finset.univ_sum_single x

include hA hB in
theorem kunneth_bijective_of_zero (n : ℕ) : Function.Bijective (kunneth A B n) := by
  let e1 : X A B n ≃ₗ[k] (∀ pq : Pair n, A.homology pq.1.1 ⊗[k] B.homology pq.1.2) :=
    LinearEquiv.piCongrRight fun pq => TensorProduct.congr (clsZero hA _) (clsZero hB _)
  have key : ∀ x, kunneth A B n (e1 x) = clsZero (complex_d_zero hA hB) n x := by
    intro x
    have hc : ∀ (pq : Pair n) (t : A.X pq.1.1 ⊗[k] B.X pq.1.2),
        cross (sum_eq pq) (TensorProduct.map (clsZero hA pq.1.1).toLinearMap
          (clsZero hB pq.1.2).toLinearMap t) =
          clsZero (complex_d_zero hA hB) n (ins A B pq.1.1 pq.1.2 (sum_eq pq) t) := by
      intro pq t
      induction t using TensorProduct.induction_on with
      | zero => rw [map_zero, map_zero, map_zero, map_zero]
      | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
      | tmul a b =>
        rw [TensorProduct.map_tmul, LinearEquiv.coe_coe, LinearEquiv.coe_coe, clsZero_apply,
          clsZero_apply, cross_cls, clsZero_apply]
        rfl
    simp only [kunneth, LinearMap.sum_apply, LinearMap.comp_apply,
      LinearMap.proj_apply]
    conv_rhs => rw [← sum_ins x, map_sum]
    refine Finset.sum_congr rfl fun pq _ => ?_
    exact hc pq (x pq)
  have hk : ⇑(kunneth A B n) = ⇑(clsZero (complex_d_zero hA hB) n) ∘ ⇑e1.symm := by
    funext y
    obtain ⟨x, rfl⟩ := e1.surjective y
    rw [Function.comp_apply, LinearEquiv.symm_apply_apply, key]
  rw [hk]
  exact (clsZero (complex_d_zero hA hB) n).bijective.comp e1.symm.bijective

end ZeroDiff

/-! ## Split complexes

A complex is split if there are maps `s` with `d s d = d`. Then it is chain homotopy equivalent to
its homology, with zero differential: the restriction `sec` of `s` to the boundaries gives the
retraction `ret x = x - sec (d x)` onto the cycles, the map `z ↦ z - d (s z)` gives a section `sect`
of the class map and the inclusion `incl` of homology, and `hmt = sec ∘ (ret - incl ∘ prj)` is a
homotopy `1 - incl ∘ prj = d hmt + hmt d`. -/

/-- A chain complex is split if there are maps `s` with `d s d = d`. -/
class IsSplit (A : ChainComplex (ModuleCat.{u} k) ℕ) : Prop where
  exists_section (n : ℕ) : ∃ s : A.X n →ₗ[k] A.X (n + 1), ∀ x, dl A n (s (dl A n x)) = dl A n x

/-- Over a semisimple ring every complex is split. -/
instance [IsSemisimpleRing k] (A : ChainComplex (ModuleCat.{u} k) ℕ) : IsSplit A where
  exists_section n := by
    obtain ⟨s, hs⟩ := IsSemisimpleModule.lifting_property (dl A n).rangeRestrict
      (dl A n).surjective_rangeRestrict LinearMap.id
    obtain ⟨p, hp⟩ := IsSemisimpleModule.extension_property (LinearMap.range (dl A n)).subtype
      (Submodule.injective_subtype _) LinearMap.id
    refine ⟨s ∘ₗ p, fun x => ?_⟩
    have h : p (dl A n x) = (dl A n).rangeRestrict x :=
      LinearMap.congr_fun hp ((dl A n).rangeRestrict x)
    refine (congrArg (fun y => dl A n (s y)) h).trans ?_
    exact congrArg Subtype.val (LinearMap.congr_fun hs ((dl A n).rangeRestrict x))

section Split

variable (A : ChainComplex (ModuleCat.{u} k) ℕ) [IsSplit A]

/-- The boundaries of degree `n`. -/
noncomputable abbrev Bd (n : ℕ) : Submodule k (A.X n) := LinearMap.range (dl A n)

/-- Maps `s` with `d s d = d`. -/
noncomputable def spl (n : ℕ) : A.X n →ₗ[k] A.X (n + 1) := (IsSplit.exists_section n).choose

theorem dl_spl_dl (n : ℕ) (x : A.X (n + 1)) : dl A n (spl A n (dl A n x)) = dl A n x :=
  (IsSplit.exists_section n).choose_spec x

/-- A section of the differential onto the boundaries. -/
noncomputable def sec (n : ℕ) : Bd A n →ₗ[k] A.X (n + 1) := spl A n ∘ₗ (Bd A n).subtype

theorem dl_sec (n : ℕ) (b : Bd A n) : dl A n (sec A n b) = b := by
  obtain ⟨_, x, rfl⟩ := b
  exact dl_spl_dl A n x

/-- The retraction onto the cycles, `x ↦ x - sec (d x)`. -/
noncomputable def ret : ∀ n, A.X n →ₗ[k] A.X n
  | 0 => LinearMap.id
  | m + 1 => LinearMap.id - sec A m ∘ₗ (dl A m).rangeRestrict

theorem ret_succ (m : ℕ) (x : A.X (m + 1)) :
    ret A (m + 1) x = x - sec A m ((dl A m).rangeRestrict x) := rfl

theorem ret_mem : ∀ {n} (x : A.X n), ret A n x ∈ Z A n
  | 0, x => mem_Z_zero _
  | m + 1, x => by
    rw [mem_Z_succ, ret_succ, map_sub, dl_sec]
    exact sub_eq_zero.2 rfl

theorem ret_of_mem : ∀ {n} (z : A.X n), z ∈ Z A n → ret A n z = z
  | 0, _, _ => rfl
  | m + 1, z, hz => by
    have h0 : (dl A m).rangeRestrict z = 0 := Subtype.ext ((mem_Z_succ z).1 hz)
    rw [ret_succ, h0, map_zero, sub_zero]

/-- The retraction onto the cycles, as a map to the cycles. -/
noncomputable def retZ (n : ℕ) : A.X n →ₗ[k] Z A n :=
  LinearMap.codRestrict _ (ret A n) fun x => ret_mem A x

/-- A section of the class map, `z ↦ z - d (s z)`. -/
noncomputable def sect (n : ℕ) : A.homology n →ₗ[k] Z A n :=
  desc (LinearMap.id - LinearMap.codRestrict (Z A n) (dl A n ∘ₗ spl A n) (fun _ => d_mem_Z _) ∘ₗ
    (Z A n).subtype) fun w => Subtype.ext (sub_eq_zero.2 (dl_spl_dl A n w).symm)

theorem cls_sect (n : ℕ) (y : A.homology n) : cls A n (sect A n y) = y := by
  obtain ⟨z, rfl⟩ := cls_surjective A n y
  refine (congrArg (cls A n) (desc_cls _ _ z)).trans ((map_sub _ _ _).trans ?_)
  exact (congrArg _ (cls_d _)).trans (sub_zero _)

/-- The inclusion of homology into the chains. -/
noncomputable def incl (n : ℕ) : A.homology n →ₗ[k] A.X n := (Z A n).subtype ∘ₗ sect A n

/-- The projection of the chains onto homology. -/
noncomputable def prj (n : ℕ) : A.X n →ₗ[k] A.homology n := cls A n ∘ₗ retZ A n

theorem retZ_of_mem {n : ℕ} (z : Z A n) : retZ A n z = z := Subtype.ext (ret_of_mem A _ z.2)

theorem prj_incl (n : ℕ) (y : A.homology n) : prj A n (incl A n y) = y := by
  change cls A n (retZ A n (sect A n y)) = y
  rw [retZ_of_mem, cls_sect]

/-- The homology of a split complex of projective modules is projective. -/
theorem projective_homology (n : ℕ) [Module.Projective k (A.X n)] :
    Module.Projective k (A.homology n) :=
  Module.Projective.of_split (incl A n) (prj A n) (LinearMap.ext (prj_incl A n))

theorem dl_incl (m : ℕ) (y : A.homology (m + 1)) : dl A m (incl A (m + 1) y) = 0 :=
  (mem_Z_succ _).1 (sect A (m + 1) y).2

theorem prj_dl (m : ℕ) (x : A.X (m + 1)) : prj A m (dl A m x) = 0 := by
  change cls A m (retZ A m (dl A m x)) = 0
  rw [show retZ A m (dl A m x) = ⟨_, d_mem_Z x⟩ from Subtype.ext (ret_of_mem A _ (d_mem_Z x)),
    cls_d]

/-- Homology as a complex with zero differential. -/
noncomputable def hcx : ChainComplex (ModuleCat.{u} k) ℕ :=
  ChainComplex.of (fun n => A.homology n) (fun _ => 0) fun _ => CategoryTheory.Limits.zero_comp

omit [IsSplit A] in
theorem hcx_d (n : ℕ) : (hcx A).d (n + 1) n = 0 := by
  rw [hcx]; exact ChainComplex.of_d (fun n => A.homology n) (fun m => (0 : A.homology (m + 1) ⟶ A.homology m)) n

/-- The inclusion of homology, as a chain map. -/
noncomputable def inclHom : hcx A ⟶ A where
  f n := ModuleCat.ofHom (incl A n)
  comm' := by
    rintro _ j rfl
    rw [hcx_d, CategoryTheory.Limits.zero_comp]
    exact ModuleCat.hom_ext (LinearMap.ext fun y => dl_incl A j y)

/-- The projection onto homology, as a chain map. -/
noncomputable def prjHom : A ⟶ hcx A where
  f n := ModuleCat.ofHom (prj A n)
  comm' := by
    rintro _ j rfl
    rw [hcx_d, CategoryTheory.Limits.comp_zero]
    exact ModuleCat.hom_ext (LinearMap.ext fun x => (prj_dl A j x).symm)

theorem inclHom_prjHom : inclHom A ≫ prjHom A = 𝟙 _ :=
  HomologicalComplex.hom_ext _ _ fun n =>
    ModuleCat.hom_ext (LinearMap.ext fun y => prj_incl A n y)

theorem sub_mem_Bd (n : ℕ) (x : A.X n) : ret A n x - incl A n (prj A n x) ∈ Bd A n := by
  obtain ⟨w, hw⟩ := exists_of_cls_eq_zero (retZ A n x - sect A n (prj A n x)) (by
    rw [map_sub, cls_sect]
    exact sub_self _)
  exact ⟨w, hw.symm⟩

/-- The homotopy `1 - incl ∘ prj = d hmt + hmt d`. -/
noncomputable def hmt (n : ℕ) : A.X n →ₗ[k] A.X (n + 1) :=
  sec A n ∘ₗ LinearMap.codRestrict (Bd A n) (ret A n - incl A n ∘ₗ prj A n) (sub_mem_Bd A n)

theorem dl_hmt (n : ℕ) (x : A.X n) : dl A n (hmt A n x) = ret A n x - incl A n (prj A n x) :=
  dl_sec A n _

theorem hmt_dl (m : ℕ) (x : A.X (m + 1)) :
    hmt A m (dl A m x) = sec A m ((dl A m).rangeRestrict x) := by
  refine congrArg (sec A m) (Subtype.ext ?_)
  change ret A m (dl A m x) - incl A m (prj A m (dl A m x)) = dl A m x
  rw [ret_of_mem A _ (d_mem_Z x), prj_dl, map_zero, sub_zero]

theorem htpy_zero : (𝟙 A : A ⟶ A).f 0 - (prjHom A ≫ inclHom A).f 0 =
    ModuleCat.ofHom (hmt A 0) ≫ A.d 1 0 := by
  refine ModuleCat.hom_ext (LinearMap.ext fun x => ?_)
  rw [ModuleCat.hom_sub, LinearMap.sub_apply]
  change x - incl A 0 (prj A 0 x) = dl A 0 (hmt A 0 x)
  rw [dl_hmt]
  rfl

theorem htpy_succ (n : ℕ) : (𝟙 A : A ⟶ A).f (n + 1) - (prjHom A ≫ inclHom A).f (n + 1) =
    ModuleCat.ofHom (hmt A (n + 1)) ≫ A.d (n + 2) (n + 1) + A.d (n + 1) n ≫
      ModuleCat.ofHom (hmt A n) := by
  refine ModuleCat.hom_ext (LinearMap.ext fun x => ?_)
  rw [ModuleCat.hom_sub, ModuleCat.hom_add, LinearMap.sub_apply, LinearMap.add_apply]
  change x - incl A (n + 1) (prj A (n + 1) x) =
    dl A (n + 1) (hmt A (n + 1) x) + hmt A n (dl A n x)
  rw [dl_hmt, hmt_dl, ret_succ]
  abel

theorem homologyMap_prjHom_inclHom (n : ℕ) :
    HomologicalComplex.homologyMap (prjHom A ≫ inclHom A) n = 𝟙 _ := by
  rw [← homologyMap_eq_of_htpy (𝟙 A) _ (fun n => ModuleCat.ofHom (hmt A n)) (htpy_zero A)
    (htpy_succ A) n, HomologicalComplex.homologyMap_id]

theorem homologyMap_inclHom_bijective (n : ℕ) :
    Function.Bijective (HomologicalComplex.homologyMap (inclHom A) n) :=
  (ConcreteCategory.isIso_iff_bijective _).1
    ⟨⟨HomologicalComplex.homologyMap (prjHom A) n,
      by rw [← HomologicalComplex.homologyMap_comp, inclHom_prjHom,
        HomologicalComplex.homologyMap_id],
      by rw [← HomologicalComplex.homologyMap_comp, homologyMap_prjHom_inclHom]⟩⟩

end Split

/-! ## The Künneth theorem -/

section KunnethSplit

variable (C D : ChainComplex (ModuleCat.{u} k) ℕ) [IsSplit C] [IsSplit D]

theorem homologyMap_map_inclHom_bijective (n : ℕ) :
    Function.Bijective (HomologicalComplex.homologyMap (map (inclHom C) (inclHom D)) n) := by
  have e1 : map (inclHom C) (inclHom D) ≫ map (prjHom C) (prjHom D) = 𝟙 _ := by
    rw [← map_comp, inclHom_prjHom, inclHom_prjHom, map_id]
  have e2 : HomologicalComplex.homologyMap (map (prjHom C) (prjHom D) ≫
      map (inclHom C) (inclHom D)) n = 𝟙 _ := by
    rw [← map_comp, ← homologyMap_map_left (f := 𝟙 C) (Hc := fun n => ModuleCat.ofHom (hmt C n))
      (prjHom D ≫ inclHom D) (htpy_zero C) (htpy_succ C) n,
      ← homologyMap_map_right (g := 𝟙 D) (Hd := fun n => ModuleCat.ofHom (hmt D n))
      (𝟙 C) (htpy_zero D) (htpy_succ D) n, map_id, HomologicalComplex.homologyMap_id]
  exact (ConcreteCategory.isIso_iff_bijective _).1
    ⟨⟨HomologicalComplex.homologyMap (map (prjHom C) (prjHom D)) n,
      by rw [← HomologicalComplex.homologyMap_comp, e1, HomologicalComplex.homologyMap_id],
      by rw [← HomologicalComplex.homologyMap_comp, e2]⟩⟩

theorem kunnethSrcMap_inclHom_bijective (n : ℕ) :
    Function.Bijective (kunnethSrcMap (inclHom C) (inclHom D) n) := by
  let e : (∀ pq : Pair n, (hcx C).homology pq.1.1 ⊗[k] (hcx D).homology pq.1.2) ≃ₗ[k]
      (∀ pq : Pair n, C.homology pq.1.1 ⊗[k] D.homology pq.1.2) :=
    LinearEquiv.piCongrRight fun pq => TensorProduct.congr
      (LinearEquiv.ofBijective _ (homologyMap_inclHom_bijective C pq.1.1))
      (LinearEquiv.ofBijective _ (homologyMap_inclHom_bijective D pq.1.2))
  have : ⇑(kunnethSrcMap (inclHom C) (inclHom D) n) = ⇑e := rfl
  rw [this]
  exact e.bijective

/-- **The Künneth theorem** for split complexes over a commutative ring:
`⊕_{p + q = n} H_p(C) ⊗ H_q(D) ≅ H_n(C ⊗ D)` by the cross product. -/
theorem kunneth_bijective (n : ℕ) : Function.Bijective (kunneth C D n) := by
  have eq : ⇑(kunneth C D n) ∘ ⇑(kunnethSrcMap (inclHom C) (inclHom D) n) =
      ⇑(HomologicalComplex.homologyMap (map (inclHom C) (inclHom D)) n) ∘
        ⇑(kunneth (hcx C) (hcx D) n) :=
    funext fun x => kunneth_naturality (inclHom C) (inclHom D) n x
  refine (Function.Bijective.of_comp_iff _ (kunnethSrcMap_inclHom_bijective C D n)).1 ?_
  rw [eq]
  exact (homologyMap_map_inclHom_bijective C D n).comp
    (kunneth_bijective_of_zero (hcx_d C) (hcx_d D) n)

end KunnethSplit

end ChainTensor
