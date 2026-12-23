import QOU.Transcendental.Knot.MilnorSmooth.Count.ContinuousHeight
import QOU.Transcendental.Knot.MilnorSmooth.Count.SignNearMin

/-!
# As many maxima as minima: `exists_next`

Part of `QOU.Transcendental.Knot.MilnorSmooth.Count`.

Archimedean step: T3 `exists_next`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable {v : ℝ → V} {u : V}

/-- After a minimum comes a maximum, before the height falls again. -/
lemma exists_next (hv : ContDiff ℝ 1 v) (hu : Morse v u) {m b : ℝ} (h0 : ⟪u, v m⟫ = 0)
    (h1 : 0 < ⟪u, deriv v m⟫) (hmb : m < b) (hb : ⟪u, v b⟫ < 0) :
    ∃ n, m < n ∧ n < b ∧ ⟪u, v n⟫ = 0 ∧ ⟪u, deriv v n⟫ < 0 ∧ ∀ s, m < s → s < n → ⟪u, v s⟫ ≠ 0 := by
  have hc := continuous_height hv u
  obtain ⟨δ, hδ, -, ha⟩ := sign_near_min hv h0 h1
  set x := min (m + δ / 2) ((m + b) / 2)
  have hxm : m < x := lt_min (by linarith) (by linarith)
  have hxδ : x < m + δ := (min_le_left _ _).trans_lt (by linarith)
  have hxb : x < b := (min_le_right _ _).trans_lt (by linarith)
  have hfin : ({t | t ∈ Icc x b ∧ ⟪u, v t⟫ = 0}).Finite := finite_crit hv hu x b
  have hne : ({t | t ∈ Icc x b ∧ ⟪u, v t⟫ = 0}).Nonempty := by
    obtain ⟨z, hz, hz0⟩ := intermediate_value_Icc' hxb.le hc.continuousOn
      (show (0 : ℝ) ∈ Icc _ _ from ⟨hb.le, (ha x hxm hxδ).le⟩)
    exact ⟨z, hz, hz0⟩
  obtain ⟨n, ⟨hn1, hn2⟩, hn3⟩ := hfin.exists_minimal hne
  have hnx : x ≠ n := fun h => by have := ha x hxm hxδ; rw [h, hn2] at this; exact lt_irrefl _ this
  have hnb : n ≠ b := fun h => by rw [h] at hn2; linarith
  have hno : ∀ s, m < s → s < n → ⟪u, v s⟫ ≠ 0 := by
    intro s hs1 hs2 hs0
    rcases lt_or_ge s x with h | h
    · exact (ha s hs1 (h.trans hxδ)).ne' hs0
    · exact absurd (hn3 ⟨⟨h, hs2.le.trans hn1.2⟩, hs0⟩ hs2.le) (not_le.2 hs2)
  have hxn : x < n := lt_of_le_of_ne hn1.1 hnx
  refine ⟨n, hxm.trans hxn, lt_of_le_of_ne hn1.2 hnb, hn2, ?_, hno⟩
  refine lt_of_le_of_ne (not_lt.1 fun hpos => ?_) (hu n hn2)
  obtain ⟨δ', hδ', hb', -⟩ := sign_near_min hv hn2 hpos
  set y := max (n - δ' / 2) ((x + n) / 2)
  have hy1 : n - δ' < y := lt_of_lt_of_le (by linarith) (le_max_left _ _)
  have hy2 : y < n := max_lt (by linarith) (by linarith)
  have hy3 : x < y := lt_of_lt_of_le (by linarith) (le_max_right _ _)
  obtain ⟨z, hz, hz0⟩ := intermediate_value_Icc' hy3.le hc.continuousOn
    (show (0 : ℝ) ∈ Icc _ _ from ⟨(hb' y hy1 hy2).le, (ha x hxm hxδ).le⟩)
  exact hno z (hxm.trans_le hz.1) (hz.2.trans_lt hy2) hz0

end QOU.Transcendental.Knot.MilnorSmooth
