import QOU.Transcendental.Bridges.Periods.Catalan
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas

/-!
# QOU.Transcendental.Bridges.Periods.ClausenPiThird — `Cl₂(π/3)` names `(√3/2)·S`

Naming bridge (Periods family; governing conjecture Grothendieck–Kontsevich–Zagier).
Only another bridge or the root imports this file.

Human statements:
* *`Cl₂(π/3) = Σ sin(nπ/3)/n²` is `√3/2` times the real point of the cut `S` of
  the rational partial sums `Σ_{k<K} (−1)ᵏ (1/(3k+1)² + 1/(3k+2)²)`*
  (`clausenPiThird_eq`): the sines take the values `√3/2·(1, 1, 0, −1, −1, 0)`.
* *"`3S² ≠ q²` for every rational `q`", witnessed on probes, is the same as
  "`Vol(4₁) = 2 Cl₂(π/3)` is irrational"* (`figureEightVolumeIrrationalCut_iff`).
* *"`3u²S² ≠ 64v²G²` for every rational `(u, v) ≠ 0`", witnessed on probes, is
  the same as "`Vol(4₁)` and `Vol(Borromean)` are `ℚ`-linearly independent"*
  (`figureEightBorromeanLinIndepCut_iff`).

The cut forms are the primary statements (owner's tap 2026-12-04 21:01Z); the
real-number forms are their proved-equivalent views. All are open.

Archimedean step: T2 clausenPiThird_eq

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Periods.ClausenPiThird

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.AlternatingSeriesStep
open QOU.Core.PeriodConjectureCuts QOU.Core.ConjectureCutForms
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.ConjectureCutRealisation QOU.Transcendental.Volumes
open QOU.Transcendental.Bridges.Periods.Catalan
open Filter Finset Real

/-- The Clausen summand. -/
noncomputable def clTerm (k : ℕ) : ℝ := Real.sin (((k : ℝ) + 1) * π / 3) / (((k : ℝ) + 1) ^ 2)

theorem sin_two_pi_div_three : Real.sin (2 * π / 3) = √3 / 2 := by
  rw [show 2 * π / 3 = π - π / 3 by ring, Real.sin_pi_sub, Real.sin_pi_div_three]

theorem clTerm_three_mul (K : ℕ) :
    clTerm (3 * K) = (-1) ^ K * (√3 / 2) / (3 * (K : ℝ) + 1) ^ 2 := by
  unfold clTerm
  have : ((((3 * K : ℕ) : ℝ) + 1) * π / 3) = π / 3 + K * π := by push_cast; ring
  rw [this, Real.sin_add_nat_mul_pi, Real.sin_pi_div_three]
  push_cast; ring_nf

theorem clTerm_three_mul_add_one (K : ℕ) :
    clTerm (3 * K + 1) = (-1) ^ K * (√3 / 2) / (3 * (K : ℝ) + 2) ^ 2 := by
  unfold clTerm
  have : ((((3 * K + 1 : ℕ) : ℝ) + 1) * π / 3) = 2 * π / 3 + K * π := by push_cast; ring
  rw [this, Real.sin_add_nat_mul_pi, sin_two_pi_div_three]
  push_cast; ring_nf

theorem clTerm_three_mul_add_two (K : ℕ) : clTerm (3 * K + 2) = 0 := by
  unfold clTerm
  have : ((((3 * K + 2 : ℕ) : ℝ) + 1) * π / 3) = ((K + 1 : ℕ) : ℝ) * π := by push_cast; ring
  rw [this, Real.sin_nat_mul_pi, zero_div]

/-- Partial sums up to `3K` are `√3/2` times the cut's stage `K`. -/
theorem sum_range_three_mul (K : ℕ) :
    ∑ k ∈ range (3 * K), clTerm k = √3 / 2 * (clausenThirdStep.realStage K : ℝ) := by
  rw [clausenThirdStep, altStep_realStage]
  induction K with
  | zero => simp
  | succ K ih =>
    rw [show 3 * (K + 1) = 3 * K + 1 + 1 + 1 by ring, sum_range_succ, sum_range_succ,
      sum_range_succ, ih, sum_range_succ, clTerm_three_mul, clTerm_three_mul_add_one,
      clTerm_three_mul_add_two]
    simp only [clausenThirdTerm]
    push_cast
    ring

/-- **Bridge.** `Cl₂(π/3) = (√3/2) · value S`. -/
theorem clausenPiThird_eq : clausenPiThird = √3 / 2 * value clausenThirdStep := by
  have h1 := clausenPiThird_summable.hasSum.tendsto_sum_nat
  have hsub : Tendsto (fun K : ℕ => 3 * K) atTop atTop :=
    tendsto_atTop_mono (fun K => by dsimp only [id]; omega) tendsto_id
  have h1' := h1.comp hsub
  have h2 := (tendsto_realise clausenThirdStep).const_mul (√3 / 2)
  have h3 : ((fun n => ∑ k ∈ range n, Real.sin (((k : ℝ) + 1) * π / 3) / (((k : ℝ) + 1) ^ 2))
      ∘ fun K : ℕ => 3 * K) = fun K => √3 / 2 * (clausenThirdStep.realStage K : ℝ) := by
    funext K
    exact sum_range_three_mul K
  rw [h3] at h1'
  exact tendsto_nhds_unique h1' h2

/-- `Vol(4₁) = √3 · value S`. -/
theorem volFigureEightSeries_eq : volFigureEightSeries = √3 * value clausenThirdStep := by
  rw [volFigureEightSeries, clausenPiThird_eq]; ring

theorem sqrt_three_sq : (√3 : ℝ) ^ 2 = 3 := Real.sq_sqrt (by norm_num)

/-- One-variable evaluation of `3X² − q²`. -/
theorem evalR_sqrtThreeTest (q : ℚ) (x : Fin 1 → ℝ) :
    evalR (sqrtThreeTest q) x = 3 * x 0 ^ 2 - (q : ℝ) ^ 2 := by
  simp [evalR, sqrtThreeTest]

/-- Two-variable evaluation of `3u²X₀² − 64v²X₁²`. -/
theorem evalR_volPairTest (u v : ℚ) (x : Fin 2 → ℝ) :
    evalR (volPairTest u v) x = 3 * (u : ℝ) ^ 2 * x 0 ^ 2 - 64 * (v : ℝ) ^ 2 * x 1 ^ 2 := by
  simp [evalR, volPairTest]

/-- **The cut form is the old form** (figure-eight irrationality). -/
theorem figureEightVolumeIrrationalCut_iff :
    FigureEightVolumeIrrationalCut ↔ FigureEightVolumeIrrational := by
  have hc : ∀ i, (![clausenThirdCut] i).Located := fun i => by
    fin_cases i; exact clausenThirdCut_located
  have hx : realiseTuple ![clausenThirdCut] hc 0 = value clausenThirdStep := rfl
  set S := value clausenThirdStep
  unfold FigureEightVolumeIrrationalCut FigureEightVolumeIrrational
  simp only [polyApart_iff _ _ hc, evalR_sqrtThreeTest, hx]
  rw [volFigureEightSeries_eq]
  constructor
  · rintro h ⟨q, hq⟩
    apply h q
    rw [hq, mul_pow, sqrt_three_sq]; ring
  · intro h q hq
    have h2 : (√3 * S) ^ 2 = (q : ℝ) ^ 2 := by rw [mul_pow, sqrt_three_sq]; linarith
    rcases sq_eq_sq'' h2 with h3 | h3
    · exact h ⟨q, h3.symm⟩
    · exact h ⟨-q, by push_cast; linarith⟩
where
  sq_eq_sq'' {a b : ℝ} (h : a ^ 2 = b ^ 2) : a = b ∨ a = -b := sq_eq_sq_iff_eq_or_eq_neg.mp h

/-- **The cut form is the old form** (two-volume independence). -/
theorem figureEightBorromeanLinIndepCut_iff :
    FigureEightBorromeanLinIndepCut ↔ FigureEightBorromeanLinIndep := by
  have hc : ∀ i, (![clausenThirdCut, catalanCut] i).Located := fun i => by
    fin_cases i
    · exact clausenThirdCut_located
    · exact catalanCut_located
  have hx0 : realiseTuple ![clausenThirdCut, catalanCut] hc 0 = value clausenThirdStep := rfl
  have hx1 : realiseTuple ![clausenThirdCut, catalanCut] hc 1 = value catalanStep := rfl
  set S := value clausenThirdStep
  set G := value catalanStep
  unfold FigureEightBorromeanLinIndepCut FigureEightBorromeanLinIndep
  simp only [polyApart_iff _ _ hc, evalR_volPairTest, hx0, hx1]
  rw [LinearIndependent.pair_iff, volFigureEightSeries_eq, volBorromeanSeries,
    catalanConstant_eq_value]
  constructor
  · intro h s t hst
    by_contra hne
    have hne' : (s, t) ≠ (0, 0) := fun h0 => hne (by simp_all)
    apply h s t hne'
    rw [Rat.smul_def, Rat.smul_def] at hst
    have : (s : ℝ) * (√3 * S) = -((t : ℝ) * (8 * G)) := by linarith
    have h2 := congrArg (· ^ 2) this
    simp only [mul_pow, neg_sq, sqrt_three_sq] at h2
    linarith
  · intro h u v huv h0
    have h2 : ((u : ℝ) * (√3 * S)) ^ 2 = ((v : ℝ) * (8 * G)) ^ 2 := by
      simp only [mul_pow, sqrt_three_sq]; linarith
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp h2 with h3 | h3
    · have := h u (-v) (by rw [Rat.smul_def, Rat.smul_def]; push_cast; linarith)
      apply huv; simp [this.1, neg_eq_zero.mp this.2]
    · have := h u v (by rw [Rat.smul_def, Rat.smul_def]; linarith)
      apply huv; simp [this.1, this.2]

end QOU.Transcendental.Bridges.Periods.ClausenPiThird
