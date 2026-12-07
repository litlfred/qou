/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.AlternatingDomCoprodComp
import Mathlib.Topology.Algebra.Module.Alternating.Basic

set_option autoImplicit false

/-!
# Pullback of families of alternating forms along a fibrewise linear family

Over a commutative ring `R`, let `V : X → Type*`, `W : Y → Type*` be families of `R`-modules
(fibres over index sets `X`, `Y`), `f : X → Y` a map and `D x : V x →ₗ[R] W (f x)` a fibrewise
linear family (for a smooth map of manifolds: its differential). A family of alternating forms
`ω y : W y [⋀^ι]→ₗ[R] G` pulls back to `(f^* ω) x = (ω (f x)) ∘ D x` (`pullback`). This file
proves, with no analysis:

* `pullback_id` (`D` the identity: `id^* ω = ω`), `pullback_comp_apply` / `pullback_comp`
  (`(g ∘ f)^* = f^* ∘ g^*` given the chain rule `D_{g ∘ f} x = D_g (f x) ∘ D_f x` as a hypothesis),
  linearity (`pullback_add`, `pullback_smul`, `pullback_zero`, bundled as `pullbackₗ`);
* the wedge product `wedge a b` of an `R`-valued `m`-form and a `G`-valued `n`-form
  (`AlternatingMap.domCoprod` over `(m, n)`-shuffles, `R ⊗ G ≃ G`, `Fin m ⊕ Fin n ≃ Fin (m + n)`),
  its naturality `wedge_compLinearMap`, and `pullback_wedge` (`f^* (ω ∧ η) = f^* ω ∧ f^* η`).

The same statements hold for families of *continuous* alternating forms on topological modules
(`cpullback`, `cpullback_id`, `cpullback_comp`, `cpullbackₗ`, `cwedge_compContinuousLinearMap`,
`cpullback_wedge`); each is reduced to its algebraic version through `toAlternatingMap`, which is
injective. No continuity is proved here: the wedge of continuous forms enters only as an operation
whose underlying alternating map is `wedge`. These are the statements that
`QOU.Transcendental.MathlibExt.ManifoldFormsPullback` instantiates with `D = mfderiv`; there the
chain rule is `mfderiv_comp`, and the one archimedean step is the naturality of `d`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.AlternatingFormPullback

open QOU.Core.AlternatingDomCoprodComp

/-! ### Families of alternating maps over a commutative ring -/

section Algebraic

variable {R : Type*} [CommRing R] {X Y Z : Type*}
  {V : X → Type*} [∀ x, AddCommGroup (V x)] [∀ x, Module R (V x)]
  {W : Y → Type*} [∀ y, AddCommGroup (W y)] [∀ y, Module R (W y)]
  {U : Z → Type*} [∀ z, AddCommGroup (U z)] [∀ z, Module R (U z)]
  {G : Type*} [AddCommGroup G] [Module R G] {ι : Type*}

/-- Pullback of a family of alternating forms along `f : X → Y` and a fibrewise linear family
`D x : V x →ₗ[R] W (f x)`: `(f^* ω) x = (ω (f x)) ∘ D x`. -/
def pullback (f : X → Y) (D : ∀ x, V x →ₗ[R] W (f x)) (ω : ∀ y, W y [⋀^ι]→ₗ[R] G) :
    ∀ x, V x [⋀^ι]→ₗ[R] G :=
  fun x ↦ (ω (f x)).compLinearMap (D x)

theorem pullback_apply (f : X → Y) (D : ∀ x, V x →ₗ[R] W (f x)) (ω : ∀ y, W y [⋀^ι]→ₗ[R] G)
    (x : X) (v : ι → V x) : pullback f D ω x v = ω (f x) (fun i ↦ D x (v i)) := rfl

/-- `id^* ω = ω` when `D` is the identity in every fibre. -/
theorem pullback_id (D : ∀ x, V x →ₗ[R] V (id x)) (hD : ∀ x, D x = LinearMap.id)
    (ω : ∀ x, V x [⋀^ι]→ₗ[R] G) : pullback id D ω = ω := by
  funext x
  ext v
  simp only [pullback_apply, hD]
  rfl

