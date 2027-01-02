import MathlibExt.KanComplex.EilenbergMacLaneHomotopy
import MathlibExt.KanComplex.PrincipalComparison
import MathlibExt.TorsionQuotient
import Mathlib.GroupTheory.Torsion

/-!
# Rational homology of the Eilenberg–MacLane complexes

Let `k` be a commutative `ℚ`-algebra.

* `SSet.EM.bijective_toPt`: if `T` is a torsion group and `m > 0`, then `K(T, m)` has the homology of a
  point.
* `SSet.EM.bijective_map`: if the kernel and the cokernel of `f : A →* B` are torsion groups and `m > 0`,
  then `K(A, m) ⟶ K(B, m)` is an isomorphism on homology.

For `m = 1` the first statement is about the quotient of a contractible simplicial set by the group `T`,
and the general case follows with the path fibrations. The second statement is for a surjective map the
theorem on quotients by acyclic groups, and for an injective map the comparison theorem.
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial ChainComplex SSet.EZ

universe u

namespace SSet

variable {k : Type u} [CommRing k]

theorem eq_point {Δ : SimplexCategoryᵒᵖ} (x y : (Δ[0] : SSet.{u}).obj Δ) : x = y :=
  stdSimplex.objEquiv.injective (SimplexCategory.isTerminalZero.hom_ext _ _)

/-- A map from a contractible simplicial set to a point is an isomorphism on homology. -/
theorem Cone.bijective_toPt {K : SSet.{u}} (c : Cone K) (n : ℕ) :
    Function.Bijective (hm ((chains k).map (toPt K)) n) := by
  let g : (Δ[0] : SSet.{u}) ⟶ K := yonedaEquiv.symm c.pt
  have h₁ : g ≫ toPt K = 𝟙 _ := NatTrans.ext (funext fun Δ => ConcreteCategory.hom_ext _ _ fun x =>
    eq_point _ _)
  have h₂ (x : ((chains k).obj K).homology n) :
      hm ((chains k).map g) n (hm ((chains k).map (toPt K)) n x) = x := by
    obtain ⟨⟨x, hx⟩, rfl⟩ := ChainTensor.cls_surjective _ n x
    rcases n with _ | n
    · have key : ∀ x : ((chains k).obj K).X 0,
          hm ((chains k).map g) 0 (hm ((chains k).map (toPt K)) 0
            (ChainTensor.cls _ 0 ⟨x, ChainTensor.mem_Z_zero x⟩)) =
              ChainTensor.cls _ 0 ⟨x, ChainTensor.mem_Z_zero x⟩ := by
        let L : ((chains k).obj K).X 0 →ₗ[k] ((chains k).obj K).homology 0 :=
          ChainTensor.cls _ 0 ∘ₗ LinearMap.codRestrict _ LinearMap.id fun x => ChainTensor.mem_Z_zero x
        refine fun x => mem_of_single
          (LinearMap.eqLocus (hm ((chains k).map g) 0 ∘ₗ hm ((chains k).map (toPt K)) 0 ∘ₗ L) L)
          (fun v => ?_) x
        change hm _ 0 (hm _ 0 (ChainTensor.cls _ 0 ⟨single v, _⟩)) = ChainTensor.cls _ 0 ⟨single v, _⟩
        rw [← hm_comp, ← Functor.map_comp]
        refine (ChainTensor.homologyMap_cls _ _).trans ?_
        rw [eq_comm, ← sub_eq_zero, ← map_sub]
        refine Eq.trans (congrArg _ (Subtype.ext ?_)) (ChainTensor.cls_d (c.h k 0 (single v)))
        rw [c.d_h_single]
        refine congrArg (single v - ·) ((chains_map_single _ _).trans (congrArg single ?_))
        change (yonedaEquiv.symm c.pt).app _ (stdSimplex.const 0 0 _) = c.pt
        rw [stdSimplex_zero_eq (stdSimplex.const 0 0 _) (yonedaEquiv (𝟙 _)), ← yonedaEquiv_comp,
          Category.id_comp, Equiv.apply_symm_apply]
      exact key x
    · obtain ⟨w, hw⟩ := c.exact n x ((ChainTensor.mem_Z_succ x).mp hx)
      have : ChainTensor.cls ((chains k).obj K) (n + 1) ⟨x, hx⟩ = 0 := by
        refine Eq.trans (congrArg _ (Subtype.ext hw.symm)) (ChainTensor.cls_d w)
      rw [this, map_zero, map_zero]
  refine ⟨fun a b h => by rw [← h₂ a, h, h₂], fun y => ⟨hm ((chains k).map g) n y, ?_⟩⟩
  rw [← hm_comp, ← Functor.map_comp, h₁, CategoryTheory.Functor.map_id, hm_id]
  rfl

