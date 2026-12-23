import MathlibExt.BlockHomology
import MathlibExt.HigherKGroup
import MathlibExt.RationalHurewicz
import QOU.Transcendental.MathlibExt.PlusCovering
import QOU.Transcendental.MathlibExt.SingularPi

/-!
# The rational K-groups of a ring are primitive homology

Let `R` be a ring. For `n ≥ 2` the rational group `K_n(R) ⊗ ℚ`, for Quillen's `K_n(R) = π_n(BGL(R)⁺)`,
is the primitive part of `H_n(GL(R); ℚ)` (`KTheory.rationalKEquiv`).

The universal covering `X` of `BGL(R)⁺` is simply connected, with the homology of `E(R)`, by a map of
simplicial sets from the nerve of `E(R)` to the singular simplicial set of `X`. This is an isomorphism
of coalgebras. The block sum of matrices gives a product on the homology of `E(R)`, and the rational
Hurewicz theorem applies.
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace SSet

variable {k : Type u} [CommRing k] {X Y : SSet.{u}}

theorem HTmap_bijective (g : X ⟶ Y) (h : ∀ n, Function.Bijective (Hmap k g n)) :
    Function.Bijective (HTmap k g) := by
  constructor
  · refine (injective_iff_map_eq_zero _).2 fun x hx => HT_ext fun n => (h n).1 ?_
    rw [← π_HTmap, hx, map_zero, map_zero, map_zero]
  · intro y
    induction y using HT_induction with
    | h0 => exact ⟨0, map_zero _⟩
    | ha a b ha hb =>
      obtain ⟨a, rfl⟩ := ha
      obtain ⟨b, rfl⟩ := hb
      exact ⟨a + b, map_add _ _ _⟩
    | hι n y =>
      obtain ⟨x, rfl⟩ := (h n).2 y
      exact ⟨ι k X n x, HTmap_ι g n x⟩

variable [IsSemisimpleRing k] (g : X ⟶ Y) (h : ∀ n, Function.Bijective (Hmap k g n))

/-- A map that is an isomorphism on homology gives an isomorphism of coalgebras. -/
noncomputable def HTcoalgEquiv : HT k X ≃ₗc[k] HT k Y :=
  { HTcoalgHom k g, LinearEquiv.ofBijective (HTmap k g) (HTmap_bijective g h) with }

theorem HTcoalgEquiv_symm_ι (n : ℕ) (x : H k X n) :
    (HTcoalgEquiv g h).symm (ι k Y n (Hmap k g n x)) = ι k X n x := by
  exact (LinearEquiv.symm_apply_eq (LinearEquiv.ofBijective (HTmap k g) (HTmap_bijective g h))).2
    (HTmap_ι g n x).symm

include h in
/-- A map that is an isomorphism on homology and that respects the classes of the vertices respects
the primitive classes. -/
theorem mem_primH_map {x : X _⦋0⦌} {y : Y _⦋0⦌} (hxy : Hmap k g 0 (point k x) = point k y) (n : ℕ)
    (z : H k X n) : Hmap k g n z ∈ primH k y n ↔ z ∈ primH k x n := by
  let G := HTmap k g
  have hG : Function.Injective (TensorProduct.map G G) := by
    let e := LinearEquiv.ofBijective G (HTmap_bijective g h)
    exact (TensorProduct.congr e e).injective
  have hc : ∀ w, Coalgebra.comul (R := k) (G w) = TensorProduct.map G G (Coalgebra.comul w) := fun w =>
    (LinearMap.congr_fun (HTcoalgHom k g).map_comp_comul w).symm
  rw [← isPrimitive_ι_iff, ← isPrimitive_ι_iff, ← HTmap_ι, ← hxy, ← HTmap_ι, Coalgebra.IsPrimitive,
    Coalgebra.IsPrimitive, hc, ← hG.eq_iff, map_add]
  rfl

end SSet

namespace TopCat

variable {X : TopCat.{u}}

