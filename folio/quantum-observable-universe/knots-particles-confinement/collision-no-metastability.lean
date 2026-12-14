/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import ToricConicOpt.CollisionBarrier
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Content-Block Formalisation: `prop:collision-no-metastability`

From `ToricConicOpt.CollisionBarrier`: if some state `z` is a bottom (every state reaches `z`
without rising above its own height) and moves are symmetric, then (i) a collision transition
between confined `a, b` at energy `E` exists iff `h b ≤ h a + E` (`allowed_iff_of_bottom`), and
(ii) a confined state is metastable iff it has the least height among confined states
(`metastable_iff_global_min`); and the gap of a connected pair is the truncated height
difference `h b - h a` (`gap_eq_of_bottom`, new here). Contrapositive (iii): a metastable confined state above a lower
confined state rules out every bottom.

The crossing-count instance (new here). States are power vectors `x : ι → ℤ` (the powers of a
fixed sequence of braid generators), the height is the crossing count `∑ᵢ |xᵢ|`, and a move
changes one power by one. Moving one nonzero power one step toward zero lowers the count by one,
so the all-zero vector is a bottom (`crossCount_isBottom`), and (i), (ii) hold in this model for
every choice of confined states.
-/

set_option autoImplicit false

namespace QOU.Confinement

open QOU.Optimization.CollisionBarrier

section CrossingCount

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The crossing count `∑ᵢ |xᵢ|` of a power vector. -/
def crossCount (x : ι → ℤ) : ℕ := ∑ i, (x i).natAbs

/-- A move changes exactly one power by one. -/
def powAdj (x y : ι → ℤ) : Prop :=
  ∃ j, (y j = x j + 1 ∨ y j = x j - 1) ∧ ∀ i, i ≠ j → y i = x i

omit [Fintype ι] [DecidableEq ι] in
theorem powAdj_symm (x y : ι → ℤ) (hxy : powAdj x y) : powAdj y x := by
  obtain ⟨j, hj, hi⟩ := hxy
  exact ⟨j, by omega, fun i hij => (hi i hij).symm⟩

/-- Changing one power: the count changes only in that coordinate. -/
theorem crossCount_update (x : ι → ℤ) (j : ι) (v : ℤ) :
    crossCount (Function.update x j v) + (x j).natAbs = crossCount x + v.natAbs := by
  unfold crossCount
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ j),
    ← Finset.add_sum_erase _ (fun i => (x i).natAbs) (Finset.mem_univ j)]
  have hrest : ∑ i ∈ Finset.univ.erase j, (Function.update x j v i).natAbs =
      ∑ i ∈ Finset.univ.erase j, (x i).natAbs :=
    Finset.sum_congr rfl fun i hi => by
      rw [Function.update_of_ne (Finset.ne_of_mem_erase hi)]
  rw [hrest, Function.update_self]
  omega

/-- **The crossing count admits a bottom.** Every power vector reaches the zero vector by moves
that never raise the crossing count above its starting value. -/
theorem crossCount_isBottom :
    IsBottom (Adj := powAdj (ι := ι)) (h := crossCount) (0 : ι → ℤ) := by
  intro x
  induction hn : crossCount x using Nat.strong_induction_on generalizing x with
  | _ n ih =>
    by_cases hx : x = 0
    · subst hx; exact Relation.ReflTransGen.refl
    obtain ⟨j, hj⟩ := Function.ne_iff.mp hx
    have hj' : x j ≠ 0 := hj
    obtain ⟨v, hv1, hv2⟩ : ∃ v : ℤ, (v = x j + 1 ∨ v = x j - 1) ∧ v.natAbs + 1 = (x j).natAbs := by
      by_cases hpos : 0 < x j
      · exact ⟨x j - 1, Or.inr rfl, by omega⟩
      · exact ⟨x j + 1, Or.inl rfl, by omega⟩
    have hcount : crossCount (Function.update x j v) + 1 = crossCount x := by
      have := crossCount_update x j v; omega
    have hadj : powAdj x (Function.update x j v) := by
      refine ⟨j, ?_, fun i hij => Function.update_of_ne hij v x⟩
      rw [Function.update_self]; exact hv1
    have hstep : Within (powAdj (ι := ι)) crossCount (crossCount x) x (Function.update x j v) :=
      ⟨hadj, le_rfl, by omega⟩
    have hrest := ih (crossCount (Function.update x j v)) (by omega) (Function.update x j v) rfl
    rw [← hn]
    exact Relation.ReflTransGen.head hstep (reach_mono (by omega) hrest)

