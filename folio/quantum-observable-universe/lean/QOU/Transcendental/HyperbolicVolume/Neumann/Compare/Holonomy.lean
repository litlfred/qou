import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SideLength

/-!
# The periods of the logarithms of a surgery

Along a curve in a vertex link the logarithms add up to the change of the logarithm of the vertex under the holonomy of the curve.

Archimedean step: T1 LabelData.exists_holonomy
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing Equiv ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

theorem LabelData.one (E : LabelData h Γ z) (c : E.V) : E.m 1 c = 0 ∧ E.w 1 c = 1 := by
  have h1 := E.m_mul 1 1 c
  have h2 := E.w_mul 1 1 c
  rw [mul_one, one_smul] at h1 h2
  exact ⟨by linear_combination -h1, (mul_eq_left₀ (E.exp_m 1 c).1).1 h2.symm⟩

/-- **One segment of a curve.** -/
theorem LabelData.arc_eq (E : LabelData h Γ z) (b : Bool) (e : ProperSide n) :
    (linkSides h).arc (linkCochain E.L.edgeLog) b e = E.L.logLength ((linkSides h).exit b e).1 - E.L.logLength e.1 ∧
      exp ((linkSides h).arc (linkCochain (logParam z)) b e) * E.L.length e.1 = -E.L.length ((linkSides h).exit b e).1 := by
  have r3 := rot_rot_rot e.1
  cases b
  · have hd := ((linkSides h).rot e).2
    have a1 := E.L.edgeLog_eq hd
    have a2 := E.exp_mul_length hd
    change E.L.edgeLog (sideKey (rot e.1)) = E.L.logLength (rot (rot (rot e.1))) - E.L.logLength (rot (rot e.1)) at a1
    change exp (logParam z (sideKey (rot e.1))) * E.L.length (rot (rot e.1)) = -E.L.length (rot (rot (rot e.1))) at a2
    rw [r3] at a1 a2
    constructor
    · show (-1 : ℤ) • E.L.edgeLog (sideKey (rot e.1)) = E.L.logLength (rot (rot e.1)) - E.L.logLength e.1
      rw [a1, neg_one_zsmul]; ring
    · show exp ((-1 : ℤ) • logParam z (sideKey (rot e.1))) * E.L.length e.1 = -E.L.length (rot (rot e.1))
      have h0 := exp_ne_zero (logParam z (sideKey (rot e.1)))
      rw [neg_one_zsmul, exp_neg, inv_mul_eq_iff_eq_mul₀ h0]
      linear_combination a2
  · have hd := ((linkSides h).rot ((linkSides h).rot e)).2
    have a1 := E.L.edgeLog_eq hd
    have a2 := E.exp_mul_length hd
    change E.L.edgeLog (sideKey (rot (rot e.1))) = E.L.logLength (rot (rot (rot (rot e.1)))) - E.L.logLength (rot (rot (rot e.1))) at a1
    change exp (logParam z (sideKey (rot (rot e.1)))) * E.L.length (rot (rot (rot e.1))) = -E.L.length (rot (rot (rot (rot e.1)))) at a2
    rw [r3] at a1 a2
    constructor
    · show (1 : ℤ) • E.L.edgeLog (sideKey (rot (rot e.1))) = E.L.logLength (rot e.1) - E.L.logLength e.1
      rw [a1, one_zsmul]
    · show exp ((1 : ℤ) • logParam z (sideKey (rot (rot e.1)))) * E.L.length e.1 = -E.L.length (rot e.1)
      rw [one_zsmul, a2]

/-- **The holonomy of a curve** and the logarithms along it. -/
theorem LabelData.exists_holonomy (E : LabelData h Γ z) (d : ProperSide n) (b : ℕ → Bool) (N : ℕ) : ∃ δ : Γ,
    let e := walk (linkSides h).move d b N
    E.v e.1.1 e.1.2.1 = δ • E.v d.1.1 d.1.2.1 ∧
    (linkSides h).period (linkCochain E.L.edgeLog) d b N = E.L.logLength e.1 - E.L.logLength d.1 + 2 * E.m δ (E.v d.1.1 d.1.2.1) ∧
    exp ((linkSides h).period (linkCochain (logParam z)) d b N) * E.L.length d.1 = E.w δ (E.v d.1.1 d.1.2.1) ^ 2 * E.L.length e.1 := by
  induction N with
  | zero =>
    obtain ⟨h1, h2⟩ := E.one (E.v d.1.1 d.1.2.1)
    refine ⟨1, (one_smul _ _).symm, ?_, ?_⟩
    · show (∑ j ∈ Finset.range 0, _) = E.L.logLength d.1 - E.L.logLength d.1 + _
      rw [Finset.range_zero, Finset.sum_empty, h1]; ring
    · show exp (∑ j ∈ Finset.range 0, _) * _ = _ * E.L.length d.1
      rw [Finset.range_zero, Finset.sum_empty, h2, exp_zero]; ring
  | succ N ih =>
    obtain ⟨δ, h1, h2, h3⟩ := ih
    set e := walk (linkSides h).move d b N with he
    set f := (linkSides h).exit (b N) e with hf
    have hf1 : f.1.1 = e.1.1 ∧ f.1.2.1 = e.1.2.1 := by rw [hf]; cases b N <;> exact ⟨rfl, rfl⟩
    have hn : walk (linkSides h).move d b (N + 1) = (linkSides h).cross f := rfl
    obtain ⟨a1, a2⟩ := E.arc_eq (b N) e
    have c1 := E.logLength_cross f.2
    have c2 := E.length_cross f.2
    rw [hf1.2, show E.v f.1.1 e.1.2.1 = E.v e.1.1 e.1.2.1 by rw [hf1.1], h1] at c1 c2
    refine ⟨E.γ f.1.1 f.1.2.2 * δ, ?_, ?_, ?_⟩
    · rw [hn, mul_smul, ← h1]
      show E.v (G.partner f.1.1 f.1.2.2).1 (G.perm f.1.1 f.1.2.2 f.1.2.1) = _
      rw [E.v_cross _ _ _ f.2, hf1.2, show E.v f.1.1 e.1.2.1 = E.v e.1.1 e.1.2.1 by rw [hf1.1]]
    · rw [Sides.period, Finset.sum_range_succ, ← Sides.period, h2, hn, E.m_mul]
      rw [← he, a1]
      show _ = E.L.logLength (cross G f.1) - _ + _
      rw [c1]
      ring
    · rw [Sides.period, Finset.sum_range_succ, ← Sides.period, hn, E.w_mul, exp_add, ← he]
      show _ = _ * E.L.length (cross G f.1)
      have hl := E.L.length_ne e.2
      refine mul_right_cancel₀ hl ?_
      linear_combination exp ((linkSides h).arc (linkCochain (logParam z)) (b N) e) * E.L.length e.1 * h3 +
        E.w δ (E.v d.1.1 d.1.2.1) ^ 2 * E.L.length e.1 * a2 - E.w δ (E.v d.1.1 d.1.2.1) ^ 2 * E.L.length e.1 * c2

end QOU.HyperbolicVolume.Neumann
