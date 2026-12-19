import Mathlib.Logic.Relation
import Mathlib.Order.Basic
import Mathlib.Tactic.Linarith

/-!
# Collisions between confined states: barriers, gaps and tunnelling

Owner's idea (2026-11-28): only the inputs and outputs of a normal-form
calculation need be confined; the steps in between may be unconfined, as in
tunnelling.  Confined states behave like local minima of an ILP or SDP, and a
collision may or may not supply the energy to cross the gap between two of them.

This file is the abstract layer.  Nothing here mentions the Hecke algebra, a
value of `q` or a measured number.  The data are

* a state space `S` with a symmetric move relation `Adj`,
* a height `h : S → ℕ` (in the probes: the crossing count of the word),
* a predicate `Confined : S → Prop` (in the corpus: `FrobeniusFeasible`,
  `QOU.Mass.GammaGammaFrobeniusSelection`),
* and the collision energy `E : ℕ`, a formal parameter.

`Reach L a b`: some path from `a` to `b` stays at height `≤ L`.  Interior states
are NOT required to be confined; that is the tunnelling reading.
`ReachConf L a b` is the stepwise reading, where every state on the path is
confined.  `Allowed E a b`: both endpoints are confined, and `a` reaches `b`
without climbing more than `E` above `h a`.

Results.
* `allowed_threshold`: an allowed transition never ends higher than `h a + E`.
* `allowed_mono`: more energy never forbids a transition.
* `allowedConf_imp_allowed`: tunnelling only helps; every stepwise transition is
  allowed.
* `allowed_iff_gap_le`: for a pair that is connected at all, the transition is
  allowed exactly when `E` covers the gap `gap a b`, the least sufficient energy.
* `reach_trans`, `reach_symm`: the sublevel relation is an equivalence on states
  of height `≤ L`, so the least common level of two states is an ultrametric
  (`saddle`-style disconnectivity graph).
* `allowed_iff_of_bottom` and `metastable_iff_global_min`: if every state has a
  path to one common state that never climbs above its own height (true for
  the crossing count, which falls when any power falls), then the barrier
  structure collapses: a transition is allowed exactly when `h b ≤ h a + E`, and
  the only confined state that is stable at zero energy is a global minimum.
  So free tunnelling through unconfined states, with the crossing count as the
  height, leaves no metastable confined states.  A nontrivial landscape needs
  unconfined states to cost height.
-/

namespace QOU.Optimization.CollisionBarrier

open Relation

variable {S : Type*} (Adj : S → S → Prop) (h : S → ℕ) (Confined : S → Prop)

/-- A move from `x` to `y` with both ends at height at most `L`. -/
def Within (L : ℕ) (x y : S) : Prop := Adj x y ∧ h x ≤ L ∧ h y ≤ L

/-- `a` reaches `b` without exceeding height `L`; interior states may be unconfined. -/
def Reach (L : ℕ) : S → S → Prop := ReflTransGen (Within Adj h L)

/-- `a` reaches `b` without exceeding height `L`, through confined states only. -/
def ReachConf (L : ℕ) : S → S → Prop :=
  ReflTransGen (fun x y => Within Adj h L x y ∧ Confined x ∧ Confined y)

/-- With collision energy `E`, the confined state `a` can turn into the confined
state `b`: some path climbs at most `E` above `h a`. -/
def Allowed (E : ℕ) (a b : S) : Prop :=
  Confined a ∧ Confined b ∧ Reach Adj h (h a + E) a b

/-- The stepwise variant: every state on the path is confined. -/
def AllowedConf (E : ℕ) (a b : S) : Prop :=
  Confined a ∧ Confined b ∧ ReachConf Adj h Confined (h a + E) a b

variable {Adj h Confined}

theorem reach_mono {L L' : ℕ} (hL : L ≤ L') {a b : S} (hab : Reach Adj h L a b) :
    Reach Adj h L' a b :=
  ReflTransGen.mono (fun _ _ ⟨hxy, hx, hy⟩ => ⟨hxy, hx.trans hL, hy.trans hL⟩) _ _ hab

theorem reach_trans {L : ℕ} {a b c : S} (hab : Reach Adj h L a b) (hbc : Reach Adj h L b c) :
    Reach Adj h L a c :=
  ReflTransGen.trans hab hbc

theorem reach_symm (hsymm : ∀ x y, Adj x y → Adj y x) {L : ℕ} {a b : S}
    (hab : Reach Adj h L a b) : Reach Adj h L b a :=
  haveI : Std.Symm (Within Adj h L) := ⟨fun _ _ ⟨hxy, hx, hy⟩ => ⟨hsymm _ _ hxy, hy, hx⟩⟩
  ReflTransGen.stdSymm.symm _ _ hab

/-- Every state reached at level `L` from a state of height `≤ L` has height `≤ L`. -/
theorem height_le_of_reach {L : ℕ} {a b : S} (ha : h a ≤ L) (hab : Reach Adj h L a b) :
    h b ≤ L := by
  induction hab with
  | refl => exact ha
  | tail _ hyz _ => exact hyz.2.2

