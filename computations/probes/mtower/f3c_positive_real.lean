import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# M_tower front F3c — the ladder driving point is positive-real (an RC impedance)

Probe-side Lean for `computations/probes/mtower/f3c_positive_real_probe.py` (PR1; epic `qou-mfx2`).

For a real symmetric `A ≥ 0` the driving point `Z(s) = ⟨e, (1 + sA)⁻¹ e⟩` is the spectral sum
`Σ_j w_j / (1 + s λ_j)` with `w_j ≥ 0`, `λ_j ≥ 0` (finite-dimensional spectral theorem, cited).
Each term is the impedance of a parallel RC cell. This file certifies the sign condition of
Brune's positive-real criterion termwise and for finite sums:

* `rc_cell_re_pos`: `0 < Re (w / (1 + s λ))` for `w > 0`, `λ ≥ 0`, `Re s > 0`.
* `rc_sum_re_pos`: the same for a finite sum with at least one `w_j > 0`.

So negative Kirchhoff shunts in the tridiagonal gauge are no obstruction to a passive realisation.
No `sorry`, no axiom.
-/

namespace QOU.MTowerF3c

open Complex

theorem rc_cell_re_pos (w l : ℝ) (s : ℂ) (hw : 0 < w) (hl : 0 ≤ l) (hs : 0 < s.re) :
    0 < (((w : ℂ) / (1 + s * l))).re := by
  have hden : (1 + s * (l : ℂ)) ≠ 0 := by
    intro h
    have := congrArg Complex.re h
    simp at this
    nlinarith [mul_nonneg hs.le hl]
  rw [div_re]
  have hre : (1 + s * (l : ℂ)).re = 1 + s.re * l := by simp
  have hns : 0 < Complex.normSq (1 + s * (l : ℂ)) := Complex.normSq_pos.mpr hden
  simp only [ofReal_re, ofReal_im, zero_mul, sub_zero, hre]
  have : 0 < w * (1 + s.re * l) := by positivity
  rw [zero_div, add_zero]
  exact div_pos this hns

theorem rc_sum_re_pos {ι : Type*} (S : Finset ι) (w l : ι → ℝ) (s : ℂ) (hs : 0 < s.re)
    (hw : ∀ j ∈ S, 0 ≤ w j) (hl : ∀ j ∈ S, 0 ≤ l j) (hne : ∃ j ∈ S, 0 < w j) :
    0 < (∑ j ∈ S, ((w j : ℂ) / (1 + s * l j))).re := by
  rw [Complex.re_sum]
  obtain ⟨j0, hj0, hpos⟩ := hne
  have hterm : ∀ j ∈ S, 0 ≤ (((w j : ℂ) / (1 + s * l j))).re := by
    intro j hj
    rcases (hw j hj).lt_or_eq with h | h
    · exact (rc_cell_re_pos (w j) (l j) s h (hl j hj) hs).le
    · simp [← h]
  exact lt_of_lt_of_le (rc_cell_re_pos (w j0) (l j0) s hpos (hl j0 hj0) hs)
    (Finset.single_le_sum hterm hj0)

end QOU.MTowerF3c