instance (G : SSet.{u}) [∀ Δ, Group (G.obj Δ)] [IsSimplicialGroup G] : IsSimplicialAction G G where
  map_smul f g z := IsSimplicialGroup.map_mul f g z

/-- The regular action. -/
theorem isPrincipal_toPt (G : SSet.{u}) [∀ Δ, Group (G.obj Δ)] : IsPrincipal G (toPt G) where
  surjective _ _ := ⟨1, eq_point _ _⟩
  app_eq_iff z z' := ⟨fun _ => ⟨z' * z⁻¹, inv_mul_cancel_right _ _⟩, fun _ => rfl⟩
  free _ _ _ h := mul_right_cancel h

namespace EM

variable {A B : Type u} [CommGroup A] [CommGroup B] {m : ℕ}

variable (m) in
/-- The map of cochains of a homomorphism of the coefficients. -/
def _root_.SSet.Coch.map (f : A →* B) : Coch A m ⟶ Coch B m where
  app _ := TypeCat.ofHom fun c t => f (c t)

theorem cod_map (f : A →* B) {a : SimplexCategory} (c : (⦋m⦌ ⟶ a) → A) (s : ⦋m + 1⦌ ⟶ a) :
    cod (fun t => f (c t)) s = f (cod c s) := by
  simp only [cod, map_prod, map_zpow]

variable (m) in
/-- The map of Eilenberg–MacLane complexes of a homomorphism. -/
def map (f : A →* B) : EM A m ⟶ EM B m where
  app _ := TypeCat.ofHom fun c => ⟨fun t => f (c.1 t), fun s => (cod_map f c.1 s).trans ((congrArg f (c.2 s)).trans f.map_one)⟩

