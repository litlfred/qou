import QOU.Transcendental.StandardModel.NeutronOuterRadiativeCorrection
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The outer dressing of neutron decay near the electron endpoint

Bean `qou-lpih` (`OuterRadiativeDressingClass`). The conjecture says that at every electron energy
the photon dressing equals `(α/2π)·g(E, E_m)`, `g` Sirlin's first-order function. This file proves
`g(E, E_m) → −∞` as `E → E_m` from below. The consequences are in the modules below, one
archimedean statement in each:

* `DressedRate`: for every `α > 0` the factor `1 + (α/2π)·g` is negative at some energy.
* `NoNonnegDressing`: so a rate factor that is non-negative everywhere is not the formula at every
  energy. The conjecture, read as an identity at every energy, is false; it can hold to first order
  in `α` only.
* `ClassInhabited`: the Lean class has an instance whose dressing is the formula by definition.
* `EmissionIntegral`: the coefficient of the endpoint logarithm is the angular integral of the
  radiation of a charge that starts to move. This piece needs emitted photons only.
* `EmissionUnbounded`: emission alone is not a finite correction.
* `SoftFactor`: the exponentiated factor is positive and has the endpoint logarithm at first order.

Archimedean step: T3 sirlinG_tendsto_atBot

No measured value enters.

-- Ref: [sirlin1967] A. Sirlin, Phys. Rev. 164 (1967) 1767–1775.
-- Ref: [leitner2026] docs/audits/2026-12-23-neutron-beta-corrections.md
-/

namespace QOU.StandardModel.NeutronOuterDressingEndpoint

open QOU.StandardModel.NeutronOuterRadiativeCorrection Filter Topology Set

/-- The electron speed at total energy `E` (units of `m_e`). -/
noncomputable def speed (E : ℝ) : ℝ := Real.sqrt (E ^ 2 - 1) / E

/-- The coefficient of the endpoint logarithm. -/
noncomputable def logCoeff (E : ℝ) : ℝ := 4 * (artanh (speed E) / speed E - 1)

/-- The part of `g` other than the logarithm and the Spence term. -/
noncomputable def regular (M Em E : ℝ) : ℝ :=
  3 * Real.log M - 3 / 4 + logCoeff E * ((Em - E) / (3 * E) - 3 / 2)
    + artanh (speed E) / speed E *
      (2 * (1 + speed E ^ 2) + (Em - E) ^ 2 / (6 * E ^ 2) - 4 * artanh (speed E))

