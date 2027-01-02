import Mathlib

/-!
# The exceptional-divisor localisation property is independent of its data

`QOU.vertex_is_exceptional_divisor D Φ` (main, `vertex-is-exceptional-divisor.lean`) asks that the
action keep divisor states on the divisor and fix the base projection. Over the same kind of data it
holds for one action and fails for another, so it is a property to be imposed, not a consequence of
the carriers: the identity satisfies it, and on `Bool` with every state on the divisor and the
identity projection, negation violates it.
-/

namespace QOU.Audit.VertexDivisor

/-- Local copy of the two clauses, on a state type `V`, a predicate and a projection. -/
def Localised {V A : Type*} (onDiv : V → Prop) (toBase : V → A) (act : V → V) : Prop :=
  (∀ v, onDiv v → onDiv (act v)) ∧ (∀ v, toBase (act v) = toBase v)

theorem identity_localised {V A : Type*} (onDiv : V → Prop) (toBase : V → A) :
    Localised onDiv toBase id :=
  ⟨fun _ h => h, fun _ => rfl⟩

theorem negation_not_localised : ¬ Localised (fun _ : Bool => True) id not := by
  rintro ⟨-, h⟩
  exact absurd (h true) (by decide)

end QOU.Audit.VertexDivisor
