import Mathlib.AlgebraicTopology.DoldKan.HomotopyEquivalence
import MathlibExt.KanComplex.Hurewicz
import MathlibExt.KanComplex.SimplicialGroup
import MathlibExt.ResolutionComparison
import MathlibExt.VectorChains

/-!
# The homotopy groups of a simplicial module

Let `Y` be a simplicial module, and `U Y` its underlying simplicial set, which is a Kan complex.

* `SimplicialModule.piEval`: the Hurewicz map `π_(n+2)(U Y) → H_(n+2)(U Y; k)`, followed by the map
  `H_(n+2)(U Y; k) → H_(n+2)(Y)`.
* `SimplicialModule.piEval_bijective`: it is bijective.

An element of `Y` in degree `n + 2`, all of whose faces are zero, is a sphere of `U Y`. By the
projector of Dold and Kan every class of `H_(n+2)(Y)` is represented by such an element, and an
element of this kind that is a boundary is the zeroth face of an element whose other faces are zero.
-/

open CategoryTheory Opposite Simplicial AlgebraicTopology ChainComplex DoldKan

universe u

namespace SimplicialModule

variable {k : Type u} [CommRing k] (Y : SimplicialObject (ModuleCat.{u} k))

section Projector

variable {Y} {n : ℕ}

/-- The faces of positive index vanish on the image of the projector. -/
theorem δ_PInfty (y : Y _⦋n + 1⦌) (i : Fin (n + 1)) :
    Y.δ i.succ ((PInfty.f (n + 1) : Y _⦋n + 1⦌ ⟶ _) y) = 0 := by
  have h : HigherFacesVanish (n + 1) (PInfty.f (n + 1) : Y _⦋n + 1⦌ ⟶ _) :=
    HigherFacesVanish.of_P (n + 1) n
  exact ConcreteCategory.congr_hom (h i (by omega)) y

/-- The projector fixes the elements on which the faces of positive index vanish. -/
theorem PInfty_eq_self (a : Y _⦋n + 1⦌) (h : ∀ i : Fin (n + 1), Y.δ i.succ a = 0) :
    (PInfty.f (n + 1) : Y _⦋n + 1⦌ ⟶ _) a = a := by
  let φ : ModuleCat.of k k ⟶ Y _⦋n + 1⦌ := ModuleCat.ofHom (LinearMap.toSpanSingleton k _ a)
  have hφ : HigherFacesVanish (n + 1) φ := fun j _ => ModuleCat.hom_ext (LinearMap.ext_ring (by
    refine Eq.trans ?_ (h j)
    exact congrArg (Y.δ j.succ) (one_smul k a)))
  have := ConcreteCategory.congr_hom hφ.comp_P_eq_self (1 : k)
  have e : φ (1 : k) = a := one_smul k a
  refine Eq.trans ?_ (this.trans e)
  exact congrArg (PInfty.f (n + 1) : Y _⦋n + 1⦌ ⟶ _) e.symm

/-- The differential of an element on which the faces of positive index vanish is its zeroth face. -/
theorem d_eq_δ (a : Y _⦋n + 1⦌) (h : ∀ i : Fin (n + 1), Y.δ i.succ a = 0) :
    ((alternatingFaceMapComplex _).obj Y).d (n + 1) n a = Y.δ 0 a := by
  change ((AlternatingFaceMapComplex.obj Y).d (n + 1) n).hom a = _
  rw [AlternatingFaceMapComplex.obj_d_eq, ModuleCat.hom_sum, LinearMap.sum_apply, Fin.sum_univ_succ,
    Finset.sum_eq_zero fun i _ => ?_, add_zero]
  · exact congrArg (fun f : Y _⦋n + 1⦌ ⟶ Y _⦋n⦌ => f a) (one_smul ℤ (Y.δ 0))
  · refine (LinearMap.congr_fun (map_zsmul (ModuleCat.homAddEquiv
      (M := Y _⦋n + 1⦌) (N := Y _⦋n⦌)) _ (Y.δ i.succ)) a).trans ?_
    exact (congrArg _ (h i)).trans (zsmul_zero _)

end Projector

noncomputable instance (Δ : SimplexCategoryᵒᵖ) : Group ((toSSet.obj Y).obj Δ) :=
  inferInstanceAs (Group (Multiplicative (Y.obj Δ)))

instance : SSet.IsSimplicialGroup (toSSet.obj Y) where
  map_mul f a b := (Y.map f).hom.map_add (a : Y.obj _) (b : Y.obj _)

instance : SSet.HornFilling (toSSet.obj Y) := SSet.hornFilling_of_isSimplicialGroup _

/-- The zero vertex. -/
noncomputable def origin : (toSSet.obj Y) _⦋0⦌ := (0 : Y _⦋0⦌)

open SSet SSet.Sphere SSet.KanPi SSet.Hurewicz

theorem pt_origin (n : ℕ) : pt (origin Y) n = (0 : Y _⦋n⦌) := map_zero (Y.map _).hom

