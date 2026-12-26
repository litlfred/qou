import MathlibExt.HomologyOfCycles
import MathlibExt.KanComplex.Eilenberg
import MathlibExt.KanComplex.HurewiczReduced

/-!
# The Hurewicz theorem for Kan complexes

Let `X` be a Kan complex with a vertex `x` and let `k` be a ring. The Hurewicz map sends the class of
a sphere `a` to the homology class of the cycle `a - *`, where `*` is the constant sphere
(`SSet.hurewicz`). It is natural (`SSet.homologyMap_hurewicz`).

**Theorem** (`SSet.hurewicz_bijective`). If `X` is connected and `π₁, …, π_(n+1)` vanish, then the map
`k ⊗ π_(n+2)(X, x) → H_(n+2)(X; k)` is bijective.

For a complex with one simplex in dimension `n + 1` this is proved in
`MathlibExt.KanComplex.HurewiczReduced`. The general case follows because the inclusion of the
Eilenberg subcomplex induces isomorphisms on both sides (`SSet.eilenberg.piEquiv`,
`SSet.Deformation.quasiIso_ι`).
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial TensorProduct

universe u

namespace SSet

open Hurewicz Sphere KanPi

variable (k : Type u) [Ring k] {X Y : SSet.{u}} (x : X _⦋0⦌) (n : ℕ)

variable {x n} in
/-- The cycle of a sphere. -/
noncomputable def sphereCycle (a : Sphere x (n + 1)) : LinearMap.ker (bd k X (n + 1)) :=
  ⟨single a.1 - single (1 : Sphere x (n + 1)).1, by
    rw [LinearMap.mem_ker, map_sub]
    refine sub_eq_zero.mpr ((chains_d_single (k := k) a.1).trans
      (Eq.trans ?_ (chains_d_single (k := k) (1 : Sphere x (n + 1)).1).symm))
    simp only [a.2, (1 : Sphere x (n + 1)).2]⟩

theorem mkQ_sphereCycle (a : Sphere x (n + 1)) :
    (LinearMap.range (bd k X (n + 2))).mkQ (sphereCycle k a).1 = sphereClass k x a := map_sub _ _ _

/-- The homology class of a sphere. -/
noncomputable def sphereHomology (a : Sphere x (n + 1)) : ((chains k).obj X).homology (n + 2) :=
  ChainComplex.homologyClass ((chains k).obj X) (n + 1) (sphereCycle k a)

theorem sphereHomology_isProd {a b c : Sphere x (n + 1)} (h : IsProd a b c) :
    sphereHomology k x n c = sphereHomology k x n a + sphereHomology k x n b := by
  rw [sphereHomology, sphereHomology, sphereHomology, ← map_add]
  refine (ChainComplex.homologyClass_eq_iff _ _).mpr ((mkQ_sphereCycle k x n c).trans
    ((sphereClass_isProd k x h).trans ?_))
  rw [← mkQ_sphereCycle, ← mkQ_sphereCycle, ← map_add]
  rfl

theorem sphereHomology_one : sphereHomology k x n 1 = 0 := by
  rw [sphereHomology, show sphereCycle k (1 : Sphere x (n + 1)) = 0 from Subtype.ext (sub_self _),
    map_zero]

/-- The Hurewicz map. -/
noncomputable def hurewicz [HornFilling X] :
    Additive (KanPi x (n + 1)) →+ ((chains k).obj X).homology (n + 2) where
  toFun a := Quotient.lift (s := setoid x (n + 1)) (sphereHomology k x n) (fun a b h => by
    rw [sphereHomology_isProd k x n (show IsProd a 1 b from h), sphereHomology_one, add_zero]) a.toMul
  map_zero' := sphereHomology_one k x n
  map_add' a b := by
    obtain ⟨a, ha⟩ := mk_surjective a.toMul
    obtain ⟨b, hb⟩ := mk_surjective b.toMul
    obtain ⟨c, hc⟩ := IsProd.exists_mul a b
    rw [toMul_add, ← ha, ← hb, isProd_iff.mp hc]
    exact sphereHomology_isProd k x n hc

theorem hurewicz_mk [HornFilling X] (a : Sphere x (n + 1)) :
    hurewicz k x n (Additive.ofMul (mk a)) = sphereHomology k x n a := rfl

/-- **The Hurewicz map is natural.** -/
theorem homologyMap_hurewicz [HornFilling X] [HornFilling Y] (g : X ⟶ Y)
    (a : KanPi x (n + 1)) :
    HomologicalComplex.homologyMap ((chains k).map g) (n + 2) (hurewicz k x n (Additive.ofMul a)) =
      hurewicz k (g.app _ x) n (Additive.ofMul (KanPi.map g x (n + 1) a)) := by
  obtain ⟨a, rfl⟩ := mk_surjective a
  refine ChainComplex.homologyMap_homologyClass (n + 1) ((chains k).map g) _ _ ?_
  refine (map_sub _ _ _).trans (congrArg₂ _ (chains_map_single g _) ((chains_map_single g _).trans ?_))
  exact congrArg _ (app_pt g x _)

/-- The Hurewicz map with coefficients in `k`. -/
noncomputable def hurewiczTensor [HornFilling X] :
    k ⊗[ℤ] Additive (KanPi x (n + 1)) →ₗ[k] ((chains k).obj X).homology (n + 2) :=
  tensorLift k (hurewicz k x n)