theorem isConnectedAt_singVertex [PathConnectedSpace X] (x : X) : IsConnectedAt (singVertex x) :=
  fun v => by
    let t₀ : simplex.{u} 0 := push (SimplexCategory.const ⦋1⦌ ⦋0⦌ 0) (segPoint 0)
    have hv : singVertex (ofSing v t₀) = v := sing_ext fun t => congrArg (ofSing v) (Subsingleton.elim _ _)
    obtain ⟨γ⟩ := PathConnectedSpace.joined (ofSing v t₀) x
    refine ⟨mkSing (γ.toContinuousMap.comp (coordI 0)), ?_, ?_⟩
    · refine Eq.trans (sing_ext fun t => ?_) hv
      have h : coordI 0 (push (SimplexCategory.δ 0) t) = 0 :=
        Subtype.ext (congrArg NNReal.toReal (push_δ_self (0 : Fin 2) t))
      exact (congrArg γ h).trans γ.source
    · refine sing_ext fun t => ?_
      have h : coordI 0 (push (SimplexCategory.δ 1) t) = 1 := by
        have e := coord_one_dim (push (SimplexCategory.δ 1) t)
        have h1 : ((push (SimplexCategory.δ 1) t).down.1 1 : ℝ) = 0 :=
          congrArg NNReal.toReal (push_δ_self (1 : Fin 2) t)
        rw [h1, add_zero] at e
        exact Subtype.ext e
      exact (congrArg γ h).trans γ.target

theorem subsingleton_kanPi_zero [SimplyConnectedSpace X] (x : X) :
    Subsingleton (KanPi (singVertex x) 0) := by
  have : Subsingleton (FundamentalGroup X x) :=
    ⟨fun a b => Iso.ext (Subsingleton.elim (α := Path.Homotopic.Quotient x x) a.hom b.hom)⟩
  have : Subsingleton (HomotopyGroup.Pi 1 X x) :=
    (HomotopyGroup.pi1EquivFundamentalGroup (X := X) (x := x)).subsingleton
  exact (piIso 0 X x).symm.toEquiv.subsingleton

end TopCat

namespace TopCat.coneCover