/-- An allowed transition never ends more than `E` above its start. -/
theorem allowed_threshold {E : ℕ} {a b : S} (hab : Allowed Adj h Confined E a b) :
    h b ≤ h a + E :=
  height_le_of_reach (Nat.le_add_right _ _) hab.2.2

/-- More collision energy never forbids a transition. -/
theorem allowed_mono {E E' : ℕ} (hE : E ≤ E') {a b : S} (hab : Allowed Adj h Confined E a b) :
    Allowed Adj h Confined E' a b :=
  ⟨hab.1, hab.2.1, reach_mono (Nat.add_le_add_left hE _) hab.2.2⟩

/-- Tunnelling only helps: a stepwise-confined transition is allowed. -/
theorem allowedConf_imp_allowed {E : ℕ} {a b : S} (hab : AllowedConf Adj h Confined E a b) :
    Allowed Adj h Confined E a b :=
  ⟨hab.1, hab.2.1, ReflTransGen.mono (fun _ _ hxy => hxy.1) _ _ hab.2.2⟩

/-- Two transitions in a row at one ceiling compose: the ceilings form an ultrametric. -/
theorem reach_ultrametric {L M : ℕ} {a b c : S} (hab : Reach Adj h L a b)
    (hbc : Reach Adj h M b c) : Reach Adj h (max L M) a c :=
  reach_trans (reach_mono (le_max_left _ _) hab) (reach_mono (le_max_right _ _) hbc)

/-- **Detailed balance of gaps.** Run backwards, an allowed transition `a → b` is
allowed from `b` with energy `h a + E - h b`: the two directions share one ceiling,
so their gaps differ by exactly the height difference `h b - h a`. -/
theorem allowed_reverse (hsymm : ∀ x y, Adj x y → Adj y x) {E : ℕ} {a b : S}
    (hab : Allowed Adj h Confined E a b) : Allowed Adj h Confined (h a + E - h b) b a := by
  have hle := allowed_threshold hab
  refine ⟨hab.2.1, hab.1, ?_⟩
  have : h b + (h a + E - h b) = h a + E := by omega
  rw [this]
  exact reach_symm hsymm hab.2.2

section Gap

open Classical in
/-- The gap: the least collision energy that allows `a → b`, for a connected pair. -/
noncomputable def gap (a b : S) (hc : ∃ E, Allowed Adj h Confined E a b) : ℕ :=
  Nat.find hc

/-- **The transition is allowed exactly when the collision energy covers the gap.** -/
theorem allowed_iff_gap_le {a b : S} (hc : ∃ E, Allowed Adj h Confined E a b) (E : ℕ) :
    Allowed Adj h Confined E a b ↔ gap a b hc ≤ E := by
  classical
  constructor
  · intro hE; exact Nat.find_min' hc hE
  · intro hle; exact allowed_mono hle (Nat.find_spec hc)

/-- The gap is at least the height difference of the endpoints. -/
theorem height_diff_le_gap {a b : S} (hc : ∃ E, Allowed Adj h Confined E a b) :
    h b ≤ h a + gap a b hc :=
  allowed_threshold ((allowed_iff_gap_le hc _).2 le_rfl)

end Gap

section Bottom

/-- Every state has a path to `z` that never climbs above its own height. -/
def IsBottom (z : S) : Prop := ∀ x, Reach Adj h (h x) x z

/-- **Collapse.** With a bottom and symmetric moves, a transition between confined
states is allowed exactly when it does not end above `h a + E`: there are no
barriers, only the endpoint threshold. -/
theorem allowed_iff_of_bottom (hsymm : ∀ x y, Adj x y → Adj y x) {z : S}
    (hz : IsBottom (Adj := Adj) (h := h) z) {a b : S} (ha : Confined a) (hb : Confined b)
    (E : ℕ) : Allowed Adj h Confined E a b ↔ h b ≤ h a + E := by
  refine ⟨allowed_threshold, fun hle => ⟨ha, hb, ?_⟩⟩
  exact reach_trans (reach_mono (Nat.le_add_right _ _) (hz a))
    (reach_mono hle (reach_symm hsymm (hz b)))

/-- A confined state is metastable when no zero-energy transition lowers it. -/
def Metastable (a : S) : Prop :=
  Confined a ∧ ∀ b, Allowed Adj h Confined 0 a b → h a ≤ h b

/-- **No metastability under free tunnelling.** With a bottom, a confined state is
metastable exactly when it is a global minimum of the height among confined states. -/
theorem metastable_iff_global_min (hsymm : ∀ x y, Adj x y → Adj y x) {z : S}
    (hz : IsBottom (Adj := Adj) (h := h) z) {a : S} (ha : Confined a) :
    Metastable (Adj := Adj) (h := h) (Confined := Confined) a ↔
      ∀ b, Confined b → h a ≤ h b := by
  constructor
  · rintro ⟨-, hm⟩ b hb
    by_contra hlt
    push_neg at hlt
    have : Allowed Adj h Confined 0 a b :=
      (allowed_iff_of_bottom hsymm hz ha hb 0).2 (by omega)
    exact absurd (hm b this) (by omega)
  · intro hmin
    exact ⟨ha, fun b hab => hmin b hab.2.1⟩

end Bottom

end QOU.Optimization.CollisionBarrier