end CrossingCount

/-- **The gap under a bottom.** With symmetric moves and a bottom, the gap of a connected pair is
the truncated height difference `h b - h a` (zero when `b` is not higher than `a`): the
transition is allowed at `E` exactly when `h b ≤ h a + E`, and the least such `E` is `h b - h a`. -/
theorem gap_eq_of_bottom {S : Type*} {Adj : S → S → Prop} {h : S → ℕ} {Confined : S → Prop}
    (hsymm : ∀ x y, Adj x y → Adj y x) {z : S} (hz : IsBottom (Adj := Adj) (h := h) z)
    {a b : S} (hc : ∃ E, Allowed Adj h Confined E a b) :
    gap a b hc = h b - h a := by
  obtain ⟨E₀, hE₀⟩ := hc
  have hlow := height_diff_le_gap ⟨E₀, hE₀⟩
  have hup : gap a b ⟨E₀, hE₀⟩ ≤ h b - h a :=
    (allowed_iff_gap_le ⟨E₀, hE₀⟩ _).1
      ((allowed_iff_of_bottom hsymm hz hE₀.1 hE₀.2.1 _).2 (by omega))
  omega

/-- **`prop:collision-no-metastability`.** (i), the gap formula and (ii) under any bottom; (iii) their
contrapositive; (iv) the crossing-count instance, where the zero power vector is a bottom, so
(i) and (ii) hold for every choice of confined states. -/
theorem collision_no_metastability :
    (∀ {S : Type*} {Adj : S → S → Prop} {h : S → ℕ} {Confined : S → Prop}
       (_hsymm : ∀ x y, Adj x y → Adj y x) {z : S} (_hz : IsBottom (Adj := Adj) (h := h) z),
      (∀ {a b : S}, Confined a → Confined b → ∀ E : ℕ,
        (Allowed Adj h Confined E a b ↔ h b ≤ h a + E)) ∧
      (∀ {a b : S} (hc : ∃ E, Allowed Adj h Confined E a b), gap a b hc = h b - h a) ∧
      (∀ {a : S}, Confined a →
        (Metastable (Adj := Adj) (h := h) (Confined := Confined) a ↔
          ∀ b, Confined b → h a ≤ h b))) ∧
    -- (iii) a metastable confined state above a lower confined state: no bottom
    (∀ {S : Type*} {Adj : S → S → Prop} {h : S → ℕ} {Confined : S → Prop}
       (_hsymm : ∀ x y, Adj x y → Adj y x) {a b : S},
      Metastable (Adj := Adj) (h := h) (Confined := Confined) a → Confined b → h b < h a →
        ∀ z, ¬ IsBottom (Adj := Adj) (h := h) z) ∧
    -- (iv) crossing count on power vectors, moves changing one power by one
    (∀ {ι : Type*} [Fintype ι] [DecidableEq ι] (Confined : (ι → ℤ) → Prop),
      IsBottom (Adj := powAdj (ι := ι)) (h := crossCount) (0 : ι → ℤ) ∧
      (∀ {a b : ι → ℤ}, Confined a → Confined b → ∀ E : ℕ,
        (Allowed powAdj crossCount Confined E a b ↔ crossCount b ≤ crossCount a + E)) ∧
      (∀ {a b : ι → ℤ} (hc : ∃ E, Allowed powAdj crossCount Confined E a b),
        gap a b hc = crossCount b - crossCount a) ∧
      (∀ {a : ι → ℤ}, Confined a →
        (Metastable (Adj := powAdj) (h := crossCount) (Confined := Confined) a ↔
          ∀ b, Confined b → crossCount a ≤ crossCount b))) := by
  refine ⟨fun {S Adj h Confined} hsymm {z} hz => ⟨fun ha hb E => allowed_iff_of_bottom hsymm hz ha hb E,
    fun hc => gap_eq_of_bottom hsymm hz hc,
    fun ha => metastable_iff_global_min hsymm hz ha⟩, ?_, ?_⟩
  · intro S Adj h Confined hsymm a b hm hb hlt z hz
    have := (metastable_iff_global_min hsymm hz hm.1).1 hm b hb
    omega
  · intro ι _ _ Confined
    have hz := crossCount_isBottom (ι := ι)
    exact ⟨hz, fun ha hb E => allowed_iff_of_bottom powAdj_symm hz ha hb E,
      fun hc => gap_eq_of_bottom powAdj_symm hz hc,
      fun ha => metastable_iff_global_min powAdj_symm hz ha⟩

end QOU.Confinement
