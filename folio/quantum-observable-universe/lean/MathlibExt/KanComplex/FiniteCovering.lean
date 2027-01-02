import MathlibExt.KanComplex.GroupExtension
import MathlibExt.ProductHomology

/-!
# Conjugation and finite coverings, on the homology of the nerve

* `SSet.hm_nmap_conj`: conjugation by an element of `G` is the identity on the homology of the nerve of `G`,
  over every commutative ring.
* `SSet.IsPrincipal.bijective_of_finite`: let a finite group `Q` act freely on `X`, with order invertible in
  `k`, and trivially on the homology of `X`. Then `X → X / Q` is an isomorphism on homology. The inverse is the
  transfer, which sends a simplex to the sum of the simplices above it.
* `SSet.nmap_ker_bijective`: let `π : G → Q` be surjective, with `Q` finite of invertible order. If conjugation
  by every element of `G` is the identity on the homology of the kernel, the kernel has the homology of `G`.

The homotopies are maps from the product with the simplicial set of all tuples of elements of `G`. No equality
of group elements is decided.
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial MonoidalCategory ChainComplex SSet.EZ groupHomology

universe u

namespace SSet

section Homotopy

variable {k : Type u} [CommRing k] {K X : SSet.{u}} {D : Type u}

theorem vertexClass_indiscrete (b b' : D) : vertexClass k (L := indiscrete D) (fun _ => b) =
    vertexClass k (L := indiscrete D) (fun _ => b') := by
  have h := ChainTensor.cls_d (A := (chains k).obj (indiscrete D)) (n := 0)
    (single (K := indiscrete D) (n := 1) ![b', b])
  refine sub_eq_zero.mp (Eq.trans ?_ h)
  rw [vertexClass, vertexClass, ← map_sub]
  refine congrArg _ (Subtype.ext ?_)
  refine Eq.trans ?_ (chains_d_single (k := k) (K := indiscrete D) (n := 0) ![b', b]).symm
  rw [Fin.sum_univ_two]
  have e₀ : (indiscrete D).δ (0 : Fin 2) (![b', b] : Fin 2 → D) = fun _ => b := by
    funext i; fin_cases i; rfl
  have e₁ : (indiscrete D).δ (1 : Fin 2) (![b', b] : Fin 2 → D) = fun _ => b' := by
    funext i; fin_cases i; rfl
  rw [e₀, e₁]
  simp [sub_eq_add_neg]

/-- **Homotopy.** The ends of a map from the product with the tuples in `D` agree on homology. -/
theorem hm_eq_of_homotopy (H : K ⊗ indiscrete D ⟶ X) (b b' : D) (n : ℕ) :
    hm ((chains k).map (atVertex K (L := indiscrete D) (fun _ => b) ≫ H)) n =
      hm ((chains k).map (atVertex K (L := indiscrete D) (fun _ => b') ≫ H)) n := by
  refine LinearMap.ext fun y => ?_
  rw [Functor.map_comp, Functor.map_comp, hm_comp, hm_comp, hm_atVertex, hm_atVertex,
    vertexClass_indiscrete b b']

end Homotopy

section Twist

variable {G Q : Type u} [Group G] [Group Q]

/-- Conjugation by a different element at each vertex. -/
def twist (G : Type u) [Group G] : groupHomology.N G ⊗ indiscrete G ⟶ groupHomology.N G where
  app Δ := TypeCat.ofHom fun z =>
    { obj := fun _ => SingleObj.star G
      map := fun {i j} h => (z.2 j * (show G from z.1.map h) * (z.2 i)⁻¹ : G)
      map_id := fun i => by
        change z.2 i * (show G from z.1.map (𝟙 i)) * (z.2 i)⁻¹ = (1 : G)
        rw [show (show G from z.1.map (𝟙 i)) = 1 from z.1.map_id i, mul_one, mul_inv_cancel]
      map_comp := fun {i j l} h h' => by
        change z.2 l * (show G from z.1.map (h ≫ h')) * (z.2 i)⁻¹ = (z.2 l * (show G from z.1.map h') *
          (z.2 j)⁻¹) * (z.2 j * (show G from z.1.map h) * (z.2 i)⁻¹)
        rw [show (show G from z.1.map (h ≫ h')) = (show G from z.1.map h') * (show G from z.1.map h) from
          z.1.map_comp h h']
        group }
  naturality _ _ _ := rfl

theorem edge_twist {n : ℕ} (x : (groupHomology.N G) _⦋n⦌) (γ : (indiscrete G) _⦋n⦌) (i j : Fin (n + 1)) (h : i ≤ j) :
    edge ((twist G).app _ (x, γ)) i j h = γ i * edge x i j h * (γ j)⁻¹ := by
  change (γ j * _ * (γ i)⁻¹ : G)⁻¹ = γ i * (_ : G)⁻¹ * (γ j)⁻¹
  rw [mul_inv_rev, mul_inv_rev, inv_inv, mul_assoc]

theorem atVertex_twist (g : G) :
    atVertex (groupHomology.N G) (L := indiscrete G) (fun _ => g) ≫ twist G = nmap (MulAut.conj g).toMonoidHom := by
  refine NatTrans.ext (funext fun ⟨Δ⟩ => ConcreteCategory.hom_ext _ _ fun x => ?_)
  induction Δ using SimplexCategory.rec with
  | _ n =>
    refine ext_BG fun i j h => ?_
    exact (edge_twist x (fun _ => g) i j h).trans (edge_nmap (MulAut.conj g).toMonoidHom x i j h).symm

/-- **Conjugation is the identity on homology.** -/
theorem hm_nmap_conj {k : Type u} [CommRing k] (g : G) (n : ℕ) :
    hm ((chains k).map (nmap (MulAut.conj g).toMonoidHom)) n = LinearMap.id := by
  have h : nmap (MulAut.conj (1 : G)).toMonoidHom = 𝟙 (groupHomology.N G) := by
    rw [map_one]
    rfl
  rw [← atVertex_twist, hm_eq_of_homotopy (twist G) g 1, atVertex_twist, h, CategoryTheory.Functor.map_id, hm_id]

variable (π : G →* Q)

/-- The same homotopy on the covering. -/
def twistCover : cover π ⊗ indiscrete G ⟶ cover π where
  app Δ := TypeCat.ofHom fun z => ⟨((twist G).app Δ (z.1.1.1, z.2), fun i => (show Q from z.1.1.2 i) * (π (z.2 i))⁻¹), by
    obtain ⟨⟨⟨x, v⟩, hv⟩, γ⟩ := z
    obtain ⟨Δ⟩ := Δ
    induction Δ using SimplexCategory.rec with
    | _ n =>
      refine ext_BG fun i j h => ?_
      refine (edge_nmap π _ i j h).trans (Eq.trans ?_ (edge_toBG _ i j h).symm)
      have e : π (edge x i j h) = (v i)⁻¹ * v j := (edge_nmap π x i j h).symm.trans
        ((congrArg (fun y => edge y i j h) hv).trans (edge_toBG v i j h))
      rw [edge_twist, map_mul, map_mul, map_inv, e]
      change _ = (v i * (π (γ i))⁻¹)⁻¹ * (v j * (π (γ j))⁻¹)
      group⟩
  naturality _ _ _ := rfl

end Twist

section Transfer

variable {k : Type u} [CommRing k] {Q : Type u} [Group Q] [Fintype Q] {X Y : SSet.{u}}
  [∀ Δ, MulAction ((constGroup Q).obj Δ) (X.obj Δ)] [IsSimplicialAction (constGroup Q) X] {p : X ⟶ Y}
  (hp : IsPrincipal (constGroup Q) p)

/-- The action of one element. -/
def actBy (X : SSet.{u}) [∀ Δ, MulAction ((constGroup Q).obj Δ) (X.obj Δ)]
    [IsSimplicialAction (constGroup Q) X] (q : Q) : X ⟶ X where
  app Δ := TypeCat.ofHom fun x => (show (constGroup Q).obj Δ from q) • x
  naturality _ _ f := ConcreteCategory.hom_ext _ _ fun x => (IsSimplicialAction.map_smul (G := constGroup Q) f q x).symm

variable (k) in
/-- The free simplicial module. -/
noncomputable abbrev freeMod (X : SSet.{u}) : SimplicialObject (ModuleCat.{u} k) :=
  ((SimplicialObject.whiskering _ _).obj (ModuleCat.free k)).obj X

include hp in
theorem sum_fibre {Δ : SimplexCategoryᵒᵖ} {x x' : X.obj Δ} (h : p.app Δ x = p.app Δ x') :
    ∑ q : Q, Finsupp.single ((actBy X q).app Δ x) (1 : k) =
      ∑ q : Q, Finsupp.single ((actBy X q).app Δ x') (1 : k) := by
  obtain ⟨(q₀ : Q), rfl⟩ := (hp.app_eq_iff x x').mp h
  refine Eq.symm (Fintype.sum_equiv (Equiv.mulRight q₀) _ _ fun q => ?_)
  exact congrArg (Finsupp.single · (1 : k)) (mul_smul (show (constGroup Q).obj Δ from q) q₀ x).symm

/-- The transfer: a simplex goes to the sum of the simplices above it. -/
noncomputable def transferMod : freeMod k Y ⟶ freeMod k X where
  app Δ := ModuleCat.ofHom (Finsupp.linearCombination k fun y =>
    ∑ q : Q, Finsupp.single ((actBy X q).app Δ (Function.surjInv (hp.surjective Δ) y)) (1 : k))
  naturality Δ Δ' f := by
    refine ModuleCat.hom_ext (Finsupp.lhom_ext' fun y => LinearMap.ext_ring ?_)
    change Finsupp.linearCombination k _ (Finsupp.mapDomain (Y.map f) (Finsupp.single y 1)) =
      Finsupp.mapDomain (X.map f) (Finsupp.linearCombination k _ (Finsupp.single y 1))
    rw [Finsupp.mapDomain_single, Finsupp.linearCombination_single, Finsupp.linearCombination_single, one_smul,
      one_smul, Finsupp.mapDomain_finset_sum]
    refine (sum_fibre hp (x' := X.map f (Function.surjInv (hp.surjective Δ) y)) ?_).trans
      (Finset.sum_congr rfl fun q _ => ?_)
    · exact (Function.surjInv_eq (hp.surjective Δ') _).trans ((ConcreteCategory.congr_hom (p.naturality f) _).trans
        (congrArg (Y.map f) (Function.surjInv_eq (hp.surjective Δ) y))).symm
    · rw [Finsupp.mapDomain_single]
      exact congrArg (Finsupp.single · (1 : k)) (ConcreteCategory.congr_hom ((actBy X q).naturality f) _)

theorem transferMod_single {Δ : SimplexCategoryᵒᵖ} (x : X.obj Δ) :
    ((transferMod (k := k) hp).app Δ).hom (Finsupp.single (p.app Δ x) 1) =
      ∑ q : Q, Finsupp.single ((actBy X q).app Δ x) (1 : k) := by
  refine (Finsupp.linearCombination_single (M := X.obj Δ →₀ k) _ _ _).trans
    ((one_smul k (_ : X.obj Δ →₀ k)).trans (sum_fibre hp ?_))
  exact Function.surjInv_eq _ _

/-- The transfer on chains. -/
noncomputable def transferChains : (chains k).obj Y ⟶ (chains k).obj X :=
  (AlgebraicTopology.alternatingFaceMapComplex _).map (transferMod hp)

theorem hm_sum {A B : ChainComplex (ModuleCat.{u} k) ℕ} {ι : Type*} (s : Finset ι) (f : ι → (A ⟶ B)) (n : ℕ)
    (x : A.homology n) : hm (∑ i ∈ s, f i) n x = ∑ i ∈ s, hm (f i) n x := by
  have h := (HomologicalComplex.homologyFunctor (ModuleCat.{u} k) (ComplexShape.down ℕ) n).map_sum f s
  refine (congrArg (fun φ => φ.hom x) h).trans ?_
  exact (LinearMap.congr_fun (ModuleCat.hom_sum _ _) x).trans (LinearMap.sum_apply _ _ _)

theorem sum_f_hom {A B : ChainComplex (ModuleCat.{u} k) ℕ} {ι : Type*} (s : Finset ι) (f : ι → (A ⟶ B)) (n : ℕ)
    (x : A.X n) : ((∑ i ∈ s, f i).f n).hom x = ∑ i ∈ s, ((f i).f n).hom x := by
  refine (congrArg (fun φ => φ.hom x) (map_sum (HomologicalComplex.Hom.fAddMonoidHom n) f s)).trans ?_
  rw [ModuleCat.hom_sum, LinearMap.sum_apply]
  rfl

theorem map_transferChains : (chains k).map p ≫ transferChains hp = ∑ q : Q, (chains k).map (actBy X q) := by
  refine HomologicalComplex.hom_ext _ _ fun n => ModuleCat.hom_ext ((chainsBasis (k := k) X n).ext fun x => ?_)
  rw [sum_f_hom]
  refine (congrArg ((transferChains hp).f n) (chains_map_single p x)).trans ((transferMod_single hp x).trans ?_)
  exact Finset.sum_congr rfl fun q _ => (chains_map_single (actBy X q) x).symm

theorem transferChains_map : transferChains hp ≫ (chains k).map p = ∑ _q : Q, 𝟙 ((chains k).obj Y) := by
  refine HomologicalComplex.hom_ext _ _ fun n => ModuleCat.hom_ext ((chainsBasis (k := k) Y n).ext fun y => ?_)
  obtain ⟨x, rfl⟩ := hp.surjective _ y
  rw [sum_f_hom]
  refine (congrArg (((chains k).map p).f n) (transferMod_single hp x)).trans ((map_sum _ _ _).trans ?_)
  refine Finset.sum_congr rfl fun q _ => (chains_map_single p ((actBy X q).app _ x)).trans ?_
  exact congrArg single ((hp.app_eq_iff _ _).mpr ⟨q, rfl⟩).symm

include hp in
/-- **A finite covering whose group acts trivially on homology.** -/
theorem IsPrincipal.bijective_of_finite (hQ : IsUnit (Fintype.card Q : k)) (n : ℕ)
    (h : ∀ q : Q, hm ((chains k).map (actBy X q)) n = LinearMap.id) :
    Function.Bijective (hm ((chains k).map p) n) := by
  have h₁ x : hm (transferChains hp) n (hm ((chains k).map p) n x) = (Fintype.card Q : k) • x := by
    rw [← hm_comp, map_transferChains, hm_sum, Finset.sum_congr rfl fun q _ => LinearMap.congr_fun (h q) x,
      Finset.sum_const, Finset.card_univ, ← Nat.cast_smul_eq_nsmul k]
    rfl
  have h₂ y : hm ((chains k).map p) n (hm (transferChains hp) n y) = (Fintype.card Q : k) • y := by
    rw [← hm_comp, transferChains_map, hm_sum, Finset.sum_congr rfl fun _ _ => LinearMap.congr_fun (hm_id _ n) y,
      Finset.sum_const, Finset.card_univ, ← Nat.cast_smul_eq_nsmul k]
    rfl
  obtain ⟨u, hu⟩ := hQ
  refine ⟨fun x x' e => ?_, fun y => ⟨(↑u⁻¹ : k) • hm (transferChains hp) n y, ?_⟩⟩
  · have e := congrArg (hm (transferChains hp) n) e
    rw [h₁, h₁, ← hu] at e
    have e := congrArg ((↑u⁻¹ : k) • ·) e
    simpa only [smul_smul, Units.inv_mul, one_smul] using e
  · rw [map_smul, h₂, ← hu, smul_smul, Units.inv_mul, one_smul]

end Transfer

section Kernel

variable {k : Type u} [CommRing k] [SSet.SplitChains k] {G Q : Type u} [Group G] [Group Q] [Fintype Q]
  (π : G →* Q)

omit [Fintype Q] in
theorem kerToCover_twistCover (g : G) :
    kerToCover π ≫ atVertex (cover π) (L := indiscrete G) (fun _ => g) ≫ twistCover π =
      nmap (MulAut.conjNormal g : MulAut π.ker).toMonoidHom ≫ kerToCover π ≫ actBy (cover π) (π g)⁻¹ := by
  refine NatTrans.ext (funext fun ⟨Δ⟩ => ConcreteCategory.hom_ext _ _ fun x => ?_)
  induction Δ using SimplexCategory.rec with
  | _ n =>
    refine Subtype.ext (Prod.ext (ext_BG fun i j h => ?_) (funext fun i => ?_))
    · refine (edge_twist ((nmap π.ker.subtype).app _ x) (fun _ => g) i j h).trans ?_
      refine Eq.trans ?_ (edge_nmap π.ker.subtype _ i j h).symm
      rw [edge_nmap]
      refine Eq.trans ?_ (congrArg π.ker.subtype
        (edge_nmap (MulAut.conjNormal g : MulAut π.ker).toMonoidHom x i j h)).symm
      rfl
    · exact (one_mul _).trans (mul_one _).symm

include π in
/-- **The kernel of a homomorphism to a finite group.** -/
theorem nmap_ker_bijective (hπ : Function.Surjective π) (hQ : IsUnit (Fintype.card Q : k)) (n : ℕ)
    (h : ∀ g : G, hm ((chains k).map (nmap (MulAut.conjNormal g : MulAut π.ker).toMonoidHom)) n =
      LinearMap.id) : Function.Bijective (hm ((chains k).map (nmap π.ker.subtype)) n) := by
  have hc : ∀ q : Q, hm ((chains k).map (actBy (cover π) q)) n = LinearMap.id := fun q => by
    obtain ⟨g, hg⟩ := hπ q⁻¹
    refine LinearMap.ext fun y => ?_
    obtain ⟨x, rfl⟩ := (kerToCover_bijective (k := k) π hπ n).2 y
    have e₁ : atVertex (cover π) (L := indiscrete G) (fun _ => (1 : G)) ≫ twistCover π = 𝟙 _ := by
      refine NatTrans.ext (funext fun ⟨Δ⟩ => ConcreteCategory.hom_ext _ _ fun z => ?_)
      induction Δ using SimplexCategory.rec with
      | _ n =>
        refine Subtype.ext (Prod.ext (ext_BG fun i j h => ?_) (funext fun i => ?_))
        · refine (edge_twist z.1.1 (fun _ => 1) i j h).trans ?_
          rw [one_mul, inv_one, mul_one]
          rfl
        · change z.1.2 i * (π 1)⁻¹ = z.1.2 i
          rw [map_one, inv_one, mul_one]
    have e₂ := congrArg (fun f => hm ((chains k).map f) n x) (kerToCover_twistCover π g)
    simp only [Functor.map_comp, hm_comp] at e₂
    rw [← hm_comp ((chains k).map (atVertex _ _)), ← Functor.map_comp, hm_eq_of_homotopy (twistCover π) g 1, e₁,
      CategoryTheory.Functor.map_id, hm_id, h, hg, inv_inv] at e₂
    exact e₂.symm
  refine (congrArg Function.Bijective (funext fun x => ?_)).mpr
    (((isPrincipal_cover π).bijective_of_finite hQ n hc).comp (kerToCover_bijective (k := k) π hπ n))
  rw [Function.comp_apply, ← hm_comp, ← Functor.map_comp]
  rfl

end Kernel

end SSet
