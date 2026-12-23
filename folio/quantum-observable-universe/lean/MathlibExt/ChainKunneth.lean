import MathlibExt.ChainTensor
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat

/-!
# The Künneth formula for chain complexes over a semisimple ring

* `ChainTensor.cls`: the class of a cycle, and `ChainTensor.desc`, maps out of homology given on
  cycles.
* `ChainTensor.cross`: the cross product `H_p(C) ⊗ H_q(D) → H_{p+q}(C ⊗ D)`.
* `ChainTensor.kunneth_bijective`: over a semisimple ring, the sum of the cross products over
  `p + q = n` is bijective.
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

end ChainTensor
