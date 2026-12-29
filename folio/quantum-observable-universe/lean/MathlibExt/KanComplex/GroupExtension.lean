import MathlibExt.GroupKunneth
import MathlibExt.IndiscreteChains
import MathlibExt.KanComplex.EilenbergMacLaneHomology
import MathlibExt.KanComplex.KillHomotopy
import MathlibExt.RationalKGroup

/-!
# Comparison of two group extensions with the same quotient

Let `π : G →* Q` and `π' : G' →* Q` be surjective homomorphisms of groups, and let `f : G →* G'` be a
homomorphism over `Q`. If the map of the kernels is an isomorphism on homology with trivial coefficients in
a commutative ring over which chains split, then so is `f` (`KTheory.homologyMap_bijective_of_ker`).

The nerve of `G` is the quotient by the free action of `Q` of a simplicial set with the homology of the
kernel. So this is the descent theorem for principal fibrations, and no spectral sequence is used.
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial ChainComplex SSet.EZ groupHomology

universe u

namespace SSet

/-- A group as a constant simplicial group. -/
def constGroup (Q : Type u) : SSet.{u} where
  obj _ := Q
  map _ := TypeCat.ofHom fun q => q

variable {G G' Q : Type u} [Group G] [Group G'] [Group Q]

instance (Δ : SimplexCategoryᵒᵖ) : Group ((constGroup Q).obj Δ) := inferInstanceAs (Group Q)

instance : IsSimplicialGroup (constGroup Q) where
  map_mul _ _ _ := rfl

/-- The map from the simplicial set of all tuples of elements of `G` to the nerve. -/
def toBG (G : Type u) [Group G] : indiscrete G ⟶ groupHomology.N G where
  app Δ := TypeCat.ofHom fun v =>
    { obj := fun _ => SingleObj.star G
      map := fun {i j} _ => ((v j)⁻¹ * v i : G)
      map_id := fun i => inv_mul_cancel (v i)
      map_comp := fun {i j l} _ _ => by
        change ((v l)⁻¹ * v i : G) = ((v l)⁻¹ * v j) * ((v j)⁻¹ * v i)
        group }
  naturality _ _ _ := rfl

theorem edge_toBG {n : ℕ} (v : (indiscrete G) _⦋n⦌) (i j : Fin (n + 1)) (h : i ≤ j) :
    edge ((toBG G).app _ v) i j h = (v i)⁻¹ * v j := by
  change ((v j)⁻¹ * v i : G)⁻¹ = _
  rw [mul_inv_rev, inv_inv]

theorem ext_BG {n : ℕ} {x y : (groupHomology.N G) _⦋n⦌} (h : ∀ i j hij, edge x i j hij = edge y i j hij) : x = y :=
  bar_injective (funext fun _ => h _ _ _)

