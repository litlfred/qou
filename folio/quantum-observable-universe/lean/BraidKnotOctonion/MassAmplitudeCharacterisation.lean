/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.MarkovQuotientCounit
import HeckeTemperleyLieb.JonesNormalisation

/-!
# Mass = |tr_M| as a conditional theorem: what has to be assumed

Bean `qou-mlun` records that `singleLevelMass` (`MarkovQuotientCounit`) is a **definition**:
nothing in the corpus derives "mass equals the modulus of the Markov trace".  This file does
not derive it either.  It does the next honest thing: it states the equality as a theorem
whose hypotheses are named, so that the unproved part of the claim is visible and small.

## The theorem

Let `T` be any family of linear functionals on the Hecke tower (`HeckeCoset.MarkovTraceFamily`)
with some Markov parameter `z`, and suppose the Jones normalisation of `T` is invariant under
positive Markov stabilisation, `q⁻²·[2]_q·z = 1`.  Then for every `n` and every `x`,

    |T.tr n x| = singleLevelMass n x  (= |wtrace n x|).

The proof is two results already on `main`, composed:

* `JonesNormalisation.stab_pos_iff_conventionD`: the stabilisation identity holds iff
  `z (q² + 1) = q³`, so `z` is **forced** to convention D, not chosen;
* `SeminormalRep.eq_wtrace_of_markov`: at `z_D`, every Markov trace family is the
  Ocneanu-weighted seminormal trace `wtrace` (Ocneanu uniqueness).

## What is assumed, and what is not

Read as a statement about mass, the theorem says: **if** the mass of a braid word is the
modulus of an amplitude `A`, **and** `A` is

* (M1) linear on the Hecke algebra (superpositions of words add amplitudes),
* (M2) normalised, `A(1) = 1`,
* (M3) invariant under conjugation and under adding an idle strand (Markov I and
  consistency along the tower),
* (M4) multiplied by a fixed `z` under adding a crossing on a new strand (Markov II),
* (M5) such that the Jones-normalised amplitude is a link invariant under that move,

**then** the mass is `singleLevelMass`, with no freedom left: neither `z` nor the trace can
be adjusted.  (M1)-(M4) are the fields of `MarkovTraceFamily`; (M5) is the hypothesis
`hstab`.

**Not derived here, and still open in `qou-mlun`:** why the mass should be the *modulus of a
linear amplitude* at all.  That modelling step is the whole remaining content of the
Reading.  The theorem is a reduction, not a derivation: it moves the gap from "the specific
functional `|tr_M|`" to "mass is `|A|` for some link-invariant linear amplitude `A`".

Two facts this file does **not** use, recorded because they are easy to reach for:

* no Hopf or weak-Hopf counit: `MarkovQuotientCounit.no_algHom_eq_quotTrace` rules out the
  trace being a bialgebra counit on `H_n/rad`, so the counit route to (M1)-(M4) is closed;
* no "modulus = bar-even" identity: that sentence was excised by the owner on 2026-11-15.

Everything except the final `abs` is stated over a generic field (AGENTS.md §7c); only
`abs_tr_eq_singleLevelMass_of_stab` is over `ℝ`, because the modulus needs an order.  No measured value enters.

-- Ref: [jones1987] V. F. R. Jones, Hecke algebra representations of braid groups and link
--   polynomials, Ann. of Math. 126 (1987) 335-388, §5 (Ocneanu trace, uniqueness) and §6
--   (the invariant is a Markov-normalised trace).
-/

namespace QOU.SchurWeyl.MassAmplitudeCharacterisation

open QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.TraceQuotGeneric
open QOU.SchurWeyl.MarkovQuotientCounit QOU.QBeta.TemperleyLiebTower QOU.QBeta

section Generic

variable {K : Type*} [Field K]

/-- **Link invariance forces the Markov parameter to convention D.**  A Markov trace family
whose Jones normalisation survives positive stabilisation has `z = q³/(q²+1)`. -/
theorem markovParam_eq_conventionD_of_stab {q z : K} (hq0 : q ≠ 0)
    (hstab : (q⁻¹) ^ 2 * (q + q⁻¹) * z = 1) :
    z = q ^ 3 / (q ^ 2 + 1) := by
  rw [← Ring.inverse_eq_inv'] at hstab
  have h := JonesNormalisation.z_eq_mul_inverse q z hq0.isUnit
    ((JonesNormalisation.stab_pos_iff_conventionD q z hq0.isUnit).mp hstab)
  rwa [Ring.inverse_eq_inv', ← div_eq_mul_inv] at h

/-- **Every link-invariant Markov amplitude is the Ocneanu trace.**  For any Markov trace
family `T` on the Hecke tower whose Jones normalisation is invariant under positive
stabilisation, `T` agrees with `wtrace` on every level. -/
theorem tr_eq_wtrace_of_stab {q z : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q)
    (T : HeckeCoset.MarkovTraceFamily K q q⁻¹ z)
    (hstab : (q⁻¹) ^ 2 * (q + q⁻¹) * z = 1) (n : ℕ) (x : Hecke K q q⁻¹ n) :
    T.tr n x = wtrace q hq0 hq2 n x := by
  have hz := markovParam_eq_conventionD_of_stab hq0 hstab
  subst hz
  exact eq_wtrace_of_markov q hq0 hq2 (hq21_of_notRootOfUnity hq2)
    (hgen_of_notRootOfUnity hq2) T n x

/-- **Non-vacuity: the hypotheses are satisfiable.**  `z_D` satisfies the stabilisation
identity, and the Ocneanu trace is a Markov trace family at `z_D`
(`ocneanuMarkovTrace`), so the theorems here apply to at least one amplitude and, by
uniqueness, to exactly one. -/
theorem stab_holds_at_conventionD {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) :
    (q⁻¹) ^ 2 * (q + q⁻¹) * (q ^ 3 / (q ^ 2 + 1)) = 1 := by
  have h := (JonesNormalisation.stab_pos_iff_conventionD q _ hq0.isUnit).mpr
    (div_mul_cancel₀ (q ^ 3) (hq21_of_notRootOfUnity hq2))
  rwa [Ring.inverse_eq_inv'] at h

end Generic

section Mass

/-- **Mass = |tr_M|, conditional on the named hypotheses (M1)-(M5).**  If the mass of `x` is
the modulus of a link-invariant Markov amplitude `T`, it equals `singleLevelMass`.  Over `ℝ`
only because the modulus needs an order. -/
theorem abs_tr_eq_singleLevelMass_of_stab {q z : ℝ} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q)
    (T : HeckeCoset.MarkovTraceFamily ℝ q q⁻¹ z)
    (hstab : (q⁻¹) ^ 2 * (q + q⁻¹) * z = 1) (n : ℕ) (x : Hecke ℝ q q⁻¹ n) :
    |T.tr n x| = singleLevelMass hq0 hq2 n
      (x : QOU.QBeta.MarkovTraceQuotient.TraceQuot (wtrace q hq0 hq2 n)
        (wtrace_cyclic q hq0 hq2 n)) := by
  rw [singleLevelMass_mk, tr_eq_wtrace_of_stab hq0 hq2 T hstab n x]

end Mass

end QOU.SchurWeyl.MassAmplitudeCharacterisation
