/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Topology.Sets.Opens
import Mathlib.Logic.Function.Basic

/-!
# Extension by zero from `T ∩ V` to `T`

`extendZero f` extends a function on `T ∩ V` to `T` by `0` off `V`. It is the common first step of
the partition-of-unity contractions of the Čech complex, for continuous and for smooth functions.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

universe u v

open TopologicalSpace

namespace CentralExtension.Cech

variable {X : Type u} [TopologicalSpace X] {β : Type v} [Zero β] {T V : Opens X}

/-- Extension by zero of a function on `T ∩ V`. -/
noncomputable def extendZero (f : (T ⊓ V : Opens X) → β) : T → β :=
  Function.extend (fun y : (T ⊓ V : Opens X) => (⟨y.1, y.2.1⟩ : T)) f 0

theorem extendZero_of_mem (f : (T ⊓ V : Opens X) → β) (x : T) (h : x.1 ∈ V) :
    extendZero f x = f ⟨x.1, x.2, h⟩ :=
  Function.Injective.extend_apply (f := fun y : (T ⊓ V : Opens X) => (⟨y.1, y.2.1⟩ : T))
    (fun _ _ e => Subtype.ext (congrArg (fun z : T => z.1) e)) f 0 ⟨x.1, x.2, h⟩

theorem extendZero_of_notMem (f : (T ⊓ V : Opens X) → β) (x : T) (h : x.1 ∉ V) :
    extendZero f x = 0 := by
  refine Function.extend_apply' _ _ _ ?_
  rintro ⟨y, rfl⟩
  exact h y.2.2

/-- Extension by zero commutes with restriction to a smaller open set. -/
theorem extendZero_restrict {S : Opens X} (hS : S ≤ T) (f : (T ⊓ V : Opens X) → β) (x : S) :
    extendZero f ⟨x.1, hS x.2⟩ =
      extendZero (fun y : (S ⊓ V : Opens X) => f ⟨y.1, hS y.2.1, y.2.2⟩) x := by
  by_cases h : x.1 ∈ V
  · exact (extendZero_of_mem f ⟨x.1, hS x.2⟩ h).trans
      (extendZero_of_mem (fun y : (S ⊓ V : Opens X) => f ⟨y.1, hS y.2.1, y.2.2⟩) x h).symm
  · exact (extendZero_of_notMem f ⟨x.1, hS x.2⟩ h).trans
      (extendZero_of_notMem (fun y : (S ⊓ V : Opens X) => f ⟨y.1, hS y.2.1, y.2.2⟩) x h).symm

end CentralExtension.Cech
