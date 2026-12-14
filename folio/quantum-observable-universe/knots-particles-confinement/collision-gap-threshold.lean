/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Data.Nat.Lattice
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
5. `reach_ultrametric`: joining below `L` then below `M` joins below `max L M`; the least
   joining ceiling `joinHt` (new here) is `0` on the diagonal, at least `max (h a) (h b)` off it,
   symmetric for symmetric moves, and satisfies the strong triangle inequality.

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

/-! ### Item 5: the least joining ceiling

`joinHt a b` is the least ceiling `L` such that `a` and `b` are joined by a path of moves
through states of height `≤ L`, for a pair joined at some ceiling. The empty path joins `a` to
itself at every ceiling, so `joinHt a a = 0`; a nonempty path from `a` to `b ≠ a` passes through
both endpoints, so then `joinHt a b ≥ max (h a) (h b)`. -/

/-- The least ceiling at which `a` and `b` are joined (the infimum of the nonempty set of
joining ceilings; `hc` records that the set is nonempty). -/
noncomputable def joinHt (a b : S) (_hc : ∃ L, Reach Adj h L a b) : ℕ :=
  sInf {L | Reach Adj h L a b}

theorem reach_joinHt {a b : S} (hc : ∃ L, Reach Adj h L a b) :
    Reach Adj h (joinHt (Adj := Adj) (h := h) a b hc) a b :=
  Nat.sInf_mem hc

theorem joinHt_le {a b : S} (hc : ∃ L, Reach Adj h L a b) {L : ℕ} (hL : Reach Adj h L a b) :
    joinHt (Adj := Adj) (h := h) a b hc ≤ L :=
  Nat.sInf_le hL

/-- `a` and `b` are joined at ceiling `L` exactly when `L ≥ joinHt a b`. -/
theorem reach_iff_joinHt_le {a b : S} (hc : ∃ L, Reach Adj h L a b) (L : ℕ) :
    Reach Adj h L a b ↔ joinHt (Adj := Adj) (h := h) a b hc ≤ L :=
  ⟨joinHt_le hc, fun hle => reach_mono hle (reach_joinHt hc)⟩

theorem joinHt_self (a : S) (hc : ∃ L, Reach Adj h L a a) :
    joinHt (Adj := Adj) (h := h) a a hc = 0 :=
  Nat.le_zero.mp (joinHt_le hc Relation.ReflTransGen.refl)

/-- Strong triangle inequality. -/
theorem joinHt_le_max {a b c : S} (hab : ∃ L, Reach Adj h L a b)
    (hbc : ∃ L, Reach Adj h L b c) (hac : ∃ L, Reach Adj h L a c) :
    joinHt (Adj := Adj) (h := h) a c hac ≤
      max (joinHt (Adj := Adj) (h := h) a b hab) (joinHt (Adj := Adj) (h := h) b c hbc) :=
  joinHt_le hac (reach_ultrametric (reach_joinHt hab) (reach_joinHt hbc))

/-- Symmetry, for symmetric moves. -/
theorem joinHt_symm (hsymm : ∀ x y, Adj x y → Adj y x) {a b : S}
    (hab : ∃ L, Reach Adj h L a b) (hba : ∃ L, Reach Adj h L b a) :
    joinHt (Adj := Adj) (h := h) b a hba = joinHt (Adj := Adj) (h := h) a b hab :=
  le_antisymm (joinHt_le hba (reach_symm hsymm (reach_joinHt hab)))
    (joinHt_le hab (reach_symm hsymm (reach_joinHt hba)))

/-- A path between two distinct states passes through both, so it climbs at least to the
higher of the two. -/
theorem max_le_of_reach_ne {L : ℕ} {a b : S} (hab : Reach Adj h L a b) (hne : a ≠ b) :
    max (h a) (h b) ≤ L := by
  induction hab using Relation.ReflTransGen.head_induction_on with
  | refl => exact absurd rfl hne
  | head hxy hyb _ =>
      rcases hxy with ⟨_, hx, hy⟩
      exact max_le hx (height_le_of_reach hy hyb)

theorem max_le_joinHt {a b : S} (hc : ∃ L, Reach Adj h L a b) (hne : a ≠ b) :
    max (h a) (h b) ≤ joinHt (Adj := Adj) (h := h) a b hc :=
  max_le_of_reach_ne (reach_joinHt hc) hne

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
    -- (5) joining ceilings compose by `max`
    (∀ {S : Type*} {Adj : S → S → Prop} {h : S → ℕ} {L M : ℕ} {a b c : S},
      Reach Adj h L a b → Reach Adj h M b c → Reach Adj h (max L M) a c) ∧
    -- (5) the least joining ceiling: threshold, `0` on the diagonal, at least the higher
    -- endpoint off it, symmetric for symmetric moves, strong triangle inequality
    (∀ {S : Type*} {Adj : S → S → Prop} {h : S → ℕ},
      (∀ {a b : S} (hc : ∃ L, Reach Adj h L a b) (L : ℕ),
        Reach Adj h L a b ↔ joinHt (Adj := Adj) (h := h) a b hc ≤ L) ∧
      (∀ (a : S) (hc : ∃ L, Reach Adj h L a a), joinHt (Adj := Adj) (h := h) a a hc = 0) ∧
      (∀ {a b : S} (hc : ∃ L, Reach Adj h L a b), a ≠ b →
        max (h a) (h b) ≤ joinHt (Adj := Adj) (h := h) a b hc) ∧
      ((∀ x y, Adj x y → Adj y x) → ∀ {a b : S} (hab : ∃ L, Reach Adj h L a b)
        (hba : ∃ L, Reach Adj h L b a),
        joinHt (Adj := Adj) (h := h) b a hba = joinHt (Adj := Adj) (h := h) a b hab) ∧
      (∀ {a b c : S} (hab : ∃ L, Reach Adj h L a b) (hbc : ∃ L, Reach Adj h L b c)
        (hac : ∃ L, Reach Adj h L a c),
        joinHt (Adj := Adj) (h := h) a c hac ≤
          max (joinHt (Adj := Adj) (h := h) a b hab) (joinHt (Adj := Adj) (h := h) b c hbc))) := by
  refine ⟨fun hc E => allowed_iff_gap_le hc E, fun hab => allowed_threshold hab, ?_, ?_,
    fun hab hbc => reach_ultrametric hab hbc,
    fun {S Adj h} => ⟨fun hc L => reach_iff_joinHt_le hc L, fun a hc => joinHt_self a hc,
      fun hc hne => max_le_joinHt hc hne, fun hsymm _ _ hab hba => joinHt_symm hsymm hab hba,
      fun hab hbc hac => joinHt_le_max hab hbc hac⟩⟩
  · intro S Adj h Confined a b E hconf
    have hal := allowedConf_imp_allowed hconf
    exact ⟨⟨E, hal⟩, (allowed_iff_gap_le ⟨E, hal⟩ E).1 hal⟩
  · intro S Adj h Confined hsymm a b hab
    exact ⟨connected_reverse hsymm hab, gap_reverse hsymm hab _⟩

end QOU.Confinement
