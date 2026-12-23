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

end TopCat.coneCover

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

end KTheory
