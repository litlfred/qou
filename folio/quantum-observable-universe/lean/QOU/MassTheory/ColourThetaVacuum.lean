/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-!
# QOU.MassTheory.ColourThetaVacuum — the proton constant read as the classical colour theta web

Owner card 2026-12-26 10:25:53Z, *"Yes, Lean class, no instance"*. Audit
`docs/audits/2026-12-25-proton-twelve-colour-theta-reading.md` (PR #19227). Bean qou-694w.

In Kuperberg's `A₂` spider (Kuperberg 1996, *Spiders for rank 2 Lie algebras*, arXiv:q-alg/9712003)
a closed colour loop evaluates to `[3]` and a bigon reduces to `−[2]` times an edge. The
colour-singlet baryon web is the theta graph, a bigon closed into a loop, so it evaluates to
`θ = −[2]·[3]`.

* `A2SpiderRelations`: the two web relations, as data over a commutative ring with `q` invertible
  (`q * qi = 1`); no field, no division.
* `theta_eq`: the theta web is `−[2][3]`, as a Laurent polynomial `−(q³ + 2q + 2q⁻¹ + q⁻³)`; its
  Laurent constant term is `0` (`theta_laurent`).
* `theta_classical`: at the classical point `q = qi = 1` it is `−6`, and `2 θ(1) = −12`.
* `ColourThetaVacuum`: the **named hypothesis** that the proton constant (the mass at zero readout,
  `ProtonConstantNoGo.OffsetRelation.at_zero`) is the cover ratio `2` times the classical colour
  theta value times `m_e`. **No instance is declared.** From it the constant is `−12 m_e`
  (`constant_of_vacuum`).

* `oneDim_eval_of_balanced`, `singlet_reading_V_cube`: a one-dimensional channel sends each
  crossing to a unit `λ` and its inverse to `λ⁻¹`, so a braid word with exponent sum `0` acts as `1`.
  The proton word `V³ = (σ₀σ₁⁻¹)³` has exponent sum `0`, so its colour-singlet reading is `θ(q)` for
  every `q`, not only at `q = 1` (owner card 2026-12-26 11:06:50Z, *"Yes, add to PR 19745"*).
  Caveat: `V²` (the figure-eight word) has exponent sum `0` too, so this channel alone does not
  separate the proton from the muon; that rests on the muon having no colour web.

Nothing here says why the classical value multiplies `m_e`: that is the open step. A colourless
particle has no colour web and so no such constant. The trace no-go on the three-strand Hecke
algebra (thread "Find a new proton mass-ratio formula", `ProtonTraceNoGo`) shows that within traces
a constant fixed for every `q` with no muon constant can live only at the classical point; this file
does not restate its lemmas. No measured value.
-/

namespace QOU.MassTheory.ColourTheta

variable {R : Type*} [CommRing R]

/-- The quantum integer `[2] = q + q⁻¹`. -/
def qint2 (q qi : R) : R := q + qi

/-- The quantum integer `[3] = q² + 1 + q⁻²`. -/
def qint3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Kuperberg's `A₂` web relations for a closed loop and a bigon, as evaluations in `R`. -/
structure A2SpiderRelations (q qi : R) where
  /-- Value of a closed oriented colour loop. -/
  loop : R
  /-- Factor by which a bigon reduces to a single edge. -/
  bigon : R
  loop_eq : loop = qint3 q qi
  bigon_eq : bigon = -qint2 q qi

/-- The theta web: a bigon closed into a loop. -/
def A2SpiderRelations.theta {q qi : R} (W : A2SpiderRelations q qi) : R := W.bigon * W.loop

/-- **The colour-singlet theta web is `−[2][3]`.** -/
theorem theta_eq {q qi : R} (W : A2SpiderRelations q qi) :
    W.theta = -(qint2 q qi * qint3 q qi) := by
  unfold A2SpiderRelations.theta; rw [W.loop_eq, W.bigon_eq]; ring

/-- As a Laurent polynomial, `θ = −(q³ + 2q + 2q⁻¹ + q⁻³)`: no constant term. -/
theorem theta_laurent {q qi : R} (hqi : q * qi = 1) (W : A2SpiderRelations q qi) :
    W.theta = -(q ^ 3 + 2 * q + 2 * qi + qi ^ 3) := by
  rw [theta_eq]; unfold qint2 qint3
  linear_combination (-(q + qi)) * hqi

/-- The spider relations at the classical point `q = qi = 1`. -/
def classical : A2SpiderRelations (1 : R) 1 :=
  ⟨qint3 1 1, -qint2 1 1, rfl, rfl⟩

/-- **Classical value:** `θ(1) = −6` and `2 θ(1) = −12`. -/
theorem theta_classical : (classical : A2SpiderRelations (1 : R) 1).theta = -6 ∧
    2 * (classical : A2SpiderRelations (1 : R) 1).theta = -12 := by
  have h : (classical : A2SpiderRelations (1 : R) 1).theta = -6 := by
    rw [theta_eq]; unfold qint2 qint3; norm_num
  exact ⟨h, by rw [h]; norm_num⟩

/-- **Named hypothesis (no instance).** The proton's constant `P₀` (its mass at zero readout) is the
cover ratio `2` times the classical colour theta value times `m_e`. -/
class ColourThetaVacuum (mE P₀ : R) : Prop where
  vacuum : P₀ = 2 * (classical : A2SpiderRelations (1 : R) 1).theta * mE

/-- Under the hypothesis the constant is `−12 m_e`. -/
theorem constant_of_vacuum (mE P₀ : R) [ColourThetaVacuum mE P₀] : P₀ = -12 * mE := by
  rw [ColourThetaVacuum.vacuum (mE := mE) (P₀ := P₀), (theta_classical (R := R)).1]; ring

/-! ### One-dimensional channels and the proton word -/

/-- A braid word as a list of crossings; `true` is a positive crossing, `false` a negative one
(the strand index plays no role in a one-dimensional channel). -/
abbrev Word := List (ℕ × Bool)

/-- Reading of a word in a one-dimensional channel: crossing `↦ λ`, inverse `↦ λi`. -/
def oneDimEval (lam lami : R) : Word → R
  | [] => 1
  | (_, true) :: w => lam * oneDimEval lam lami w
  | (_, false) :: w => lami * oneDimEval lam lami w

/-- Exponent sum of a word. -/
def expSum : Word → ℤ
  | [] => 0
  | (_, true) :: w => expSum w + 1
  | (_, false) :: w => expSum w - 1

/-- Positive and negative crossings factor: the reading is `λ^p · λi^n`. -/
theorem oneDimEval_eq (lam lami : R) :
    ∀ w : Word, oneDimEval lam lami w =
      lam ^ (w.countP (fun c => c.2 = true)) * lami ^ (w.countP (fun c => c.2 = false))
  | [] => by simp [oneDimEval]
  | (_, true) :: w => by
      simp only [oneDimEval, List.countP_cons, oneDimEval_eq lam lami w]
      simp; ring
  | (_, false) :: w => by
      simp only [oneDimEval, List.countP_cons, oneDimEval_eq lam lami w]
      simp; ring

theorem expSum_eq : ∀ w : Word,
    expSum w = (w.countP (fun c => c.2 = true) : ℤ) - (w.countP (fun c => c.2 = false) : ℤ)
  | [] => by simp [expSum]
  | (_, true) :: w => by simp only [expSum, List.countP_cons, expSum_eq w]; simp; ring
  | (_, false) :: w => by simp only [expSum, List.countP_cons, expSum_eq w]; simp; ring

/-- **A balanced word acts as `1` in any one-dimensional channel.** -/
theorem oneDim_eval_of_balanced {lam lami : R} (h : lam * lami = 1) {w : Word}
    (hw : expSum w = 0) : oneDimEval lam lami w = 1 := by
  rw [oneDimEval_eq]
  have hc : w.countP (fun c => c.2 = true) = w.countP (fun c => c.2 = false) := by
    rw [expSum_eq] at hw; omega
  rw [hc, ← mul_pow, h, one_pow]

/-- The proton word `V³ = (σ₀σ₁⁻¹)³`. -/
def vCube : Word := [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)]

/-- The figure-eight word `V² = (σ₀σ₁⁻¹)²`. -/
def vSquare : Word := [(0, true), (1, false), (0, true), (1, false)]

theorem expSum_vCube : expSum vCube = 0 := by decide
theorem expSum_vSquare : expSum vSquare = 0 := by decide

/-- **Singlet reading of the proton word.** If each crossing acts on the colour-singlet channel by a
unit `λ`, the channel reads `V³` (closed by the two `ε` vertices) as the theta web itself, for every
`q`. -/
theorem singlet_reading_V_cube {q qi lam lami : R} (W : A2SpiderRelations q qi)
    (h : lam * lami = 1) : oneDimEval lam lami vCube * W.theta = -(qint2 q qi * qint3 q qi) := by
  rw [oneDim_eval_of_balanced h expSum_vCube, one_mul, theta_eq]

/-- The same holds for `V²`: a one-dimensional channel does not separate the two words. -/
theorem singlet_reading_V_square {q qi lam lami : R} (W : A2SpiderRelations q qi)
    (h : lam * lami = 1) : oneDimEval lam lami vSquare * W.theta = W.theta := by
  rw [oneDim_eval_of_balanced h expSum_vSquare, one_mul]

end QOU.MassTheory.ColourTheta