variable (k : Type u) [CommRing k] {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

/-- The map from the nerve of the kernel of `π` to the singular simplicial set of the covering. -/
noncomputable def nerveTo : N π.ker ⟶ toSSet.obj (coneCover a h) :=
  sSetTopAdj.unit.app _ ≫ toSSet.map (toTop.map (SSet.nerveCover.ofKer π)) ≫ toSSet.map (incl a h)

theorem compare_eq : compare k a h = (nerveIso k π.ker).inv ≫ (SSet.chains k).map (nerveTo a h) := by
  rw [nerveTo, Functor.map_comp, Functor.map_comp]
  exact Category.assoc _ _ _

/-- The map from the nerve of the kernel to the covering is an isomorphism on homology. -/
theorem Hmap_nerveTo_bijective (hπ : Function.Surjective π) (hA : Group.IsAcyclic A) (n : ℕ) :
    Function.Bijective (Hmap k (nerveTo a h) n) := by
  have q := quasiIso_compare (k := k) a h hπ hA
  rw [compare_eq] at q
  have q' : QuasiIso ((SSet.chains k).map (nerveTo a h)) := quasiIso_of_comp_left (nerveIso k π.ker).inv _
  exact (ConcreteCategory.isIso_iff_bijective
    (HomologicalComplex.homologyMap ((SSet.chains k).map (nerveTo a h)) n)).1 inferInstance

/-- The projection of the covering is given by the inclusion of the kernel. -/
theorem nerveTo_proj : nerveTo a h ≫ toSSet.map (proj a h) = nmap π.ker.subtype ≫
    sSetTopAdj.unit.app _ ≫ toSSet.map (mappingCone.incl (classifyingSpace.map a)) := by
  have e₁ : incl a h ≫ proj a h =
      toTop.map (nerveCover.proj π) ≫ mappingCone.incl (classifyingSpace.map a) :=
    doubleCylinder.incl_map ..
  have e₂ : toTop.map (nerveCover.ofKer π) ≫ toTop.map (nerveCover.proj π) =
      toTop.map (nmap π.ker.subtype) := (toTop.map_comp _ _).symm
  have e₃ := sSetTopAdj.unit.naturality (nmap π.ker.subtype)
  rw [nerveTo]
  simp only [Category.assoc, ← Functor.map_comp]
  rw [e₁, reassoc_of% e₂, Functor.map_comp, ← Category.assoc, ← Category.assoc]
  exact congrArg (· ≫ toSSet.map (mappingCone.incl (classifyingSpace.map a))) e₃.symm

/-- The base point is in the image of the covering. -/
theorem exists_proj_eq : ∃ e, proj a h e = mappingCone.incl (classifyingSpace.map a)
    (classifyingSpace.pt P) := by
  have e₁ : incl a h ≫ proj a h =
      toTop.map (nerveCover.proj π) ≫ mappingCone.incl (classifyingSpace.map a) :=
    doubleCylinder.incl_map ..
  have e₂ : toTop.map (nerveCover.ofKer π) ≫ toTop.map (nerveCover.proj π) =
      classifyingSpace.map π.ker.subtype := (toTop.map_comp _ _).symm
  have e₃ : (toTop.map (nerveCover.ofKer π) ≫ incl a h) ≫ proj a h =
      classifyingSpace.map π.ker.subtype ≫ mappingCone.incl (classifyingSpace.map a) := by
    rw [Category.assoc, e₁, reassoc_of% e₂]
  refine ⟨(toTop.map (nerveCover.ofKer π) ≫ incl a h) (classifyingSpace.pt π.ker), ?_⟩
  exact (ConcreteCategory.congr_hom e₃ (classifyingSpace.pt π.ker)).trans
    (congrArg (mappingCone.incl (classifyingSpace.map a)) (classifyingSpace.map_pt _))

end TopCat.coneCover

namespace plusSpace

open TopCat

variable (k : Type u) [CommRing k] (P : Type u) [Group P]

/-- The map from the nerve of `P` to the singular simplicial set of `BP⁺`. -/
noncomputable def nerveTo : N P ⟶ toSSet.obj (plusSpace P) :=
  sSetTopAdj.unit.app _ ≫ toSSet.map (incl P)

theorem Hmap_nerveTo_bijective (n : ℕ) : Function.Bijective (Hmap k (nerveTo P) n) := by
  have q : QuasiIso (classifyingSpace.compare k P ≫ (TopCat.chains k).map (incl P)) := inferInstance
  have e : classifyingSpace.compare k P ≫ (TopCat.chains k).map (incl P) =
      (nerveIso k P).inv ≫ (SSet.chains k).map (nerveTo P) := by
    rw [nerveTo, Functor.map_comp]
    exact Category.assoc _ _ _
  rw [e] at q
  have q' : QuasiIso ((SSet.chains k).map (nerveTo P)) := quasiIso_of_comp_left (nerveIso k P).inv _
  exact (ConcreteCategory.isIso_iff_bijective
    (HomologicalComplex.homologyMap ((SSet.chains k).map (nerveTo P)) n)).1 inferInstance

variable {P} in
theorem nerveTo_naturality {P' : Type u} [Group P'] (f : P →* P') :
    nmap f ≫ nerveTo P' = nerveTo P ≫ toSSet.map (map f) := by
  have h := sSetTopAdj.unit.naturality (nmap f)
  rw [nerveTo, nerveTo, Category.assoc, ← Functor.map_comp, incl_map, Functor.map_comp,
    ← Category.assoc, ← Category.assoc]
  exact congrArg (· ≫ toSSet.map (incl P')) h

/-- The homology of `BP⁺` is the homology of the group `P`. -/
noncomputable def homologyEquiv (n : ℕ) :
    SSet.H k (toSSet.obj (plusSpace P)) n ≃ₗ[k] groupHomology (Rep.trivial k P k) n :=
  (LinearEquiv.ofBijective (Hmap k (nerveTo P) n) (Hmap_nerveTo_bijective k P n)).symm.trans
    (nerveEquiv P k n)

theorem homologyEquiv_nerveTo (n : ℕ) (z : SSet.H k (N P) n) :
    homologyEquiv k P n (Hmap k (nerveTo P) n z) = nerveEquiv P k n z :=
  congrArg (nerveEquiv P k n) ((LinearEquiv.symm_apply_eq _).2 rfl)

variable {P} in
theorem homologyEquiv_naturality {P' : Type u} [Group P'] (f : P →* P') (n : ℕ)
    (z : SSet.H k (toSSet.obj (plusSpace P)) n) :
    homologyEquiv k P' n (Hmap k (toSSet.map (map f)) n z) =
      KTheory.homologyMap k f n (homologyEquiv k P n z) := by
  obtain ⟨z, rfl⟩ := (Hmap_nerveTo_bijective k P n).2 z
  rw [← Hmap_comp, ← nerveTo_naturality, Hmap_comp, homologyEquiv_nerveTo, homologyEquiv_nerveTo,
    nerveEquiv_Hmap]

end plusSpace

namespace TopCat

variable {X Y : TopCat.{u}} (k : Type u) [CommRing k]

/-- **The Hurewicz map** `k ⊗ π_(n+2)(X, x) → H_(n+2)(X; k)` of a pointed space. -/
noncomputable def hurewiczPi (X : TopCat.{u}) (x : X) (n : ℕ) :
    k ⊗[ℤ] Additive (HomotopyGroup.Pi (n + 2) X x) →ₗ[k] SSet.H k (toSSet.obj X) (n + 2) :=
  hurewiczTensor k (singVertex x) n ∘ₗ
    (AlgebraTensorModule.congr (LinearEquiv.refl k k)
      (MulEquiv.toAdditive (piIso (n + 1) X x)).toIntLinearEquiv).toLinearMap

theorem hurewiczPi_tmul (x : X) (n : ℕ) (r : k) (a : HomotopyGroup.Pi (n + 2) X x) :
    hurewiczPi k X x n (r ⊗ₜ Additive.ofMul a) =
      hurewiczTensor k (singVertex x) n (r ⊗ₜ Additive.ofMul (piIso (n + 1) X x a)) := rfl

/-- The map `k ⊗ π_(n+2)(X, x) → k ⊗ π_(n+2)(Y, y)` of a map of pointed spaces. -/
noncomputable def piTensor (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) (n : ℕ) :
    k ⊗[ℤ] Additive (HomotopyGroup.Pi (n + 2) X x) →ₗ[k]
      k ⊗[ℤ] Additive (HomotopyGroup.Pi (n + 2) Y y) :=
  AlgebraTensorModule.map LinearMap.id
    (MonoidHom.toAdditive (HomotopyGroupFunctor.homotopyGroupHom f.hom h)).toIntLinearMap

theorem piTensor_bijective (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) (n : ℕ)
    (hf : Function.Bijective (HomotopyGroupFunctor.homotopyGroupMap (N := Fin (n + 2)) f.hom h)) :
    Function.Bijective (piTensor k f h n) := by
  let g : Additive (HomotopyGroup.Pi (n + 2) X x) →ₗ[ℤ] Additive (HomotopyGroup.Pi (n + 2) Y y) :=
    (MonoidHom.toAdditive (HomotopyGroupFunctor.homotopyGroupHom f.hom h)).toIntLinearMap
  have hg : Function.Bijective g := hf
  have e : ⇑(piTensor k f h n) = (LinearEquiv.ofBijective g hg).lTensor k := funext fun t => by
    induction t using TensorProduct.induction_on with
    | zero => rw [map_zero, map_zero]
    | add a b ha hb => rw [map_add, map_add, ha, hb]
    | tmul r a => rfl
  rw [e]
  exact LinearEquiv.bijective _

/-- The Hurewicz map is natural. -/
theorem hurewiczPi_naturality (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) (n : ℕ)
    (t : k ⊗[ℤ] Additive (HomotopyGroup.Pi (n + 2) X x)) :
    hurewiczPi k Y y n (piTensor k f h n t) = Hmap k (toSSet.map f) (n + 2) (hurewiczPi k X x n t) := by
  induction t using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul r a =>
    refine Eq.trans ?_ (congrArg (Hmap k (toSSet.map f) (n + 2)) (hurewiczPi_tmul k x n r a.toMul)).symm
    refine (hurewiczPi_tmul k y n r (HomotopyGroupFunctor.homotopyGroupMap f.hom h a.toMul)).trans ?_
    rw [piIso_naturality]
    subst h
    exact (homologyMap_hurewiczTensor k (singVertex x) n (toSSet.map f)
      (r ⊗ₜ Additive.ofMul (piIso (n + 1) X x a.toMul))).symm

end TopCat

namespace KTheory

open TopCat

variable (R : Type u) [Ring R]

/-- The simply connected covering of `BGL(R)⁺`. -/
noncomputable abbrev bglCover : TopCat.{u} := plusSpace.cover (stableGL R)

/-- `E(R)` as the kernel in the construction of the covering. -/
noncomputable def kerEquiv : elementaryGL R ≃*
    (QuotientGroup.mk' (AcyclicCover.proj (stableGL R)).range).ker :=
  MulEquiv.subgroupCongr ((range_proj_stableGL R).symm.trans (QuotientGroup.ker_mk' _).symm)

/-- The map from the nerve of `E(R)` to the singular simplicial set of the covering. -/
noncomputable def toCover : N (elementaryGL R) ⟶ toSSet.obj (bglCover R) :=
  nmap (kerEquiv R).toMonoidHom ≫
    coneCover.nerveTo (AcyclicCover.proj (stableGL R)) (AcyclicCover.mk_proj _)

variable (k : Type u) [CommRing k]

theorem Hmap_nmap_bijective {G H : Type u} [Group G] [Group H] (e : G ≃* H) (n : ℕ) :
    Function.Bijective (Hmap k (nmap e.toMonoidHom) n) := by
  refine Function.bijective_iff_has_inverse.2 ⟨Hmap k (nmap e.symm.toMonoidHom) n,
    fun z => ?_, fun z => ?_⟩
  · refine (Hmap_comp _ _ _ _).symm.trans ?_
    rw [← nmap_comp, show e.symm.toMonoidHom.comp e.toMonoidHom = MonoidHom.id G from
      MonoidHom.ext e.symm_apply_apply, nmap_id, Hmap_id]
  · refine (Hmap_comp _ _ _ _).symm.trans ?_
    rw [← nmap_comp, show e.toMonoidHom.comp e.symm.toMonoidHom = MonoidHom.id H from
      MonoidHom.ext e.apply_symm_apply, nmap_id, Hmap_id]

theorem Hmap_toCover_bijective (n : ℕ) : Function.Bijective (Hmap k (toCover R) n) := by
  refine (congrArg Function.Bijective (funext fun z => ?_)).mp
    ((coneCover.Hmap_nerveTo_bijective k (AcyclicCover.proj (stableGL R)) (AcyclicCover.mk_proj _)
      (QuotientGroup.mk'_surjective _) AcyclicCover.isAcyclic n).comp
      (Hmap_nmap_bijective k (kerEquiv R) n))
  exact (Hmap_comp _ _ _ _).symm

variable [Algebra ℚ k] [IsSemisimpleRing k] (hk : Function.Surjective (algebraMap ℚ k))

omit [Algebra ℚ k] [IsSemisimpleRing k] in
theorem Hmap_toCover_point (e : bglCover R) :
    Hmap k (toCover R) 0 (point k (vertex (elementaryGL R))) = point k (singVertex e) := by
  rw [Hmap_point]
  have h := H_zero_eq (k := k) (isConnectedAt_singVertex e)
    (point k ((toCover R).app _ (vertex (elementaryGL R))))
  rw [aug_point, one_smul] at h
  exact h

include hk in
/-- **The rational Hurewicz theorem for the covering of `BGL(R)⁺`.** -/
theorem hurewicz_cover (e : bglCover R) (n : ℕ) :
    Function.Injective (hurewiczTensor k (singVertex e) n) ∧
      LinearMap.range (hurewiczTensor k (singVertex e) n) = primH k (singVertex e) (n + 2) := by
  let φ := (HTcoalgEquiv (toCover R) (Hmap_toCover_bijective R k)).symm
  have hφ : ∀ n z, φ (ι k _ n z) ∈ ((elementaryBlocks R).product k).grading n := fun n z => by
    obtain ⟨w, rfl⟩ := (Hmap_toCover_bijective R k n).2 z
    exact ⟨w, (HTcoalgEquiv_symm_ι _ _ n w).symm⟩
  exact ⟨RationalHurewicz.hurewiczTensor_injective ((elementaryBlocks R).product k)
      (isConnectedAt_singVertex e) (subsingleton_kanPi_zero e) hk φ hφ n,
    RationalHurewicz.range_hurewiczTensor ((elementaryBlocks R).product k)
      (isConnectedAt_singVertex e) (subsingleton_kanPi_zero e) hk φ hφ n⟩

omit [Algebra ℚ k] [IsSemisimpleRing k] in
/-- On the covering of `BGL(R)⁺`, the projection is given by the inclusion `E(R) → GL(R)`. -/
theorem toCover_proj : toCover R ≫ toSSet.map (plusSpace.coverProj (stableGL R)) =
    nmap (elementaryGL R).subtype ≫ plusSpace.nerveTo (stableGL R) := by
  have e : nmap (elementaryGL R).subtype = nmap (kerEquiv R).toMonoidHom ≫
      nmap (QuotientGroup.mk' (AcyclicCover.proj (stableGL R)).range).ker.subtype :=
    (nmap_comp (kerEquiv R).toMonoidHom (Subgroup.subtype _))
  rw [e, toCover, Category.assoc, Category.assoc]
  exact congrArg (nmap (kerEquiv R).toMonoidHom ≫ ·) (coneCover.nerveTo_proj _ _)

/-- **The rational Hurewicz map** `k ⊗ K_n(R) → H_n(GL(R); k)`, for `n ≥ 2`. -/
noncomputable def kHurewicz (n : ℕ) : k ⊗[ℤ] Additive (KGroupSucc R (n + 1)) →ₗ[k]
    groupHomology (Rep.trivial k (stableGL R) k) (n + 2) :=
  (plusSpace.homologyEquiv k (stableGL R) (n + 2)).toLinearMap ∘ₗ
    hurewiczPi k (bglPlus R) (plusSpace.pt (stableGL R)) n

omit [Algebra ℚ k] [IsSemisimpleRing k] in
theorem piTensor_coverProj_bijective {e : bglCover R}
    (he : plusSpace.coverProj (stableGL R) e = plusSpace.pt (stableGL R)) (n : ℕ) :
    Function.Bijective (piTensor k (plusSpace.coverProj (stableGL R)) he n) :=
  piTensor_bijective k _ he n (plusSpace.bijective_coverProj (stableGL R) he)

omit [Algebra ℚ k] [IsSemisimpleRing k] in
/-- The Hurewicz map of the covering determines that of `BGL(R)⁺`. -/
theorem kHurewicz_piTensor {e : bglCover R}
    (he : plusSpace.coverProj (stableGL R) e = plusSpace.pt (stableGL R)) (n : ℕ)
    (t : k ⊗[ℤ] Additive (HomotopyGroup.Pi (n + 2) (bglCover R) e))
    (z : SSet.H k (N (elementaryGL R)) (n + 2))
    (hz : Hmap k (toCover R) (n + 2) z = hurewiczPi k (bglCover R) e n t) :
    kHurewicz R k n (piTensor k (plusSpace.coverProj (stableGL R)) he n t) =
      homologyMap k (elementaryGL R).subtype (n + 2) (nerveEquiv (elementaryGL R) k (n + 2) z) := by
  refine (congrArg (plusSpace.homologyEquiv k (stableGL R) (n + 2))
    ((hurewiczPi_naturality k _ he n t).trans (congrArg _ hz.symm))).trans ?_
  rw [← Hmap_comp, toCover_proj, Hmap_comp, plusSpace.homologyEquiv_nerveTo, nerveEquiv_Hmap]

include hk in
/-- The Hurewicz map of the covering, with values in the homology of `E(R)`, is a bijection to the
primitive classes. -/
theorem exists_unique_cover (e : bglCover R) (n : ℕ) :
    (∀ t, ∃ z, nerveEquiv (elementaryGL R) k (n + 2) z ∈ primitiveHomology k (elementaryGL R) (n + 2) ∧
      Hmap k (toCover R) (n + 2) z = hurewiczPi k (bglCover R) e n t) ∧
    (∀ z, nerveEquiv (elementaryGL R) k (n + 2) z ∈ primitiveHomology k (elementaryGL R) (n + 2) →
      ∃ t, Hmap k (toCover R) (n + 2) z = hurewiczPi k (bglCover R) e n t) ∧
    Function.Injective (hurewiczPi k (bglCover R) e n) := by
  obtain ⟨h₁, h₂⟩ := hurewicz_cover R k hk e n
  let E : k ⊗[ℤ] Additive (HomotopyGroup.Pi (n + 2) (bglCover R) e) ≃ₗ[k]
      k ⊗[ℤ] Additive (KanPi (singVertex e) (n + 1)) :=
    AlgebraTensorModule.congr (LinearEquiv.refl k k)
      (MulEquiv.toAdditive (piIso (n + 1) (bglCover R) e)).toIntLinearEquiv
  have hE : ∀ t, hurewiczPi k _ e n t = hurewiczTensor k (singVertex e) n (E t) := fun _ => rfl
  have hP : ∀ z, Hmap k (toCover R) (n + 2) z ∈ primH k (singVertex e) (n + 2) ↔
      nerveEquiv (elementaryGL R) k (n + 2) z ∈ primitiveHomology k (elementaryGL R) (n + 2) :=
    fun z => (mem_primH_map _ (Hmap_toCover_bijective R k) (Hmap_toCover_point R k e) _ z).trans
      (mem_primH_iff k _ _ z)
  refine ⟨fun t => ?_, fun z hz => ?_, h₁.comp E.injective⟩
  · obtain ⟨z, hz⟩ := (Hmap_toCover_bijective R k (n + 2)).2 (hurewiczPi k _ e n t)
    refine ⟨z, (hP z).1 ?_, hz⟩
    rw [hz, ← h₂]
    exact ⟨_, rfl⟩
  · have h := (hP z).2 hz
    rw [← h₂] at h
    obtain ⟨s, hs⟩ := h
    exact ⟨E.symm s, by rw [hE, LinearEquiv.apply_symm_apply, hs]⟩

include hk in
/-- **The rational K-groups are the primitive homology of `GL(R)`**: for `n ≥ 2` the Hurewicz map
`k ⊗ K_n(R) → H_n(GL(R); k)` is injective and its image is the module of primitive classes. -/
theorem bijOn_kHurewicz (n : ℕ) :
    Set.BijOn (kHurewicz R k n) Set.univ (primitiveHomology k (stableGL R) (n + 2)) := by
  obtain ⟨e, he⟩ : ∃ e, plusSpace.coverProj (stableGL R) e = plusSpace.pt (stableGL R) :=
    coneCover.exists_proj_eq (AcyclicCover.proj (stableGL R)) (AcyclicCover.mk_proj _)
  obtain ⟨h₁, h₂, h₃⟩ := exists_unique_cover R k hk e n
  have hq := piTensor_coverProj_bijective R k he n
  have hS := bijOn_primitiveHomology_elementary R k (n := n + 2) (by omega)
  refine ⟨fun s _ => ?_, ((injective_iff_map_eq_zero _).2 fun s hs => ?_).injOn, fun y hy => ?_⟩
  · obtain ⟨t, rfl⟩ := hq.2 s
    obtain ⟨z, hz, h⟩ := h₁ t
    rw [kHurewicz_piTensor R k he n t z h]
    exact hS.mapsTo hz
  · obtain ⟨t, rfl⟩ := hq.2 s
    obtain ⟨z, hz, h⟩ := h₁ t
    rw [kHurewicz_piTensor R k he n t z h] at hs
    have h0 := hS.injOn hz (zero_mem _) (hs.trans (map_zero _).symm)
    rw [(LinearEquiv.map_eq_zero_iff _).1 h0, map_zero] at h
    rw [h₃ (h.symm.trans (map_zero _).symm), map_zero]
  · obtain ⟨w, hw, rfl⟩ := hS.surjOn hy
    obtain ⟨z, rfl⟩ := (nerveEquiv (elementaryGL R) k (n + 2)).surjective w
    obtain ⟨t, h⟩ := h₂ z hw
    exact ⟨_, Set.mem_univ _, kHurewicz_piTensor R k he n t z h⟩

/-- The isomorphism of `k ⊗ K_n(R)` with the primitive homology of `GL(R)`, for `n ≥ 2`. -/
noncomputable def kPrimitiveEquiv (n : ℕ) : k ⊗[ℤ] Additive (KGroupSucc R (n + 1)) ≃ₗ[k]
    primitiveHomology k (stableGL R) (n + 2) :=
  LinearEquiv.ofBijective ((kHurewicz R k n).codRestrict _ fun t =>
    (bijOn_kHurewicz R k hk n).mapsTo (Set.mem_univ t))
    ⟨fun _ _ h => (bijOn_kHurewicz R k hk n).injOn (Set.mem_univ _) (Set.mem_univ _)
      (congrArg Subtype.val h), fun y => by
      obtain ⟨t, -, ht⟩ := (bijOn_kHurewicz R k hk n).surjOn y.2
      exact ⟨t, Subtype.ext ht⟩⟩

omit [Algebra ℚ k] [IsSemisimpleRing k] in
variable {R} in
/-- The Hurewicz map is natural in the ring. -/
theorem kHurewicz_naturality {S : Type u} [Ring S] (f : R →+* S) (n : ℕ)
    (t : k ⊗[ℤ] Additive (KGroupSucc R (n + 1))) :
    kHurewicz S k n (piTensor k (bglPlusMap f) (plusSpace.map_pt _) n t) =
      homologyMap k (mapStableGL f) (n + 2) (kHurewicz R k n t) :=
  (congrArg (plusSpace.homologyEquiv k (stableGL S) (n + 2))
    (hurewiczPi_naturality k (bglPlusMap f) (plusSpace.map_pt _) n t)).trans
    (plusSpace.homologyEquiv_naturality k (mapStableGL f) (n + 2) _)

/-- **`K_n(R) ⊗ ℚ` is the primitive part of `H_n(GL(R); ℚ)`**, for every ring `R` and `n ≥ 2`. -/
noncomputable def rationalKEquiv (R : Type) [Ring R] (n : ℕ) :
    ℚ ⊗[ℤ] Additive (KGroupSucc R (n + 1)) ≃ₗ[ℚ] RationalK R (n + 2) :=
  kPrimitiveEquiv R ℚ (fun q => ⟨q, rfl⟩) n

end KTheory
