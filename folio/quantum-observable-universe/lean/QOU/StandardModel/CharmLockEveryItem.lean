import QOU.StandardModel.BarEvenVertexConjugateMass

/-! # The charm-lock coefficient from a bar-even mass: the whole statement -/

set_option autoImplicit false

namespace QOU.StandardModel.BarEvenVertexConjugateMass

/-- **The charm-lock coefficient, every item.** Let `q qinv = 1` in a commutative ring with an
involution `bar` that sends `q` to `qinv`, let `[3] = q² + 1 + q⁻²` and `g = -q⁴ [3]`. (1)
`bar g = -q⁻⁴ [3]`, the norm `g bar g = [3]²` is bar-even, and
`g² - (bar g)² = (q⁸ - q⁻⁸) [3]²`. (2) Let `N = g gC` be bar-even with `gC ∈ {bar g, g}` and
`(q⁸ - q⁻⁸) [3]² ≠ 0`. Then `gC = bar g` and `N = [3]²`. (3) Under these hypotheses the norm forms
of the two locks `P2`, `P3` make the charm lock equivalent to the lepton-square lock; and `P2` and
`P3` in each block imply their norm forms. -/
theorem charm_lock_every_item {R : Type*} [CommRing R] {q qinv : R} (h : q * qinv = 1)
    (bar : R →+* R) (hinv : ∀ x, bar (bar x) = x) (hq : bar q = qinv) {g : R}
    (hg : g = -(q ^ 4) * (q ^ 2 + 1 + qinv ^ 2)) :
    (bar g = -(qinv ^ 4) * (q ^ 2 + 1 + qinv ^ 2) ∧
      g * bar g = (q ^ 2 + 1 + qinv ^ 2) ^ 2 ∧ bar (g * bar g) = g * bar g ∧
      g ^ 2 - bar g ^ 2 = (q ^ 8 - qinv ^ 8) * (q ^ 2 + 1 + qinv ^ 2) ^ 2) ∧
    (∀ gC N : R, (gC = bar g ∨ gC = g) → N = g * gC → bar N = N →
      (q ^ 8 - qinv ^ 8) * (q ^ 2 + 1 + qinv ^ 2) ^ 2 ≠ 0 →
      (gC = bar g ∧ N = (q ^ 2 + 1 + qinv ^ 2) ^ 2) ∧
      ∀ yb yb' ytau ytau' ys ys' ymu ymu' yc yt : R, yb * yb' = ytau * ytau' →
        ymu * ymu' = g * gC * (ys * ys') →
        (yb * yb' * yc = (q ^ 2 + 1 + qinv ^ 2) ^ 2 * (ys * ys') * yt ↔
          ytau * ytau' * yc = ymu * ymu' * yt)) ∧
    ∀ gC yb yb' ytau ytau' ys ys' ymu ymu' : R, yb = ytau → yb' = ytau' → ymu = g * ys →
      ymu' = gC * ys' → yb * yb' = ytau * ytau' ∧ ymu * ymu' = g * gC * (ys * ys') := by
  have hqi : bar qinv = q := by rw [← hq, hinv]
  have hg' : g = gjVertex q qinv := hg
  have hbg : bar g = gjVertexBar q qinv := by rw [hg']; exact bar_gjVertex bar hq hqi
  refine ⟨⟨hbg, ?_, norm_bar_even bar hinv g, ?_⟩, fun gC N hp hN hNb hreg => ?_,
    fun gC => norm_forms_of_blocks g gC⟩
  · rw [hbg, hg']; exact gj_norm q qinv h
  · rw [hbg, hg']; exact gj_sq_bar_defect q qinv
  · haveI inst : BarEvenVertexConjugateMass R q qinv bar g gC N := ⟨h, hq, hqi, hinv, hp, hN, hNb⟩
    refine ⟨⟨?_, c10_eq_three_sq (inst := inst) hg' hreg⟩, fun yb yb' ytau ytau' ys ys' ymu ymu' yc
      yt h2 h3 => charm_lock_norm_iff_lepton_square_lock (inst := inst) hg' hreg yb yb' ytau ytau' ys
        ys' ymu ymu' yc yt h2 h3⟩
    rw [hbg]; exact conj_coupling_eq_bar (inst := inst) hg' hreg

end QOU.StandardModel.BarEvenVertexConjugateMass