theorem edge_nmap (f : G →* G') {n : ℕ} (x : (groupHomology.N G) _⦋n⦌) (i j : Fin (n + 1)) (h : i ≤ j) :
    edge ((nmap f).app _ x) i j h = f (edge x i j h) := (map_inv f _).symm

theorem toBG_surjective (n : ℕ) : Function.Surjective ((toBG G).app (op ⦋n⦌)) := fun x =>
  ⟨fun i => edge x 0 i (Fin.zero_le _), ext_BG fun i j h => by
    rw [edge_toBG, inv_mul_eq_iff_eq_mul]
    exact (edge_mul x (Fin.zero_le i) h).symm⟩

theorem toBG_eq_iff {n : ℕ} (v v' : (indiscrete G) _⦋n⦌) :
    (toBG G).app _ v = (toBG G).app _ v' ↔ ∃ g : G, (fun i => g * v i) = v' := by
  constructor
  · intro h
    refine ⟨v' 0 * (v 0)⁻¹, funext fun i => ?_⟩
    have h : (v 0)⁻¹ * v i = (v' 0)⁻¹ * v' i := (edge_toBG v 0 i (Fin.zero_le _)).symm.trans
      ((congrArg (fun x => edge x 0 i (Fin.zero_le _)) h).trans (edge_toBG v' 0 i _))
    rw [mul_assoc, h, mul_inv_cancel_left]
  · rintro ⟨g, rfl⟩
    refine ext_BG fun i j h => ?_
    rw [edge_toBG, edge_toBG]
    group

theorem toBG_naturality (f : G →* G') : indiscrete.map f ≫ toBG G' = toBG G ≫ nmap f := by
  refine NatTrans.ext (funext fun ⟨Δ⟩ => ConcreteCategory.hom_ext _ _ fun v => ?_)
  induction Δ using SimplexCategory.rec with
  | _ n =>
    refine ext_BG fun i j h => ?_
    refine (edge_toBG _ i j h).trans (Eq.trans ?_ (edge_nmap f _ i j h).symm)
    refine Eq.trans ?_ (congrArg f (edge_toBG v i j h)).symm
    rw [map_mul, map_inv]
    rfl

instance (Δ : SimplexCategoryᵒᵖ) : MulAction ((constGroup G).obj Δ) ((indiscrete G).obj Δ) where
  smul g v := fun i => (show G from g) * v i
  one_smul _ := funext fun _ => one_mul _
  mul_smul _ _ _ := funext fun _ => mul_assoc _ _ _

instance : IsSimplicialAction (constGroup G) (indiscrete G) where
  map_smul _ _ _ := rfl

theorem isPrincipal_toBG (G : Type u) [Group G] : IsPrincipal (constGroup G) (toBG G) where
  surjective := fun ⟨Δ⟩ => by
    induction Δ using SimplexCategory.rec with
    | _ n => exact toBG_surjective n
  app_eq_iff := fun {Δ} => by
    obtain ⟨Δ⟩ := Δ
    induction Δ using SimplexCategory.rec with
    | _ n => exact toBG_eq_iff
  free g g' v h := mul_right_cancel (G := G) (congrFun h 0)

section Extension

variable (π : G →* Q) (hπ : Function.Surjective π)

/-- The covering of the nerve of `G` with group `Q`. -/
abbrev cover : SSet.{u} := pull (nmap π) (toBG Q)

/-- The map from the tuples of elements of `G` to the covering. -/
def toCover : indiscrete G ⟶ cover π where
  app Δ := TypeCat.ofHom fun v => ⟨((toBG G).app Δ v, (indiscrete.map π).app Δ v),
    (ConcreteCategory.congr_hom (NatTrans.congr_app (toBG_naturality π) Δ) v).symm⟩
  naturality _ _ _ := rfl

instance (K : Subgroup G) (Δ : SimplexCategoryᵒᵖ) :
    MulAction ((constGroup K).obj Δ) ((indiscrete G).obj Δ) where
  smul g v := fun i => (show K from g).1 * v i
  one_smul _ := funext fun _ => one_mul _
  mul_smul _ _ _ := funext fun _ => mul_assoc _ _ _

instance (K : Subgroup G) : IsSimplicialAction (constGroup K) (indiscrete G) where
  map_smul _ _ _ := rfl

include hπ in
theorem isPrincipal_toCover : IsPrincipal (constGroup π.ker) (toCover π) where
  surjective Δ := fun ⟨(x, w), h⟩ => by
    obtain ⟨v, rfl⟩ := (isPrincipal_toBG G).surjective Δ x
    have h : (toBG Q).app Δ ((indiscrete.map π).app Δ v) = (toBG Q).app Δ w :=
      (ConcreteCategory.congr_hom (NatTrans.congr_app (toBG_naturality π) Δ) v).trans h
    obtain ⟨q, rfl⟩ := ((isPrincipal_toBG Q).app_eq_iff _ _).mp h
    obtain ⟨g, rfl⟩ := hπ q
    refine ⟨(show (constGroup G).obj Δ from g) • v, Subtype.ext (Prod.ext ?_ ?_)⟩
    · exact (((isPrincipal_toBG G).app_eq_iff _ _).mpr ⟨g, rfl⟩).symm
    · exact funext fun i => map_mul π _ _
  app_eq_iff v v' := by
    constructor
    · intro h
      obtain ⟨(g : G), hg⟩ := ((isPrincipal_toBG G).app_eq_iff v v').mp
        (congrArg (fun z => z.1.1) h)
      have hg : (fun i => g * v i) = v' := hg
      subst hg
      have h₁ : π (v 0) = π (g * v 0) := congrFun (congrArg (fun z => z.1.2) h) 0
      rw [map_mul, right_eq_mul] at h₁
      exact ⟨⟨g, h₁⟩, rfl⟩
    · rintro ⟨g, rfl⟩
      refine Subtype.ext (Prod.ext (((isPrincipal_toBG G).app_eq_iff _ _).mpr ⟨g.1, rfl⟩) ?_)
      refine funext fun i => ?_
      change π (v i) = π (g.1 * v i)
      rw [map_mul, show π g.1 = 1 from g.2, one_mul]
  free g g' v h := Subtype.ext (mul_right_cancel (congrFun h 0))

/-- The map from the nerve of the kernel. -/
def kerToCover : groupHomology.N π.ker ⟶ cover π where
  app Δ := TypeCat.ofHom fun x => ⟨((nmap π.ker.subtype).app Δ x, fun _ => 1), by
    obtain ⟨v, rfl⟩ := (isPrincipal_toBG π.ker).surjective Δ x
    refine Eq.trans ?_ (congrArg ((toBG Q).app Δ)
      (show (indiscrete.map π).app Δ ((indiscrete.map π.ker.subtype).app Δ v) = fun _ => 1 from
        funext fun i => (v i).2))
    exact (congrArg ((nmap π).app Δ)
        (ConcreteCategory.congr_hom (NatTrans.congr_app (toBG_naturality π.ker.subtype) Δ) v).symm).trans
      (ConcreteCategory.congr_hom (NatTrans.congr_app (toBG_naturality π) Δ)
        ((indiscrete.map π.ker.subtype).app Δ v)).symm⟩
  naturality _ _ _ := rfl

variable {k : Type u} [CommRing k] [SSet.SplitChains k]

include hπ in
/-- **The covering has the homology of the kernel.** -/
theorem kerToCover_bijective (n : ℕ) :
    Function.Bijective (hm ((chains k).map (kerToCover π)) n) := by
  refine (isPrincipal_toBG π.ker).bijective_quotient (θ := 𝟙 (constGroup π.ker)) (indiscrete.map π.ker.subtype)
    (kerToCover π) ?_ (isPrincipal_toCover π hπ) (fun g z => rfl) (hm_id_bijective _) (fun n => ?_) n
  · refine NatTrans.ext (funext fun Δ => ConcreteCategory.hom_ext _ _ fun v => Subtype.ext (Prod.ext ?_ ?_))
    · exact (ConcreteCategory.congr_hom (NatTrans.congr_app (toBG_naturality π.ker.subtype) Δ) v).symm
    · exact funext fun i => (v i).2.symm
  · have h₁ := (indiscrete.cone (1 : π.ker)).bijective_toPt (k := k) n
    have h₂ := (indiscrete.cone (1 : G)).bijective_toPt (k := k) n
    refine (Function.Bijective.of_comp_iff' h₂ _).mp ?_
    refine (congrArg Function.Bijective (funext fun x => ?_)).mpr h₁
    rw [Function.comp_apply, ← hm_comp, ← Functor.map_comp]
    rfl

noncomputable instance (Δ : SimplexCategoryᵒᵖ) : MulAction ((constGroup Q).obj Δ) ((cover π).obj Δ) :=
  pullAction _ (isPrincipal_toBG Q) Δ

instance : IsSimplicialAction (constGroup Q) (cover π) := isSimplicialAction_pull _ (isPrincipal_toBG Q)

theorem isPrincipal_cover : IsPrincipal (constGroup Q) (pullFst (nmap π) (toBG Q)) :=
  isPrincipal_pullFst _ (isPrincipal_toBG Q)

variable {π} (π' : G' →* Q) (hπ' : Function.Surjective π') (f : G →* G') (hf : π'.comp f = π)

/-- The map of the coverings. -/
def coverMap : cover π ⟶ cover π' where
  app Δ := TypeCat.ofHom fun z => ⟨((nmap f).app Δ z.1.1, z.1.2), (congrArg (fun p => (nmap p).app Δ z.1.1) hf).trans z.2⟩
  naturality _ _ g := ConcreteCategory.hom_ext _ _ fun z => Subtype.ext
    (Prod.ext (ConcreteCategory.congr_hom ((nmap f).naturality g) z.1.1) rfl)

/-- The map of the kernels. -/
def kerMap : π.ker →* π'.ker := (f.comp π.ker.subtype).codRestrict _ fun g =>
  (DFunLike.congr_fun hf g.1).trans g.2

include hπ hπ' in
theorem nmap_bijective_of_ker (h : ∀ n, Function.Bijective (hm ((chains k).map (nmap (kerMap π' f hf))) n))
    (n : ℕ) : Function.Bijective (hm ((chains k).map (nmap f)) n) := by
  refine (isPrincipal_cover π).bijective_quotient (θ := 𝟙 (constGroup Q)) (coverMap π' f hf) (nmap f) rfl
    (isPrincipal_cover π') (fun g z => rfl) (hm_id_bijective _) (fun n => ?_) n
  refine (Function.Bijective.of_comp_iff _ (kerToCover_bijective π hπ n)).mp ?_
  refine (congrArg Function.Bijective (funext fun x => ?_)).mpr ((kerToCover_bijective π' hπ' n).comp (h n))
  rw [Function.comp_apply, Function.comp_apply, ← hm_comp, ← hm_comp, ← Functor.map_comp,
    ← Functor.map_comp]
  rfl

end Extension

end SSet
