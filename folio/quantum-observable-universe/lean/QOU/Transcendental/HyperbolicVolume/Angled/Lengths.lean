import QOU.Transcendental.HyperbolicVolume.Angled.Potential

/-!
# Side lengths of the vertex links

Let `L` be a function on the edge pairs. If the differences of `L` between the sides of exit and
entry add up to `0` along every closed walk, then the triangles of the vertex links can be scaled so
that `m d + L (sideKey d)` agrees on the two copies of every side.

Archimedean step: T3 exists_scaling
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.AngledGluing QOU.Core.IdealGluingCombinatorics

variable {n : ℕ} {G : Gluing n}

/-- The sides of the vertex links. -/
abbrev ProperSide (n : ℕ) := {d : Side n // d.2.1 ≠ d.2.2}

/-- One segment of a normal curve. -/
def properStep (h : G.WellFormed) (b : Bool) (d : ProperSide n) : ProperSide n :=
  ⟨step G b d.1, step_ne h b d.2⟩

theorem rot_injective : Function.Injective (rot : Side n → Side n) := fun a b h => by
  rw [← rot_rot_rot a, h, rot_rot_rot]

theorem properStep_injective (h : G.WellFormed) (b : Bool) :
    Function.Injective (properStep h b) := fun d e hde => by
  have hc : Function.Injective (cross G) := fun a b h' => by
    rw [← cross_cross h a, h', cross_cross h]
  have := hc (congrArg Subtype.val hde)
  cases b
  · exact Subtype.ext (rot_injective (rot_injective this))
  · exact Subtype.ext (rot_injective this)

theorem walk_properStep (h : G.WellFormed) (d : ProperSide n) (b : ℕ → Bool) (j : ℕ) :
    (walk (properStep h) d b j).1 = walk (step G) d.1 b j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [walk, walk, ← ih, properStep]

/-- **The triangles can be scaled to fit together.** -/
theorem exists_scaling (h : G.WellFormed) (L : Fin n × Fin 3 → ℝ)
    (h0 : ∀ d : Side n, d.2.1 ≠ d.2.2 → ∀ (b : ℕ → Bool) (N : ℕ), walk (step G) d b N = d →
      ∑ j ∈ Finset.range N, (L (sideKey (exitSide (b j) (walk (step G) d b j))) -
        L (sideKey (walk (step G) d b j))) = 0) :
    ∃ m : Side n → ℝ, (∀ d, m (rot d) = m d) ∧ ∀ d : Side n, d.2.1 ≠ d.2.2 →
      m (cross G d) + L (sideKey (cross G d)) = m d + L (sideKey d) := by
  obtain ⟨u, hu⟩ := exists_potential (a := properStep h)
    (f := fun b d => L (sideKey (exitSide b d.1)) - L (sideKey d.1)) (properStep_injective h)
    fun d b N hc => by
      simp only [walk_properStep]
      exact h0 d.1 d.2 b N (by rw [← walk_properStep h, hc])
  -- `d` turning left and `rot (rot d)` turning right leave through the same side
  have s2 : ∀ (d : Side n) (hd : d.2.1 ≠ d.2.2), u ⟨rot (rot d), rot_ne (rot_ne hd)⟩ -
      L (sideKey (rot (rot d))) = u ⟨d, hd⟩ - L (sideKey d) := fun d hd => by
    have a := hu false ⟨rot (rot d), rot_ne (rot_ne hd)⟩
    have b := hu true ⟨d, hd⟩
    have e : properStep h false ⟨rot (rot d), rot_ne (rot_ne hd)⟩ = properStep h true ⟨d, hd⟩ :=
      Subtype.ext (by simp [properStep, step, exitSide, rot_rot_rot])
    rw [e, b] at a
    simp only [exitSide, if_true, Bool.false_eq_true, if_false, rot_rot_rot] at a
    linarith
  have s1 : ∀ (d : Side n) (hd : d.2.1 ≠ d.2.2), u ⟨rot d, rot_ne hd⟩ - L (sideKey (rot d)) =
      u ⟨d, hd⟩ - L (sideKey d) := fun d hd => by
    have := s2 (rot d) (rot_ne hd)
    simp only [rot_rot_rot] at this
    exact this.symm
  refine ⟨fun d => if hd : d.2.1 ≠ d.2.2 then u ⟨d, hd⟩ - L (sideKey d) else 0, fun d => ?_,
    fun d hd => ?_⟩
  · by_cases hd : d.2.1 ≠ d.2.2
    · simp only [dif_pos hd, dif_pos (rot_ne hd), s1 d hd]
    · have : ¬ (rot d).2.1 ≠ (rot d).2.2 := fun h' => hd (by
        have := rot_ne (rot_ne h')
        rwa [rot_rot_rot] at this)
      simp only [dif_neg hd, dif_neg this]
  · simp only [dif_pos hd, dif_pos (cross_ne h hd), sub_add_cancel]
    have a := hu true ⟨rot (rot d), rot_ne (rot_ne hd)⟩
    have e : properStep h true ⟨rot (rot d), rot_ne (rot_ne hd)⟩ = ⟨cross G d, cross_ne h hd⟩ :=
      Subtype.ext (by simp [properStep, step, exitSide, rot_rot_rot])
    rw [e] at a
    simp only [exitSide, if_true, rot_rot_rot] at a
    linarith [s2 d hd]

end QOU.HyperbolicVolume.Angled
