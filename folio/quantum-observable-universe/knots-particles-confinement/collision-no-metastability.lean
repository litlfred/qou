/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import ToricConicOpt.CollisionBarrier

/-!
# Content-Block Formalisation: `prop:collision-no-metastability`

Both sentences of the proposition, from `ToricConicOpt.CollisionBarrier`: if some state `z` is a
bottom (every state reaches `z` without rising above its own height) and moves are symmetric,
then (i) a collision transition between confined `a, b` at energy `E` exists iff
`h b ≤ h a + E` (`allowed_iff_of_bottom`), and (ii) a confined state is metastable iff it has
the least height among confined states (`metastable_iff_global_min`).

The second paragraph of the statement (the crossing count is a bottom-admitting height) is an
instance of the hypothesis, not part of this theorem.
-/

set_option autoImplicit false

namespace QOU.Confinement

open QOU.Optimization.CollisionBarrier

/-- **`prop:collision-no-metastability`.** -/
theorem collision_no_metastability {S : Type*} {Adj : S → S → Prop} {h : S → ℕ}
    {Confined : S → Prop} (hsymm : ∀ x y, Adj x y → Adj y x) {z : S}
    (hz : IsBottom (Adj := Adj) (h := h) z) :
    (∀ {a b : S}, Confined a → Confined b → ∀ E : ℕ,
      (Allowed Adj h Confined E a b ↔ h b ≤ h a + E)) ∧
    (∀ {a : S}, Confined a →
      (Metastable (Adj := Adj) (h := h) (Confined := Confined) a ↔
        ∀ b, Confined b → h a ≤ h b)) :=
  ⟨fun ha hb E => allowed_iff_of_bottom hsymm hz ha hb E,
    fun ha => metastable_iff_global_min hsymm hz ha⟩

end QOU.Confinement
