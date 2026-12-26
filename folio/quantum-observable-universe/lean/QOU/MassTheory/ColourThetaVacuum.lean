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

end QOU.MassTheory.ColourTheta
