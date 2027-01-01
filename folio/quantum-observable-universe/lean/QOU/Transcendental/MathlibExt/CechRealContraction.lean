/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Core.Cech.Contraction
import QOU.Core.Cech.ExtendZero
import MathlibExt.CechChernClass
import Mathlib.Topology.PartitionOfUnity

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A partition of unity contracts the Čech complex of continuous real functions

For a partition of unity `r` subordinate to a cover `U`, the sum `∑ᵢ rᵢ · fᵢ` glues functions
`fᵢ` on `T ∩ Uᵢ` into one function on `T`. This is the `Contraction` of `QOU.Core.Cech.Contraction`
for the presheaf `C(-, ℝ)`, i.e. the statement that `C(-, ℝ)` is a fine sheaf.

Archimedean step: T3 continuous_bump_mul

No `sorry`, no axiom, no empirical input (bean qou-tx5g).
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace Function

namespace CentralExtension.Cech

variable {X : Type} [TopologicalSpace X] {I : Type} {U : I → Opens X}

/-- Extension by zero of a real function on `T ∩ V`. -/
noncomputable def realExtend {T V : Opens X} (f : C((T ⊓ V : Opens X), Multiplicative ℝ)) :
    T → ℝ :=
  extendZero fun y => Multiplicative.toAdd (f y)

/-- A bump function supported in `V` times a function on `T ∩ V` is continuous on `T`. -/
theorem continuous_bump_mul (T V : Opens X) (r : C(X, ℝ)) (hr : tsupport r ⊆ V)
    (f : C((T ⊓ V : Opens X), Multiplicative ℝ)) :
    Continuous fun x : T => r x.1 * realExtend f x := by
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hx : x.1 ∈ V
  · have hO : IsOpen {y : T | y.1 ∈ V} := V.2.preimage continuous_subtype_val
    refine ContinuousOn.continuousAt (s := {y : T | y.1 ∈ V}) ?_ (hO.mem_nhds hx)
    rw [continuousOn_iff_continuous_restrict]
    have e : ({y : T | y.1 ∈ V}).domRestrict (fun x : T => r x.1 * realExtend f x) =
        fun y => r y.1.1 * Multiplicative.toAdd (f ⟨y.1.1, y.1.2, y.2⟩) := by
      funext y
      have hy : y.1.1 ∈ V := y.2
      simp only [Set.domRestrict_apply, realExtend, extendZero_of_mem _ _ hy]
    rw [e]
    exact (r.continuous.comp (continuous_subtype_val.comp continuous_subtype_val)).mul
      (continuous_toAdd.comp (f.continuous.comp (Continuous.subtype_mk
        (continuous_subtype_val.comp continuous_subtype_val) _)))
  · have h0 : ∀ᶠ y : T in nhds x, r y.1 = 0 :=
      continuous_subtype_val.continuousAt.eventually
        (notMem_tsupport_iff_eventuallyEq.1 fun h => hx (hr h))
    refine ContinuousAt.congr (f := fun _ => (0 : ℝ)) continuousAt_const ?_
    filter_upwards [h0] with y hy
    rw [hy, zero_mul]

/-- **Continuous real functions are fine**: a partition of unity subordinate to `U` contracts the
Čech complex of `C(-, ℝ)`. -/
noncomputable def realContraction (r : PartitionOfUnity I X Set.univ)
    (hr : r.IsSubordinate fun i => (U i : Set X)) :
    Contraction (contPresheaf X (Multiplicative ℝ)) U where
  P T f := (⟨fun x => Multiplicative.ofAdd (∑ᶠ i, r i x.1 * realExtend (f i) x),
    continuous_ofAdd.comp (continuous_finsum
      (fun i => continuous_bump_mul T (U i) (r i) (hr i) (f i))
      ((r.locallyFinite.preimage_continuous continuous_subtype_val).subset fun i x hx =>
        left_ne_zero_of_mul hx))⟩ : C(T, Multiplicative ℝ))
  map_mul T f g := by
    refine ContinuousMap.ext fun x => ?_
    change Multiplicative.ofAdd (∑ᶠ i, r i x.1 * realExtend (f i * g i) x) =
      Multiplicative.ofAdd (∑ᶠ i, r i x.1 * realExtend (f i) x) *
        Multiplicative.ofAdd (∑ᶠ i, r i x.1 * realExtend (g i) x)
    have hfin : ∀ F : I → ℝ, (support fun i => r i x.1 * F i).Finite := fun F =>
      (r.locallyFinite.point_finite x.1).subset fun i hi => left_ne_zero_of_mul hi
    rw [← ofAdd_add, ← finsum_add_distrib (hfin _) (hfin _)]
    refine congrArg _ (finsum_congr fun i => ?_)
    rw [← mul_add]
    congr 1
    by_cases h : x.1 ∈ U i
    · simp only [realExtend, extendZero_of_mem _ _ h]; rfl
    · simp only [realExtend, extendZero_of_notMem _ _ h, add_zero]
  naturality φ f := by
    refine ContinuousMap.ext fun x => congrArg (Multiplicative.ofAdd (α := ℝ)) ?_
    refine finsum_congr (M := ℝ) fun i => ?_
    exact congrArg (r i x.1 * ·) (extendZero_restrict (leOfHom φ) _ x)
  restrict T a := by
    refine ContinuousMap.ext fun x => ?_
    change Multiplicative.ofAdd _ = _
    rw [finsum_congr (g := fun i => r i x.1 * Multiplicative.toAdd (sec a x)) fun i => ?_,
      ← finsum_mul' _ _ (r.locallyFinite.point_finite x.1), r.sum_eq_one (Set.mem_univ _), one_mul]
    · rfl
    · by_cases h : x.1 ∈ U i
      · rw [realExtend, extendZero_of_mem _ _ h]; rfl
      · dsimp only
        rw [image_eq_zero_of_notMem_tsupport fun h' => h (hr i h'), zero_mul, zero_mul]

end CentralExtension.Cech