variable {Y} in
/-- The sphere of an element whose faces are zero. -/
noncomputable def toSphere {n : ℕ} (a : Y _⦋n + 1⦌) (h : ∀ i : Fin (n + 2), Y.δ i a = 0) :
    Sphere (origin Y) n :=
  ⟨a, fun i => (h i).trans (pt_origin Y n).symm⟩

variable {Y} in
theorem δ_sphere {n : ℕ} (a : Sphere (origin Y) n) (i : Fin (n + 2)) :
    Y.δ i (a.1 : Y _⦋n + 1⦌) = 0 := (a.2 i).trans (pt_origin Y n)

/-- The Hurewicz map, followed by the evaluation `H_(n+2)(U Y; k) → H_(n+2)(Y)`. -/
noncomputable def piEval (n : ℕ) : Additive (KanPi (origin Y) (n + 1)) →+
    ((alternatingFaceMapComplex _).obj Y).homology (n + 2) :=
  (hm ((alternatingFaceMapComplex _).map (eval Y)) (n + 2)).toAddMonoidHom.comp
    (hurewicz k (origin Y) n)

/-- An element whose faces are zero, as a cycle. -/
noncomputable def faceCycle {n : ℕ} (a : Sphere (origin Y) n) :
    LinearMap.ker (((alternatingFaceMapComplex _).obj Y).d (n + 1) n).hom :=
  ⟨a.1, (d_eq_δ (Y := Y) a.1 fun i => δ_sphere a i.succ).trans (δ_sphere a 0)⟩

theorem piEval_mk {n : ℕ} (a : Sphere (origin Y) (n + 1)) :
    piEval Y n (Additive.ofMul (mk a)) =
      homologyClass ((alternatingFaceMapComplex _).obj Y) (n + 1) (faceCycle Y a) := by
  refine homologyMap_homologyClass (n + 1) ((alternatingFaceMapComplex _).map (eval Y)) _ _ ?_
  refine (map_sub ((eval Y).app _).hom _ _).trans ?_
  refine (congrArg₂ _ (eval_single Y _ _) (eval_single Y _ _)).trans ?_
  refine Eq.trans ?_ (sub_zero (G := Y _⦋n + 2⦌) a.1)
  exact congrArg _ (pt_origin Y (n + 2))

/-- The projector commutes with the differential. -/
theorem d_PInfty {n : ℕ} (y : Y _⦋n + 1⦌) :
    ((alternatingFaceMapComplex _).obj Y).d (n + 1) n ((PInfty.f (n + 1) : Y _⦋n + 1⦌ ⟶ _) y) =
      (PInfty.f n : Y _⦋n⦌ ⟶ _) (((alternatingFaceMapComplex _).obj Y).d (n + 1) n y) :=
  ConcreteCategory.congr_hom ((PInfty : AlternatingFaceMapComplex.obj Y ⟶ _).comm (n + 1) n) y

