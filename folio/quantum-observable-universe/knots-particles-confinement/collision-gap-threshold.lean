/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import ToricConicOpt.CollisionBarrier
import Mathlib.Tactic.Linarith

/-!
# Content-Block Formalisation: `prop:collision-gap-threshold`

All five items of the proposition, over the abstract collision landscape of
`ToricConicOpt.CollisionBarrier` (a state space with a symmetric move relation, a height
`h : S → ℕ`, a confinement predicate and a formal collision energy `E : ℕ`):

1. `allowed_iff_gap_le`: a transition at energy `E` exists iff `gap a b ≤ E`;
2. `allowed_threshold`: every such transition ends at height `≤ h a + E`;
3. `allowedConf_imp_allowed`: a stepwise-confined transition is a collision transition, so
   `gap a b ≤` the least stepwise-confined energy;
4. `gap_reverse` (new here): with symmetric moves, `gap b a = gap a b - (h b - h a)` in `ℤ`;
5. `reach_ultrametric`: joining below `L` then below `M` joins below `max L M`.

No value of `q`, no measured number.
-/

set_option autoImplicit false

namespace QOU.Confinement

open QOU.Optimization.CollisionBarrier

section

variable {S : Type*} {Adj : S → S → Prop} {h : S → ℕ} {Confined : S → Prop}

/-- With symmetric moves, a pair connected one way is connected the other way. -/
theorem connected_reverse (hsymm : ∀ x y, Adj x y → Adj y x) {a b : S}
    (hc : ∃ E, Allowed Adj h Confined E a b) : ∃ E, Allowed Adj h Confined E b a :=
  ⟨_, allowed_reverse hsymm hc.choose_spec⟩

/-- **Detailed balance of gaps (item 4).** With symmetric moves the two directions share one
ceiling, so `gap b a = gap a b - (h b - h a)` in `ℤ`. -/
theorem gap_reverse (hsymm : ∀ x y, Adj x y → Adj y x) {a b : S}
    (hab : ∃ E, Allowed Adj h Confined E a b) (hba : ∃ E, Allowed Adj h Confined E b a) :
    (gap b a hba : ℤ) = gap a b hab - ((h b : ℤ) - h a) := by
  have f1 := (allowed_iff_gap_le hab _).2 le_rfl
  have f2 := (allowed_iff_gap_le hba _).2 le_rfl
  have i1 := (allowed_iff_gap_le hba _).1 (allowed_reverse hsymm f1)
  have i2 := (allowed_iff_gap_le hab _).1 (allowed_reverse hsymm f2)
  have t1 := allowed_threshold f1
  have t2 := allowed_threshold f2
  omega

end

/-- **`prop:collision-gap-threshold`, items 1–5.** -/
theorem collision_gap_threshold :
    -- (1) threshold: allowed at `E` iff the gap is at most `E`
    (∀ {S : Type*} {Adj : S → S → Prop} {h : S → ℕ} {Confined : S → Prop} {a b : S}
       (hc : ∃ E, Allowed Adj h Confined E a b) (E : ℕ),
      Allowed Adj h Confined E a b ↔ gap a b hc ≤ E) ∧
    -- (2) every allowed transition ends low enough
    (∀ {S : Type*} {Adj : S → S → Prop} {h : S → ℕ} {Confined : S → Prop} {a b : S} {E : ℕ},
      Allowed Adj h Confined E a b → h b ≤ h a + E) ∧
    -- (3) stepwise-confined transitions are collision transitions; tunnelling only lowers gaps
    (∀ {S : Type*} {Adj : S → S → Prop} {h : S → ℕ} {Confined : S → Prop} {a b : S} {E : ℕ},
      AllowedConf Adj h Confined E a b →
        ∃ hc : ∃ E', Allowed Adj h Confined E' a b, gap a b hc ≤ E) ∧
    -- (4) detailed balance of gaps, symmetric moves
    (∀ {S : Type*} {Adj : S → S → Prop} {h : S → ℕ} {Confined : S → Prop}
       (_hsymm : ∀ x y, Adj x y → Adj y x) {a b : S}
       (hab : ∃ E, Allowed Adj h Confined E a b),
      ∃ hba : ∃ E, Allowed Adj h Confined E b a,
        (gap b a hba : ℤ) = gap a b hab - ((h b : ℤ) - h a)) ∧
    -- (5) ultrametric: least joining heights compose by `max`
    (∀ {S : Type*} {Adj : S → S → Prop} {h : S → ℕ} {L M : ℕ} {a b c : S},
      Reach Adj h L a b → Reach Adj h M b c → Reach Adj h (max L M) a c) := by
  refine ⟨fun hc E => allowed_iff_gap_le hc E, fun hab => allowed_threshold hab, ?_, ?_,
    fun hab hbc => reach_ultrametric hab hbc⟩
  · intro S Adj h Confined a b E hconf
    have hal := allowedConf_imp_allowed hconf
    exact ⟨⟨E, hal⟩, (allowed_iff_gap_le ⟨E, hal⟩ E).1 hal⟩
  · intro S Adj h Confined hsymm a b hab
    exact ⟨connected_reverse hsymm hab, gap_reverse hsymm hab _⟩

end QOU.Confinement