/-- `(g ∘ f)^* ω = f^* (g^* ω)` at `x`, given the chain rule `D_{g ∘ f} x = D_g (f x) ∘ D_f x`
at `x`. -/
theorem pullback_comp_apply (f : X → Y) (g : Y → Z) (Df : ∀ x, V x →ₗ[R] W (f x))
    (Dg : ∀ y, W y →ₗ[R] U (g y)) (Dgf : ∀ x, V x →ₗ[R] U ((g ∘ f) x))
    (ω : ∀ z, U z [⋀^ι]→ₗ[R] G) (x : X) (h : Dgf x = (Dg (f x)).comp (Df x)) :
    pullback (g ∘ f) Dgf ω x = pullback f Df (pullback g Dg ω) x := by
  ext v
  simp only [pullback_apply, h]
  rfl

/-- `(g ∘ f)^* = f^* ∘ g^*`, given the chain rule at every point. -/
theorem pullback_comp (f : X → Y) (g : Y → Z) (Df : ∀ x, V x →ₗ[R] W (f x))
    (Dg : ∀ y, W y →ₗ[R] U (g y)) (Dgf : ∀ x, V x →ₗ[R] U ((g ∘ f) x))
    (ω : ∀ z, U z [⋀^ι]→ₗ[R] G) (h : ∀ x, Dgf x = (Dg (f x)).comp (Df x)) :
    pullback (g ∘ f) Dgf ω = pullback f Df (pullback g Dg ω) :=
  funext fun x ↦ pullback_comp_apply f g Df Dg Dgf ω x (h x)

theorem pullback_add (f : X → Y) (D : ∀ x, V x →ₗ[R] W (f x)) (ω₁ ω₂ : ∀ y, W y [⋀^ι]→ₗ[R] G) :
    pullback f D (ω₁ + ω₂) = pullback f D ω₁ + pullback f D ω₂ := by
  funext x; ext v; rfl

theorem pullback_smul (f : X → Y) (D : ∀ x, V x →ₗ[R] W (f x)) (c : R)
    (ω : ∀ y, W y [⋀^ι]→ₗ[R] G) : pullback f D (c • ω) = c • pullback f D ω := by
  funext x; ext v; rfl

theorem pullback_zero (f : X → Y) (D : ∀ x, V x →ₗ[R] W (f x)) :
    pullback f D (0 : ∀ y, W y [⋀^ι]→ₗ[R] G) = 0 := by
  funext x; ext v; rfl

/-- Pullback as an `R`-linear map. -/
def pullbackₗ (f : X → Y) (D : ∀ x, V x →ₗ[R] W (f x)) :
    (∀ y, W y [⋀^ι]→ₗ[R] G) →ₗ[R] (∀ x, V x [⋀^ι]→ₗ[R] G) where
  toFun := pullback f D
  map_add' := pullback_add f D
  map_smul' c ω := pullback_smul f D c ω

/-! ### The wedge product -/