/-- A sphere whose class in `H_(n+1)(Y)` is zero is trivial in `π_(n+1)(U Y)`. -/
theorem mk_eq_one {n : ℕ} (a : Sphere (origin Y) n)
    (ha : homologyClass ((alternatingFaceMapComplex _).obj Y) n (faceCycle Y a) = 0) :
    mk a = 1 := by
  obtain ⟨w, hw⟩ := (homologyClass_eq_zero_iff _ _).1 ha
  let w' : Y _⦋n + 2⦌ := (PInfty.f (n + 2) : Y _⦋n + 2⦌ ⟶ _) w
  have h₀ : Y.δ 0 w' = (a.1 : Y _⦋n + 1⦌) := by
    refine (d_eq_δ w' (δ_PInfty w)).symm.trans ((d_PInfty Y w).trans ?_)
    refine (congrArg (PInfty.f (n + 1) : Y _⦋n + 1⦌ ⟶ _) hw).trans ?_
    exact PInfty_eq_self _ fun i => δ_sphere a i.succ
  have h : Bounds (four a 1 1 1) := ⟨w', fun j => by
    refine Fin.cases h₀ (fun j => ?_) j
    refine (δ_PInfty w j).trans ((pt_origin Y (n + 1)).symm.trans ?_)
    obtain ⟨j, hj⟩ := j
    rcases j with _ | _ | _ | j <;> rfl⟩
  have h' := isProd_iff.1 (show IsProd 1 a 1 from h)
  rwa [KanPi.mk_one, _root_.one_mul] at h'

/-- **The homotopy groups of a simplicial module are its homology groups.** -/
theorem piEval_bijective (n : ℕ) : Function.Bijective (piEval Y n) := by
  constructor
  · rw [injective_iff_map_eq_zero]
    intro a ha
    obtain ⟨a, rfl⟩ := Additive.ofMul.surjective a
    obtain ⟨a, rfl⟩ := mk_surjective a
    rw [piEval_mk] at ha
    exact congrArg Additive.ofMul (mk_eq_one Y a ha)
  · intro c
    obtain ⟨⟨y, hy⟩, rfl⟩ := homologyClass_surjective _ _ c
    let y' : Y _⦋n + 2⦌ := (PInfty.f (n + 2) : Y _⦋n + 2⦌ ⟶ _) y
    have h₀ : Y.δ 0 y' = 0 := by
      refine (d_eq_δ y' (δ_PInfty y)).symm.trans ((d_PInfty Y y).trans ?_)
      exact (congrArg (PInfty.f (n + 1) : Y _⦋n + 1⦌ ⟶ _) hy).trans (map_zero _)
    let a : Sphere (origin Y) (n + 1) := toSphere y' (Fin.cases h₀ (δ_PInfty y))
    refine ⟨Additive.ofMul (mk a), (piEval_mk Y a).trans ?_⟩
    have h := homologyMap_homologyClass (n + 1) (PInfty : AlternatingFaceMapComplex.obj Y ⟶ _)
      ⟨y, hy⟩ (faceCycle Y a) rfl
    refine h.symm.trans ?_
    rw [(homotopyPInftyToId Y).homologyMap_eq, HomologicalComplex.homologyMap_id]
    rfl

section Tensor

variable [Algebra ℚ k] (hk : Function.Surjective (algebraMap ℚ k))

include hk in
/-- Over a quotient of `ℚ`, the extension of scalars of a module from `ℤ` is the module. -/
theorem lift_smul_bijective (M : Type*) [AddCommGroup M] [Module k M] :
    Function.Bijective (tensorLift k (M := M) (AddMonoidHom.id M)) := by
  have h : ∀ t : TensorProduct ℤ k M, 1 ⊗ₜ tensorLift k (AddMonoidHom.id M) t = t := fun t => by
    induction t using TensorProduct.induction_on with
    | zero => rw [map_zero, TensorProduct.tmul_zero]
    | add a b ha hb => rw [map_add, TensorProduct.tmul_add, ha, hb]
    | tmul r m =>
      change 1 ⊗ₜ (r • m) = _
      obtain ⟨q, rfl⟩ := hk r
      have hd : ((q.den : ℚ)) ≠ 0 := by exact_mod_cast q.den_nz
      let u : k := algebraMap ℚ k (q.den : ℚ)⁻¹
      have h1 : (q.den : ℤ) • (u • m) = m := by
        rw [← Int.cast_smul_eq_zsmul k, smul_smul]
        have : ((q.den : ℤ) : k) * u = 1 := by
          rw [← map_intCast (algebraMap ℚ k), ← map_mul, Int.cast_natCast, mul_inv_cancel₀ hd,
            _root_.map_one]
        rw [this, one_smul]
      have h2 : (q.den : ℤ) • algebraMap ℚ k q = (q.num : ℤ) • (1 : k) := by
        rw [← map_zsmul, ← _root_.map_one (algebraMap ℚ k), ← map_zsmul]
        congr 1
        rw [zsmul_eq_mul, zsmul_eq_mul, mul_one, Int.cast_natCast]
        exact Rat.den_mul_eq_num q
      have h3 : algebraMap ℚ k q • m = q.num • (u • m) := by
        conv_lhs => rw [← h1]
        rw [smul_comm, ← smul_assoc, h2, smul_assoc, one_smul]
      rw [h3, ← TensorProduct.smul_tmul, ← h2, TensorProduct.smul_tmul,
        h1]
  refine ⟨fun a b hab => ?_, fun m => ⟨1 ⊗ₜ m, one_smul k m⟩⟩
  rw [← h a, ← h b, hab]

/-- The evaluation of the Hurewicz map, with coefficients in `k`. -/
noncomputable def piEvalTensor (n : ℕ) : TensorProduct ℤ k (Additive (KanPi (origin Y) (n + 1))) →ₗ[k]
    ((alternatingFaceMapComplex _).obj Y).homology (n + 2) :=
  hm ((alternatingFaceMapComplex _).map (eval Y)) (n + 2) ∘ₗ hurewiczTensor k (origin Y) n

include hk in
theorem piEvalTensor_bijective (n : ℕ) : Function.Bijective (piEvalTensor Y n) := by
  have e : ⇑(piEvalTensor Y n) = tensorLift k (AddMonoidHom.id _) ∘
      (AddEquiv.ofBijective _ (piEval_bijective Y n)).toIntLinearEquiv.lTensor k := by
    refine funext fun t => ?_
    induction t using TensorProduct.induction_on with
    | zero => rw [map_zero, Function.comp_apply, map_zero, map_zero]
    | add a b ha hb => rw [map_add, ha, hb, Function.comp_apply, Function.comp_apply,
        Function.comp_apply, map_add, map_add]
    | tmul r a => exact map_smul (hm ((alternatingFaceMapComplex _).map (eval Y)) (n + 2)) r _
  rw [e]
  exact (lift_smul_bijective hk _).comp (LinearEquiv.bijective _)

end Tensor

end SimplicialModule