theorem map_app_mul (f : A →* B) {Δ : SimplexCategoryᵒᵖ} (g g' : (EM A m).obj Δ) :
    (map m f).app Δ (g * g') = (map m f).app Δ g * (map m f).app Δ g' :=
  Subtype.ext (funext fun _ => f.map_mul _ _)

theorem coboundary_naturality (f : A →* B) :
    coboundary A m ≫ map (m + 1) f = Coch.map m f ≫ coboundary B m :=
  NatTrans.ext (funext fun _ => ConcreteCategory.hom_ext _ _ fun c => Subtype.ext (funext fun s => (cod_map f c s).symm))

section Torsion

variable [Algebra ℚ k] {T : Type u} [CommGroup T] (hT : ∀ g : T, IsOfFinOrder g)

/-- A cocycle of degree zero is constant. -/
theorem apply_eq {a : SimplexCategory} (c : (⦋0⦌ ⟶ a) → T) (hc : ∀ s, cod c s = 1) (t : ⦋0⦌ ⟶ a) :
    c t = c (SimplexCategory.δ 1 ≫ coneOf (𝟙 _ ≫ SimplexCategory.const ⦋0⦌ a 0)) := by
  have h := hc (coneOf t)
  rw [cod, Fin.prod_univ_two, δ_zero_coneOf, Fin.val_zero, Fin.val_one, pow_zero, pow_one, zpow_one,
    zpow_neg_one, mul_inv_eq_one] at h
  refine h.trans (congrArg c (SimplexCategory.Hom.ext _ _ (OrderHom.ext _ _ (funext fun j => ?_))))
  rw [Fin.fin_one_eq_zero j]
  rfl

/-- The translation by a constant. -/
def translate (g : T) : Coch T 0 ⟶ Coch T 0 where
  app _ := TypeCat.ofHom fun c t => g * c t

include hT in
theorem surjective_coboundary (n : ℕ) :
    Function.Surjective (hm ((chains k).map (coboundary T 0)) n) := by
  refine surjective_of_torsion (k := k) (τ := translate) (fun g g' => ?_) (fun g => ?_) hT
    (fun n => isPrincipal_coboundary.surjective _) (fun n x x' h => ?_) n
  · refine NatTrans.ext (funext fun _ => ConcreteCategory.hom_ext _ _ fun c => funext fun t => ?_)
    exact (mul_assoc _ _ _).trans (mul_left_comm _ _ _)
  · refine NatTrans.ext (funext fun _ => ConcreteCategory.hom_ext _ _ fun c => Subtype.ext (funext fun s => ?_))
    refine (cod_mul (fun _ => g) c s).trans (mul_eq_right.mpr ?_)
    rw [cod, Fin.prod_univ_two, Fin.val_zero, Fin.val_one, pow_zero, pow_one, zpow_one, zpow_neg_one,
      mul_inv_cancel]
  · obtain ⟨g, rfl⟩ := (isPrincipal_coboundary.app_eq_iff _ _).mp h
    exact ⟨_, funext fun t => congrArg (· * x t) (apply_eq g.1 g.2 t).symm⟩

variable [SSet.SplitChains k]

omit [Algebra ℚ k] [SSet.SplitChains k] in
theorem toPt_comp_coboundary (m n : ℕ) : ⇑(hm ((chains k).map (toPt (EM T (m + 1)))) n) ∘
    ⇑(hm ((chains k).map (coboundary T m)) n) = ⇑(hm ((chains k).map (toPt (Coch T m))) n) :=
  funext fun x => by
    rw [Function.comp_apply, ← hm_comp, ← Functor.map_comp]
    rfl

include hT in
/-- **`K(T, m)` has the rational homology of a point**, for a torsion group `T` and `m > 0`. -/
theorem bijective_toPt (m n : ℕ) : Function.Bijective (hm ((chains k).map (toPt (EM T (m + 1)))) n) := by
  induction m generalizing n with
  | zero =>
    have h₁ := surjective_coboundary (k := k) hT n
    have h₂ := (Coch.cone T 0).bijective_toPt (k := k) n
    rw [← toPt_comp_coboundary] at h₂
    refine ⟨fun a b hab => ?_, h₂.2.of_comp⟩
    obtain ⟨a, rfl⟩ := h₁ a
    obtain ⟨b, rfl⟩ := h₁ b
    rw [h₂.1 hab]
  | succ m ih =>
    refine (Function.Bijective.of_comp_iff _ (isPrincipal_coboundary.bijective_homologyMap
      (isAcyclicFactor_of_homology (k := k) ih) n)).mp ?_
    exact (congrArg Function.Bijective (toPt_comp_coboundary (m + 1) n)).mpr
      ((Coch.cone T (m + 1)).bijective_toPt n)

end Torsion

section Exact

variable (f : A →* B)

/-- The cocycles with values in a subgroup act on the cocycles by translation. -/
instance (K : Subgroup A) (Δ : SimplexCategoryᵒᵖ) : MulAction ((EM K m).obj Δ) ((EM A m).obj Δ) where
  smul g c := (map m K.subtype).app Δ g * c
  one_smul _ := Subtype.ext (funext fun _ => one_mul _)
  mul_smul _ _ _ := Subtype.ext (funext fun _ => mul_assoc _ _ _)

theorem smul_def (K : Subgroup A) {Δ : SimplexCategoryᵒᵖ} (g : (EM K m).obj Δ) (c : (EM A m).obj Δ) :
    g • c = (map m K.subtype).app Δ g * c := rfl

instance (K : Subgroup A) : IsSimplicialAction (EM K m) (EM A m) where
  map_smul _ _ _ := rfl

/-- **An exact sequence of coefficients gives a principal fibration.** -/
theorem isPrincipal_map (hf : Function.Surjective f) :
    IsPrincipal (EM f.ker (m + 1)) (map (m + 1) f) where
  surjective Δ z := by
    obtain ⟨b, rfl⟩ := isPrincipal_coboundary.surjective Δ z
    choose s hs using hf
    refine ⟨(coboundary A m).app Δ (fun t => s (b t)), ?_⟩
    refine (ConcreteCategory.congr_hom (NatTrans.congr_app (coboundary_naturality f) Δ) _).trans
      (congrArg ((coboundary B m).app Δ) ?_)
    exact funext fun t => hs _
  app_eq_iff z z' := by
    constructor
    · intro h
      have h (t) : f (z.1 t) = f (z'.1 t) := congrFun (congrArg Subtype.val h) t
      refine ⟨⟨fun t => ⟨(z' * z⁻¹).1 t, ?_⟩, fun s => ?_⟩, Subtype.ext (funext fun t => ?_)⟩
      · change f (z'.1 t * (z.1 t)⁻¹) = 1
        rw [f.map_mul, f.map_inv, h, mul_inv_cancel]
      · refine f.ker.subtype_injective ((cod_map f.ker.subtype _ s).symm.trans ?_)
        exact (z' * z⁻¹).2 s
      · exact inv_mul_cancel_right (z'.1 t) (z.1 t)
    · rintro ⟨g, rfl⟩
      refine Subtype.ext (funext fun t => ?_)
      change f (z.1 t) = f ((g.1 t).1 * z.1 t)
      rw [f.map_mul, (g.1 t).2, one_mul]
  free g g' z h := Subtype.ext (funext fun t => Subtype.ext
    (mul_right_cancel (congrFun (congrArg Subtype.val h) t)))

end Exact

variable [Algebra ℚ k] [SSet.SplitChains k] {f : A →* B}

/-- A surjective homomorphism with torsion kernel. -/
theorem bijective_map_of_surjective (hf : Function.Surjective f) (hT : ∀ g : f.ker, IsOfFinOrder g)
    (m n : ℕ) : Function.Bijective (hm ((chains k).map (map (m + 1) f)) n) :=
  (isPrincipal_map f hf).bijective_homologyMap (isAcyclicFactor_of_homology (bijective_toPt hT m)) n

omit [Algebra ℚ k] [SSet.SplitChains k] in
/-- `H_0(K(A, m))` is generated by the class of the unit for `m > 0`. -/
theorem isGeneratedBy_one : IsGeneratedBy k (1 : (EM A (m + 1)) _⦋0⦌) :=
  isGeneratedBy_of_connected _ isConnectedAt_one

/-- The inclusion of the kernel of a surjective homomorphism to a torsion group. -/
theorem bijective_map_ker (hf : Function.Surjective f) (hT : ∀ g : B, IsOfFinOrder g)
    (m n : ℕ) : Function.Bijective (hm ((chains k).map (map (m + 1) f.ker.subtype)) n) := by
  let ψ : (Δ[0] : SSet.{u}) ⟶ EM B (m + 1) := yonedaEquiv.symm 1
  have hψ : toPt (EM f.ker (m + 1)) ≫ ψ = map (m + 1) f.ker.subtype ≫ map (m + 1) f := by
    refine NatTrans.ext (funext fun Δ => ConcreteCategory.hom_ext _ _ fun c => ?_)
    refine Eq.trans (b := (1 : (EM B (m + 1)).obj Δ)) ?_ (Subtype.ext (funext fun t => (c.1 t).2.symm))
    exact pt_one (G := EM B (m + 1)) Δ.unop.len
  refine (isPrincipal_toPt _).bijective_of_quotient (θ := 𝟙 _) _ ψ hψ (isPrincipal_map f hf)
    (fun g z => map_app_mul _ g z) isGeneratedBy_one rfl (hm_id_bijective _) (fun n => ?_) n
  have h := bijective_toPt (k := k) hT m n
  refine (Function.Bijective.of_comp_iff' h _).mp ?_
  have e : ψ ≫ toPt _ = 𝟙 _ := NatTrans.ext (funext fun Δ => ConcreteCategory.hom_ext _ _ fun x => eq_point _ _)
  have e' : ⇑(hm ((chains k).map (toPt (EM B (m + 1)))) n) ∘ ⇑(hm ((chains k).map ψ) n) =
      ⇑(hm ((chains k).map (𝟙 (Δ[0] : SSet.{u}))) n) := funext fun x => by
    rw [Function.comp_apply, ← hm_comp, ← Functor.map_comp, e]
  rw [e']
  exact hm_id_bijective _ n

/-- **A homomorphism with torsion kernel and torsion cokernel is an isomorphism on the rational homology
of the Eilenberg–MacLane complexes of positive degree.** -/
theorem bijective_map (h₁ : ∀ a, f a = 1 → IsOfFinOrder a) (h₂ : ∀ b, ∃ n > 0, ∃ a, f a = b ^ n)
    (m n : ℕ) : Function.Bijective (hm ((chains k).map (map (m + 1) f)) n) := by
  let q : B →* B ⧸ f.range := QuotientGroup.mk' _
  have hq : ∀ b, b ∈ f.range ↔ b ∈ q.ker := fun b => by rw [QuotientGroup.ker_mk']
  let r : A →* q.ker := f.codRestrict q.ker fun a => (hq _).mp ⟨a, rfl⟩
  have hr : Function.Surjective r := fun b => by
    obtain ⟨a, ha⟩ := (hq b.1).mpr b.2
    exact ⟨a, Subtype.ext ha⟩
  have h₃ := bijective_map_of_surjective (k := k) hr (fun g => by
    exact (Submonoid.isOfFinOrder_coe (H := r.ker.toSubmonoid) (x := g)).symm.mpr (h₁ _ (congrArg Subtype.val g.2))) m n
  have h₄ := bijective_map_ker (k := k) (f := q) (QuotientGroup.mk'_surjective _) (fun b => by
    obtain ⟨b, rfl⟩ := QuotientGroup.mk'_surjective _ b
    obtain ⟨n, hn, a, ha⟩ := h₂ b
    refine isOfFinOrder_iff_pow_eq_one.mpr ⟨n, hn, ?_⟩
    rw [← map_pow]
    exact (QuotientGroup.eq_one_iff _).mpr ⟨a, ha⟩) m n
  have e : map (m + 1) f = map (m + 1) r ≫ map (m + 1) q.ker.subtype := rfl
  have e' : ⇑(hm ((chains k).map (map (m + 1) f)) n) =
      ⇑(hm ((chains k).map (map (m + 1) q.ker.subtype)) n) ∘ ⇑(hm ((chains k).map (map (m + 1) r)) n) :=
    funext fun x => by rw [Function.comp_apply, ← hm_comp, ← Functor.map_comp, ← e]
  rw [e']
  exact h₄.comp h₃

end EM

end SSet