/-- **`g(E, E_m) → −∞` at the endpoint.** The logarithm has a positive coefficient, the Spence term
is not positive and the rest is continuous. -/
theorem sirlinG_tendsto_atBot (M : ℝ) {Em : ℝ} (hEm : 1 < Em) :
    Tendsto (sirlinG M Em) (𝓝[<] Em) atBot := by
  have speed_pos : ∀ {E : ℝ}, 1 < E → 0 < speed E := fun hE =>
    div_pos (Real.sqrt_pos.2 (by nlinarith)) (by linarith)
  have speed_lt_one : ∀ {E : ℝ}, 1 < E → speed E < 1 := by
    intro E hE
    rw [speed, div_lt_one (by linarith), Real.sqrt_lt' (by linarith)]
    linarith
  have spenceL_nonpos : ∀ {x : ℝ}, 0 ≤ x → x ≤ 1 → spenceL x ≤ 0 := by
    intro x h0 h1
    unfold spenceL
    rw [intervalIntegral.integral_of_le h0]
    refine MeasureTheory.setIntegral_nonpos measurableSet_Ioc fun t ht => ?_
    exact div_nonpos_of_nonpos_of_nonneg
      (Real.log_nonpos (by linarith [ht.2]) (by linarith [ht.1])) ht.1.le
  have lt_artanh : ∀ {b : ℝ}, 0 < b → b < 1 → b < artanh b := by
    intro b h0 h1
    have hs := Real.hasSum_log_sub_log_of_abs_lt_one (x := b) (by rw [abs_of_pos h0]; exact h1)
    have hl : artanh b = (Real.log (1 + b) - Real.log (1 - b)) / 2 := by
      rw [artanh, Real.log_div (by linarith) (by linarith)]
    have h2 := sum_le_hasSum (Finset.range 2) (fun i _ => by positivity) hs
    norm_num [Finset.sum_range_succ] at h2
    rw [hl]
    nlinarith [pow_pos h0 3]
  have logCoeff_pos : 0 < logCoeff Em := by
    have hE := hEm
    have h0 := speed_pos hE
    have := (one_lt_div h0).2 (lt_artanh h0 (speed_lt_one hE))
    unfold logCoeff; linarith
  have sirlinG_eq : ∀ E, sirlinG M Em E = regular M Em E
      + 4 / speed E * spenceL (2 * speed E / (1 + speed E))
      + logCoeff E * Real.log (2 * (Em - E)) := by
    intro E
    simp only [sirlinG, regular, logCoeff, speed]; ring
  have hs : ContinuousAt speed Em := by
    have hE := hEm
    unfold speed
    exact (Real.continuous_sqrt.continuousAt.comp (by fun_prop)).div continuousAt_id (by linarith)
  have ha : ContinuousAt (fun x => artanh (speed x)) Em := by
    have hE := hEm
    have h0 := speed_pos hE
    have h1 := speed_lt_one hE
    have hc := hs
    unfold artanh
    refine ContinuousAt.div_const (ContinuousAt.log ?_ ?_) 2
    · exact (continuousAt_const.add hc).div (continuousAt_const.sub hc) (by linarith)
    · exact (div_pos (by linarith) (by linarith)).ne'
  have logCoeff_cont : ContinuousAt logCoeff Em := by
    unfold logCoeff
    exact continuousAt_const.mul ((ha.div hs (speed_pos hEm).ne').sub continuousAt_const)
  have regular_cont : ContinuousAt (regular M Em) Em := by
    have hE0 : Em ≠ 0 := by linarith
    unfold regular
    refine (continuousAt_const.add (logCoeff_cont.mul ?_)).add
      ((ha.div hs (speed_pos hEm).ne').mul ?_)
    · exact ((continuousAt_const.sub continuousAt_id).div (by fun_prop) (by simpa using hE0)).sub
        continuousAt_const
    · refine ((continuousAt_const.mul (continuousAt_const.add (hs.pow 2))).add ?_).sub
        (continuousAt_const.mul ha)
      exact ((continuousAt_const.sub continuousAt_id).pow 2).div (by fun_prop) (by simpa using hE0)
  have hlog : Tendsto (fun E => Real.log (2 * (Em - E))) (𝓝[<] Em) atBot := by
    refine Real.tendsto_log_nhdsGT_zero.comp (tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩)
    · have : Tendsto (fun E : ℝ => 2 * (Em - E)) (𝓝 Em) (𝓝 (2 * (Em - Em))) :=
        (by fun_prop : Continuous fun E : ℝ => 2 * (Em - E)).tendsto Em
      rw [sub_self, mul_zero] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with E hE
      have : E < Em := hE
      simp only [mem_Ioi]; linarith
  have h1 : Tendsto (fun E => logCoeff E * Real.log (2 * (Em - E))) (𝓝[<] Em) atBot :=
    (logCoeff_cont.tendsto.mono_left nhdsWithin_le_nhds).pos_mul_atBot
      logCoeff_pos hlog
  have h2 := (regular_cont.tendsto.mono_left
    (nhdsWithin_le_nhds (s := Iio Em))).add_atBot h1
  refine tendsto_atBot_mono' _ ?_ h2
  filter_upwards [Ioo_mem_nhdsLT hEm] with E hE
  have h0 := speed_pos hE.1
  have hl := speed_lt_one hE.1
  have hsp : 4 / speed E * spenceL (2 * speed E / (1 + speed E)) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (by positivity)
      (spenceL_nonpos (by positivity) ((div_le_one (by linarith)).2 (by linarith)))
  rw [sirlinG_eq]; linarith

end QOU.StandardModel.NeutronOuterDressingEndpoint