theorem hurewiczTensor_tmul [HornFilling X] (r : k) (a : Additive (KanPi x (n + 1))) :
    hurewiczTensor k x n (r ⊗ₜ a) = r • hurewicz k x n a := rfl

theorem homologyMap_hurewiczTensor [HornFilling X] [HornFilling Y] (g : X ⟶ Y)
    (t : k ⊗[ℤ] Additive (KanPi x (n + 1))) :
    HomologicalComplex.homologyMap ((chains k).map g) (n + 2) (hurewiczTensor k x n t) =
      hurewiczTensor k (g.app _ x) n
        ((KanPi.map g x (n + 1)).toAdditive.toIntLinearMap.lTensor k t) := by
  induction t using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | add t t' h h' => simp only [map_add, h, h']
  | tmul r a =>
    rw [hurewiczTensor_tmul, map_smul, LinearMap.lTensor_tmul, hurewiczTensor_tmul]
    exact congrArg _ (homologyMap_hurewicz k x n g a.toMul)

theorem exists_hurewiczTensor_eq [HornFilling X] (t : k ⊗[ℤ] Additive (KanPi x (n + 1))) :
    ∃ w, (LinearMap.range (bd k X (n + 2))).mkQ w.1 = tensorToQuot k x t ∧
      hurewiczTensor k x n t = ChainComplex.homologyClass ((chains k).obj X) (n + 1) w := by
  induction t using TensorProduct.induction_on with
  | zero => exact ⟨0, by simp only [map_zero, ZeroMemClass.coe_zero], by simp only [map_zero]⟩
  | add t t' h h' =>
    obtain ⟨w, h₁, h₂⟩ := h
    obtain ⟨w', h₁', h₂'⟩ := h'
    exact ⟨w + w', by rw [map_add, ← h₁, ← h₁', ← map_add]; rfl, by rw [map_add, h₂, h₂', map_add]⟩
  | tmul r a =>
    obtain ⟨a, ha⟩ := mk_surjective a.toMul
    obtain rfl : Additive.ofMul (mk a) = _ := ha
    refine ⟨r • sphereCycle k a, ?_, ?_⟩
    · rw [tensorToQuot_tmul, piToQuot_mk, ← mkQ_sphereCycle, ← map_smul]
      rfl
    · rw [hurewiczTensor_tmul, hurewicz_mk, map_smul, sphereHomology]

/-- The Hurewicz theorem for a complex with one simplex in dimension `n + 1`. -/
theorem hurewicz_bijective_of_subsingleton [HornFilling X] [Subsingleton (X _⦋n + 1⦌)] :
    Function.Bijective (hurewiczTensor k x n) := by
  have key (z : LinearMap.ker (bd k X (n + 1))) : hurewiczTensor k x n (chainToPi k x z.1) =
      ChainComplex.homologyClass ((chains k).obj X) (n + 1) z := by
    obtain ⟨w, h₁, h₂⟩ := exists_hurewiczTensor_eq k x n (chainToPi k x z.1)
    rw [h₂]
    exact (ChainComplex.homologyClass_eq_iff _ _).mpr
      (h₁.trans (tensorToQuot_chainToPi_of_cycle k x z.2))
  constructor
  · refine (injective_iff_map_eq_zero _).mpr fun t ht => ?_
    obtain ⟨z, hz, rfl⟩ := exists_cycle k x t
    obtain ⟨b, hb⟩ := (ChainComplex.homologyClass_eq_zero_iff _ _).mp ((key ⟨z, hz⟩).symm.trans ht)
    rw [show z = bd k X (n + 2) b from hb.symm, chainToPi_bd]
  · intro c
    obtain ⟨z, rfl⟩ := ChainComplex.homologyClass_surjective _ _ c
    exact ⟨_, key z⟩

/-- **The Hurewicz theorem.** For a connected Kan complex in which `π₁, …, π_(n+1)` vanish, the
Hurewicz map from `k ⊗ π_(n+2)` to the homology in degree `n + 2` is bijective. -/
theorem hurewicz_bijective [HornFilling X] (h₀ : ∀ v : X _⦋0⦌, ∃ e : X _⦋1⦌, X.δ 0 e = v ∧ X.δ 1 e = x)
    (h₁ : ∀ i ≤ n, Subsingleton (KanPi x i)) : Function.Bijective (hurewiczTensor k x n) := by
  have := eilenberg.subsingleton (x := x) (M := n + 1) le_rfl
  have h₂ := hurewicz_bijective_of_subsingleton k (eilenberg.vertex x (n + 1)) n
  have h₃ := (eilenberg.deformation h₀ fun i hi => h₁ i (Nat.le_of_lt_succ hi)).quasiIso_ι k
    (K := eilenberg x (n + 1)) fun _ => rfl
  have h₄ : Function.Bijective
      (HomologicalComplex.homologyMap ((chains k).map (eilenberg x (n + 1)).ι) (n + 2)) :=
    ConcreteCategory.bijective_of_isIso _
  have h₅ : Function.Bijective (((eilenberg.piEquiv (x := x) (le_refl (n + 1))).toAdditive
      |>.toIntLinearEquiv).lTensor k) := LinearEquiv.bijective _
  refine (Function.Bijective.of_comp_iff _ h₅).mp ?_
  convert h₄.comp h₂ using 1
  exact funext fun t => (homologyMap_hurewiczTensor k (eilenberg.vertex x (n + 1)) n
    (eilenberg x (n + 1)).ι t).symm

end SSet
