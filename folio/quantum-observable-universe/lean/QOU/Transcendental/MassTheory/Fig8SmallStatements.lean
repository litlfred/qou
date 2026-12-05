import QOU.Transcendental.MassTheory.Fig8PeriodConjecture
import Mathlib.RingTheory.Real.Irrational

/-!
# The open 4₁ condition, split into small statements

Owner request (2026-12-04): "narrow unknown things to small statements".

`Fig8PeriodConjecture` (`π` and `Vol(4₁)` algebraically independent over `ℚ`) is one statement
about all polynomials at once. This file cuts it into a ladder of small, separately named
statements, each implied by the next, and proves every link:

* `Fig8NoRelationDeg d`: no nonzero `P ∈ ℚ[X, Y]` of total degree `≤ d` has `P(π, Vol) = 0`.
  - `fig8PeriodConjecture_iff_forall_noRelationDeg`: the conjecture is exactly `∀ d`.
  - `Fig8NoRelationDeg.mono`: degree `e` implies degree `d ≤ e`.
* `Fig8LinIndep`: `1, π, Vol(4₁)` are `ℚ`-linearly independent.
  `linIndep_of_noRelationDeg_one`: the degree-one rung gives it.
* `irrational_vol_of_linIndep`: linear independence gives `Vol(4₁)` irrational.

So the smallest open rung is `Irrational VOL_4_1`, then `Fig8LinIndep` (`Vol ∉ ℚ + ℚπ`),
then `Fig8NoRelationDeg 2, 3, …`. Each is open; none is assumed anywhere. Known nearby:
`√3·Vol(4₁)` is irrational (Calegari–Dimitrov–Tang, cited in the transcendence thread), which
does not by itself give the first rung.
-/

namespace QOU.Archimedean.Fig8Motive

open MvPolynomial

/-- No nonzero rational polynomial of total degree `≤ d` vanishes at `(π, Vol(4₁))`. -/
def Fig8NoRelationDeg (d : ℕ) : Prop :=
  ∀ p : MvPolynomial (Option Unit) ℚ, p.totalDegree ≤ d →
    aeval (piWith QOU.Knot.FigureEightVolume.VOL_4_1) p = 0 → p = 0

/-- Degree `e` rules out every relation of degree `d ≤ e`. -/
theorem Fig8NoRelationDeg.mono {d e : ℕ} (hde : d ≤ e) (h : Fig8NoRelationDeg e) :
    Fig8NoRelationDeg d :=
  fun p hp hz => h p (hp.trans hde) hz

/-- **The conjecture is exactly the union of its degree rungs.** -/
theorem fig8PeriodConjecture_iff_forall_noRelationDeg :
    Fig8PeriodConjecture ↔ ∀ d, Fig8NoRelationDeg d := by
  unfold Fig8PeriodConjecture
  rw [algebraicIndependent_iff]
  exact ⟨fun h _ p _ hz => h p hz, fun h p hz => h p.totalDegree p le_rfl hz⟩

/-- `1, π, Vol(4₁)` are linearly independent over `ℚ`. -/
def Fig8LinIndep : Prop :=
  LinearIndependent ℚ ![(1 : ℝ), Real.pi, QOU.Knot.FigureEightVolume.VOL_4_1]

/-- **Degree one gives linear independence.** -/
theorem linIndep_of_noRelationDeg_one (h : Fig8NoRelationDeg 1) : Fig8LinIndep := by
  unfold Fig8LinIndep
  rw [Fintype.linearIndependent_iff]
  intro g hg
  set p : MvPolynomial (Option Unit) ℚ :=
    C (g 0) + C (g 1) * X (some ()) + C (g 2) * X none with hp
  have hdeg : p.totalDegree ≤ 1 := by
    refine (totalDegree_add _ _).trans (max_le ((totalDegree_add _ _).trans (max_le ?_ ?_)) ?_)
    · simp
    · exact (totalDegree_mul _ _).trans (by simp)
    · exact (totalDegree_mul _ _).trans (by simp)
  have hz : aeval (piWith QOU.Knot.FigureEightVolume.VOL_4_1) p = 0 := by
    have := hg
    simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons] at this
    simp only [hp, map_add, map_mul, aeval_C, aeval_X, piWith, Option.elim]
    simpa [Rat.smul_def, eq_ratCast] using this
  have hp0 := h p hdeg hz
  have c0 : g 0 = 0 := by
    have := congrArg (coeff 0) hp0
    simpa [hp, coeff_C, coeff_C_mul, coeff_X'] using this
  have c1 : g 1 = 0 := by
    have := congrArg (coeff (Finsupp.single (some ()) 1)) hp0
    simpa [hp, coeff_C, coeff_C_mul, coeff_X', Finsupp.single_eq_single_iff, c0] using this
  have c2 : g 2 = 0 := by
    have := congrArg (coeff (Finsupp.single none 1)) hp0
    simpa [hp, coeff_C, coeff_C_mul, coeff_X', Finsupp.single_eq_single_iff, c0] using this
  intro i
  fin_cases i
  · exact c0
  · exact c1
  · exact c2

/-- **Linear independence gives irrationality.** -/
theorem irrational_vol_of_linIndep (h : Fig8LinIndep) :
    Irrational QOU.Knot.FigureEightVolume.VOL_4_1 := by
  rintro ⟨r, hr⟩
  unfold Fig8LinIndep at h
  rw [Fintype.linearIndependent_iff] at h
  have := h ![r, 0, -1] (by
    simp [Fin.sum_univ_three, Rat.smul_def, hr])
  have h2 := this 2
  simp at h2

/-- The whole ladder in one line: the conjecture implies each small rung down to
irrationality. -/
theorem irrational_vol_of_fig8PeriodConjecture (h : Fig8PeriodConjecture) :
    Irrational QOU.Knot.FigureEightVolume.VOL_4_1 :=
  irrational_vol_of_linIndep
    (linIndep_of_noRelationDeg_one ((fig8PeriodConjecture_iff_forall_noRelationDeg.1 h) 1))

end QOU.Archimedean.Fig8Motive
