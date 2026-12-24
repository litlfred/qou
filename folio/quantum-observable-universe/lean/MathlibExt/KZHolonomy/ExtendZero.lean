import Mathlib.Logic.Function.Basic
import Mathlib.Data.Set.Operations
import Mathlib.Algebra.Notation.Pi.Defs

/-! # Extension of a function on a set by zero -/

set_option autoImplicit false

namespace KZHolonomy.General

variable {X A : Type*} [Zero A] {s : Set X}

/-- The function on `s` extended by `0`. -/
noncomputable def extendZero (f : s → A) : X → A := Function.extend Subtype.val f 0

theorem extendZero_apply (f : s → A) {z : X} (hz : z ∈ s) : extendZero f z = f ⟨z, hz⟩ :=
  Subtype.val_injective.extend_apply f 0 ⟨z, hz⟩

end KZHolonomy.General