variable {E E' : Type*} [AddCommGroup E] [Module R E] [AddCommGroup E'] [Module R E']

/-- The wedge `a ∧ b` of an `R`-valued alternating `m`-map and a `G`-valued alternating `n`-map:
the shuffle sum `AlternatingMap.domCoprod`, then `R ⊗ G ≃ G` on values and
`Fin m ⊕ Fin n ≃ Fin (m + n)` on indices. -/
def wedge {m n : ℕ} (a : E [⋀^Fin m]→ₗ[R] R) (b : E [⋀^Fin n]→ₗ[R] G) :
    E [⋀^Fin (m + n)]→ₗ[R] G :=
  (lidDomCoprod a b).domDomCongr finSumFinEquiv

/-- **The wedge product is natural**: `(L^* a) ∧ (L^* b) = L^* (a ∧ b)`. -/
theorem wedge_compLinearMap {m n : ℕ} (a : E' [⋀^Fin m]→ₗ[R] R) (b : E' [⋀^Fin n]→ₗ[R] G)
    (L : E →ₗ[R] E') :
    wedge (a.compLinearMap L) (b.compLinearMap L) = (wedge a b).compLinearMap L := by
  ext v
  simp only [wedge, AlternatingMap.domDomCongr_apply, AlternatingMap.compLinearMap_apply,
    lidDomCoprod_compLinearMap]
  rfl

/-- **Pullback commutes with the wedge product**: `f^* (ω ∧ η) = f^* ω ∧ f^* η`, for every `D`. -/
theorem pullback_wedge {m n : ℕ} (f : X → Y) (D : ∀ x, V x →ₗ[R] W (f x))
    (ω : ∀ y, W y [⋀^Fin m]→ₗ[R] R) (η : ∀ y, W y [⋀^Fin n]→ₗ[R] G) :
    pullback f D (fun y ↦ wedge (ω y) (η y)) =
      fun x ↦ wedge (pullback f D ω x) (pullback f D η x) :=
  funext fun x ↦ (wedge_compLinearMap (ω (f x)) (η (f x)) (D x)).symm

end Algebraic

/-! ### Families of continuous alternating maps -/

section TopologicalModules

variable {R : Type*} [CommRing R] {X Y Z : Type*}
  {V : X → Type*} [∀ x, AddCommGroup (V x)] [∀ x, Module R (V x)] [∀ x, TopologicalSpace (V x)]
  {W : Y → Type*} [∀ y, AddCommGroup (W y)] [∀ y, Module R (W y)] [∀ y, TopologicalSpace (W y)]
  {U : Z → Type*} [∀ z, AddCommGroup (U z)] [∀ z, Module R (U z)] [∀ z, TopologicalSpace (U z)]
  {G : Type*} [AddCommGroup G] [Module R G] [TopologicalSpace G] {ι : Type*}

/-- Pullback of a family of continuous alternating forms along `f` and a fibrewise continuous
linear family `D x : V x →L[R] W (f x)`. -/
def cpullback (f : X → Y) (D : ∀ x, V x →L[R] W (f x)) (ω : ∀ y, W y [⋀^ι]→L[R] G) :
    ∀ x, V x [⋀^ι]→L[R] G :=
  fun x ↦ (ω (f x)).compContinuousLinearMap (D x)

theorem cpullback_apply (f : X → Y) (D : ∀ x, V x →L[R] W (f x)) (ω : ∀ y, W y [⋀^ι]→L[R] G)
    (x : X) (v : ι → V x) : cpullback f D ω x v = ω (f x) (fun i ↦ D x (v i)) := rfl

/-- The underlying alternating maps of `cpullback` are the algebraic `pullback`. -/
theorem toAlternatingMap_cpullback (f : X → Y) (D : ∀ x, V x →L[R] W (f x))
    (ω : ∀ y, W y [⋀^ι]→L[R] G) (x : X) :
    (cpullback f D ω x).toAlternatingMap =
      pullback f (fun x ↦ (D x : V x →ₗ[R] W (f x))) (fun y ↦ (ω y).toAlternatingMap) x := rfl

theorem cpullback_id (D : ∀ x, V x →L[R] V (id x)) (hD : ∀ x, D x = ContinuousLinearMap.id R (V x))
    (ω : ∀ x, V x [⋀^ι]→L[R] G) : cpullback id D ω = ω := by
  funext x
  apply ContinuousAlternatingMap.toAlternatingMap_injective
  rw [toAlternatingMap_cpullback]
  exact congrFun (pullback_id (R := R) _ (fun x ↦ by rw [hD]; rfl) _) x

theorem cpullback_comp_apply (f : X → Y) (g : Y → Z) (Df : ∀ x, V x →L[R] W (f x))
    (Dg : ∀ y, W y →L[R] U (g y)) (Dgf : ∀ x, V x →L[R] U ((g ∘ f) x))
    (ω : ∀ z, U z [⋀^ι]→L[R] G) (x : X) (h : Dgf x = (Dg (f x)).comp (Df x)) :
    cpullback (g ∘ f) Dgf ω x = cpullback f Df (cpullback g Dg ω) x := by
  apply ContinuousAlternatingMap.toAlternatingMap_injective
  rw [toAlternatingMap_cpullback]
  exact pullback_comp_apply f g (fun x ↦ (Df x : V x →ₗ[R] W (f x)))
    (fun y ↦ (Dg y : W y →ₗ[R] U (g y))) (fun x ↦ (Dgf x : V x →ₗ[R] U ((g ∘ f) x)))
    (fun z ↦ (ω z).toAlternatingMap) x (by simp only [h]; rfl)

/-- `(g ∘ f)^* = f^* ∘ g^*` for continuous forms, given the chain rule at every point. -/
theorem cpullback_comp (f : X → Y) (g : Y → Z) (Df : ∀ x, V x →L[R] W (f x))
    (Dg : ∀ y, W y →L[R] U (g y)) (Dgf : ∀ x, V x →L[R] U ((g ∘ f) x))
    (ω : ∀ z, U z [⋀^ι]→L[R] G) (h : ∀ x, Dgf x = (Dg (f x)).comp (Df x)) :
    cpullback (g ∘ f) Dgf ω = cpullback f Df (cpullback g Dg ω) :=
  funext fun x ↦ cpullback_comp_apply f g Df Dg Dgf ω x (h x)

section Linear

variable [IsTopologicalAddGroup G] [ContinuousConstSMul R G]

/-- Pullback of continuous forms as an `R`-linear map (additivity and homogeneity hold
fibrewise, by `ContinuousAlternatingMap.compContinuousLinearMapₗ`). -/
def cpullbackₗ (f : X → Y) (D : ∀ x, V x →L[R] W (f x)) :
    (∀ y, W y [⋀^ι]→L[R] G) →ₗ[R] (∀ x, V x [⋀^ι]→L[R] G) where
  toFun := cpullback f D
  map_add' ω₁ ω₂ := funext fun x ↦
    (ContinuousAlternatingMap.compContinuousLinearMapₗ (D x)).map_add (ω₁ (f x)) (ω₂ (f x))
  map_smul' c ω := funext fun x ↦
    (ContinuousAlternatingMap.compContinuousLinearMapₗ (D x)).map_smul c (ω (f x))

end Linear

variable [TopologicalSpace R] {E E' : Type*} [AddCommGroup E] [Module R E] [TopologicalSpace E]
  [AddCommGroup E'] [Module R E'] [TopologicalSpace E']

/-- Naturality of any continuous lift of the wedge: if `w` and `w'` are operations on continuous
alternating maps on `E` and on `E'` whose underlying alternating maps are `wedge`, then
`w (L^* a) (L^* b) = L^* (w' a b)`. -/
theorem cwedge_compContinuousLinearMap {m n : ℕ}
    (w : (E [⋀^Fin m]→L[R] R) → (E [⋀^Fin n]→L[R] G) → E [⋀^Fin (m + n)]→L[R] G)
    (hw : ∀ a b, (w a b).toAlternatingMap = wedge a.toAlternatingMap b.toAlternatingMap)
    (w' : (E' [⋀^Fin m]→L[R] R) → (E' [⋀^Fin n]→L[R] G) → E' [⋀^Fin (m + n)]→L[R] G)
    (hw' : ∀ a b, (w' a b).toAlternatingMap = wedge a.toAlternatingMap b.toAlternatingMap)
    (a : E' [⋀^Fin m]→L[R] R) (b : E' [⋀^Fin n]→L[R] G) (L : E →L[R] E') :
    w (a.compContinuousLinearMap L) (b.compContinuousLinearMap L) =
      (w' a b).compContinuousLinearMap L := by
  apply ContinuousAlternatingMap.toAlternatingMap_injective
  rw [hw]
  change _ = (w' a b).toAlternatingMap.compLinearMap (L : E →ₗ[R] E')
  rw [hw']
  exact wedge_compLinearMap a.toAlternatingMap b.toAlternatingMap (L : E →ₗ[R] E')

/-- **Pullback of continuous forms commutes with the wedge product**, for any fibrewise
continuous lifts `wV`, `wW` of `wedge`. -/
theorem cpullback_wedge {m n : ℕ}
    (wV : ∀ x, (V x [⋀^Fin m]→L[R] R) → (V x [⋀^Fin n]→L[R] G) → V x [⋀^Fin (m + n)]→L[R] G)
    (hV : ∀ x a b, (wV x a b).toAlternatingMap = wedge a.toAlternatingMap b.toAlternatingMap)
    (wW : ∀ y, (W y [⋀^Fin m]→L[R] R) → (W y [⋀^Fin n]→L[R] G) → W y [⋀^Fin (m + n)]→L[R] G)
    (hW : ∀ y a b, (wW y a b).toAlternatingMap = wedge a.toAlternatingMap b.toAlternatingMap)
    (f : X → Y) (D : ∀ x, V x →L[R] W (f x))
    (ω : ∀ y, W y [⋀^Fin m]→L[R] R) (η : ∀ y, W y [⋀^Fin n]→L[R] G) :
    cpullback f D (fun y ↦ wW y (ω y) (η y)) =
      fun x ↦ wV x (cpullback f D ω x) (cpullback f D η x) :=
  funext fun x ↦ (cwedge_compContinuousLinearMap (wV x) (hV x) (wW (f x)) (hW (f x))
    (ω (f x)) (η (f x)) (D x)).symm

end TopologicalModules

end QOU.Core.AlternatingFormPullback
