import QOU.Core.TwoBridgeDiagram
import QOU.Transcendental.SimplexGluing.HalfTwists

/-!
# SimplexGluing: a half twist of the pillowcase draws a crossing of a 2-bridge diagram

The three columns of a 2-bridge diagram stand over the corners `(1, 0)`, `(1, 1)`, `(0, 1)` of the pillowcase, and a
fourth strand over `(0, 0)` closes the diagram (`strandCorner`). The pillowcase has a front and a back, two copies of
the unit square; the sign of the second coordinate of `capChart`, which is `sin (π x) sin (π y)`, tells them apart.
The drawing is the projection to the boundary of the square.

* `half_twist_crossing`: during the half twist of the letter `b`, the columns that the crossing does not meet stay,
  and the other two change places. The strand that starts in the column `q` passes over the front if the half-edge of
  the crossing at the top of this column belongs to the over-strand of `Word.diagram`, and over the back otherwise.

Archimedean step: T3 `half_twist_crossing`
-/

set_option autoImplicit false

open Set Topology Real

namespace QOU.Core.OctahedralGluing

open QOU.Core.SimplexGluing

namespace Word

/-- **The corners under the four strands**: the three columns, and the strand that closes the diagram. -/
def strandCorner : Option (Fin 3) → Pillowcase ℝ
  | none => Pillowcase.mk (0, 0)
  | some q => Pillowcase.mk (![(1, 0), (1, 1), (0, 1)] q)

/-- The other column of a crossing. -/
def otherColumn (b : Bool) (q : Fin 3) : Fin 3 := if q = 1 then (if b then 2 else 0) else 1

/-- **A half twist draws a crossing.** -/
theorem half_twist_crossing {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ} (hΨ : HalfTwists Ψ) (b : Bool) :
    (∀ t, Ψ b t (strandCorner none) = strandCorner none) ∧
      (∀ q, meets b q = false → ∀ t, Ψ b t (strandCorner (some q)) = strandCorner (some q)) ∧
        ∀ q, meets b q = true →
          Ψ b 0 (strandCorner (some q)) = strandCorner (some q) ∧
            Ψ b 1 (strandCorner (some q)) = strandCorner (some (otherColumn b q)) ∧
              ∀ t, 0 < t → t < 1 →
                ((half b true q).val % 2 = 1 → 0 < (capChart (Ψ b t (strandCorner (some q)))).2) ∧
                  ((half b true q).val % 2 = 0 → (capChart (Ψ b t (strandCorner (some q)))).2 < 0) := by
  have hflip : ∀ z, (capChart (pillowFlip b z)).2 = (capChart z).2 := by
    rintro ⟨x⟩
    cases b
    · exact mul_comm _ _
    · rfl
  have hfix : ∀ t, ∀ x ∈ ({0, 1} : Set ℝ), Ψ b t (pillowFlip b (Pillowcase.mk (x, 0))) =
      pillowFlip b (Pillowcase.mk (x, 0)) := hΨ.fixed b
  have hturn : ∀ t, 0 < t → t < 1 → ∀ x ∈ ({0, 1} : Set ℝ),
      (capChart (Ψ b t (pillowFlip b (Pillowcase.mk (x, 1))))).2 = (1 / 2 - x) * sin (π * t) := fun t h0 h1 x hx => by
    rw [← hflip, (hΨ.turn b t h0.le h1.le x hx).2]
    change (1 / 2 - x) * sin (π * t) + 0 * cos (π * t) = _
    ring
  have hpos : ∀ t, 0 < t → t < 1 → 0 < sin (π * t) := fun t h0 h1 =>
    sin_pos_of_pos_of_lt_pi (mul_pos pi_pos h0) (by nlinarith [pi_pos])
  have m0 : (0 : ℝ) ∈ ({0, 1} : Set ℝ) := .inl rfl
  have m1 : (1 : ℝ) ∈ ({0, 1} : Set ℝ) := .inr rfl
  have start : ∀ z, Ψ b 0 z = z := fun z => by rw [hΨ.start b 0 le_rfl]; rfl
  have hov : ∀ t, 0 < t → t < 1 → 0 < (capChart (Ψ b t (pillowFlip b (Pillowcase.mk (0, 1))))).2 :=
    fun t h0 h1 => by rw [hturn t h0 h1 0 m0]; have := hpos t h0 h1; linarith
  have hun : ∀ t, 0 < t → t < 1 → (capChart (Ψ b t (pillowFlip b (Pillowcase.mk (1, 1))))).2 < 0 :=
    fun t h0 h1 => by rw [hturn t h0 h1 1 m1]; have := hpos t h0 h1; linarith
  have two : Pillowcase.mk ((1 : ℝ) + 1, (1 : ℝ)) = Pillowcase.mk (0, 1) ∧
      Pillowcase.mk ((1 : ℝ), (1 : ℝ) + 1) = Pillowcase.mk (1, 0) :=
    ⟨Pillowcase.mk_eq_iff.2 ⟨-1, 0, .inl ⟨by norm_num, by norm_num⟩⟩,
      Pillowcase.mk_eq_iff.2 ⟨0, -1, .inl ⟨by norm_num, by norm_num⟩⟩⟩
  have end1 := hΨ.shear b 1 le_rfl
  cases b
  · refine ⟨fun t => hfix t 0 m0, fun q hq t => ?_, fun q hq => ⟨start _, ?_, fun t h0 h1 => ?_⟩⟩
    · fin_cases q
      · exact absurd hq (by decide)
      · exact absurd hq (by decide)
      · exact hfix t 1 m1
    · fin_cases q
      · exact (end1 (1, 0)).trans (by change Pillowcase.mk ((1 : ℝ), (1 : ℝ) + 0) = Pillowcase.mk (1, 1); rw [add_zero])
      · exact (end1 (1, 1)).trans two.2
      · exact absurd hq (by decide)
    · fin_cases q
      · exact ⟨fun _ => hov t h0 h1, fun h => absurd h (by decide)⟩
      · exact ⟨fun h => absurd h (by decide), fun _ => hun t h0 h1⟩
      · exact absurd hq (by decide)
  · refine ⟨fun t => hfix t 0 m0, fun q hq t => ?_, fun q hq => ⟨start _, ?_, fun t h0 h1 => ?_⟩⟩
    · fin_cases q
      · exact hfix t 1 m1
      · exact absurd hq (by decide)
      · exact absurd hq (by decide)
    · fin_cases q
      · exact absurd hq (by decide)
      · exact (end1 (1, 1)).trans two.1
      · exact (end1 (0, 1)).trans (by change Pillowcase.mk ((0 : ℝ) + 1, (1 : ℝ)) = Pillowcase.mk (1, 1); rw [zero_add])
    · fin_cases q
      · exact absurd hq (by decide)
      · exact ⟨fun h => absurd h (by decide), fun _ => hun t h0 h1⟩
      · exact ⟨fun _ => hov t h0 h1, fun h => absurd h (by decide)⟩

end Word

end QOU.Core.OctahedralGluing
