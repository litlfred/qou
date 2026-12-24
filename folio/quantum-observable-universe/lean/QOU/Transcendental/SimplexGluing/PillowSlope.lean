import QOU.Core.SlopeRelation
import QOU.Transcendental.SimplexGluing.FanClosed
import QOU.Transcendental.SimplexGluing.StraightFold

/-!
# SimplexGluing: the strips of the pillowcase fill the curves of slope `(2, 1)`

* `pillow_slope`: the corners are closed, and off the corners the collapse of `isFan_pillow` is the relation
  `slopeSetoid ℝ 2 1`. The collapse puts all four corners in one class, the slope relation in two classes.

Archimedean step: T3 `pillow_slope`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

/-- **The strips fill the curves `2 x + y = const`.** -/
theorem pillow_slope : IsClosed {z : Pillowcase ℝ | z.IsCorner} ∧
    AgreeOff (fun z : Pillowcase ℝ => z.IsCorner) isFan_pillow.1.collapse (Pillowcase.slopeSetoid ℝ 2 1) := by
  refine ⟨straight_fold_iff.1, ?_⟩
  -- Every strip over `u` lies on the curve of `u`.
  have on : ∀ i u X, ∃ p : ℝ × ℝ, stripE i u X = Pillowcase.mk p ∧ ((2 : ℤ) : ℝ) * p.1 + ((1 : ℤ) : ℝ) * p.2 = u := by
    rintro ⟨j, s⟩ u X
    rcases (by decide : ∀ j : Fin 3, j = 0 ∨ j = 1 ∨ j = 2) j with rfl | rfl | rfl
    · refine ⟨_, rfl, ?_⟩
      change _ * _ + _ * (u - _) = u
      push_cast; ring
    · refine ⟨(-stripX (1, s) u X, 2 - (2 - u - 2 * stripX (1, s) u X)),
        Pillowcase.mk_eq_iff.2 ⟨0, 1, .inr ⟨?_, ?_⟩⟩, ?_⟩
      · push_cast; ring
      · change _ = -(2 - u - 2 * stripX (1, s) u X) + _; push_cast; ring
      · push_cast; ring
    · refine ⟨(stripX (2, s) u X, 2 + u - 2 * stripX (2, s) u X - 2), Pillowcase.mk_eq_iff.2 ⟨0, -1, .inl ⟨?_, ?_⟩⟩, ?_⟩
      · push_cast; ring
      · change _ = (2 + u - 2 * stripX (2, s) u X) + _; push_cast; ring
      · push_cast; ring
  constructor
  · rintro z z' ⟨x, x', rfl, rfl, e⟩
    obtain ⟨i, u, X, h0, h1, x0, x1, hz⟩ := isFan_pillow.1.surj (Pillowcase.mk x)
    obtain ⟨i', u', X', h0', h1', x0', x1', hz'⟩ := isFan_pillow.1.surj (Pillowcase.mk x')
    refine ⟨i, i', u, u', X, X', h0, h1, x0, x1, h0', h1', x0', x1', hz, hz', .inl ?_⟩
    obtain ⟨y, hy, ey⟩ := on i u X
    obtain ⟨y', hy', ey'⟩ := on i' u' X'
    obtain ⟨v, hv, ev⟩ := Pillowcase.slope_move (m := 2) (n := 1) (Pillowcase.mk_eq_iff.1 (hy.symm.trans hz)) e
    have hv' : PillowRel y' v := Pillowcase.mk_eq_iff.1 ((hy'.symm.trans hz').trans (Pillowcase.mk_eq_iff.2 hv))
    rw [ey] at ev
    obtain ⟨m, n, ⟨a, b⟩ | ⟨a, b⟩⟩ := hv'
    · have e2 : u - u' = ((4 * m + 2 * n : ℤ) : ℝ) := by
        rw [ev, ← ey', a, b]; push_cast; ring
      have l1 : (-2 : ℝ) < ((4 * m + 2 * n : ℤ) : ℝ) := by linarith
      have l2 : ((4 * m + 2 * n : ℤ) : ℝ) < 2 := by linarith
      have : 4 * m + 2 * n = 0 := by
        have h3 : -2 < 4 * m + 2 * n := by exact_mod_cast l1
        have h4 : 4 * m + 2 * n < 2 := by exact_mod_cast l2
        omega
      rw [this] at e2; push_cast at e2; linarith
    · have e2 : u + u' = ((4 * m + 2 * n : ℤ) : ℝ) := by
        rw [ev, ← ey', a, b]; push_cast; ring
      have l1 : (-1 : ℝ) < ((4 * m + 2 * n : ℤ) : ℝ) := by linarith
      have l2 : ((4 * m + 2 * n : ℤ) : ℝ) < 3 := by linarith
      have : 4 * m + 2 * n = 0 ∨ 4 * m + 2 * n = 2 := by
        have h3 : -1 < 4 * m + 2 * n := by exact_mod_cast l1
        have h4 : 4 * m + 2 * n < 3 := by exact_mod_cast l2
        omega
      rcases this with h | h <;> rw [h] at e2 <;> push_cast at e2 <;> linarith
  · rintro z z' ⟨i, i', u, u', X, X', -, -, -, -, -, -, -, -, rfl, rfl, h⟩
    obtain ⟨y, hy, ey⟩ := on i u X
    obtain ⟨y', hy', ey'⟩ := on i' u' X'
    rcases h with rfl | ⟨h, h'⟩
    · exact .inl ⟨y, y', hy, hy', ey.trans ey'.symm⟩
    · have cor : ∀ {u : ℝ}, u = 0 ∨ u = 1 → (Pillowcase.mk ((0 : ℝ), u)).IsCorner := by
        rintro u (rfl | rfl)
        · exact Pillowcase.isCorner_mk.2 ⟨0, 0, by simp⟩
        · exact Pillowcase.isCorner_mk.2 ⟨0, 1, by simp⟩
      exact .inr ⟨⟨_, cor h, _, y, rfl, hy, by rw [ey]; push_cast; ring⟩,
        ⟨_, cor h', _, y', rfl, hy', by rw [ey']; push_cast; ring⟩⟩

end QOU.Core.SimplexGluing
