/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.MarkovQuotientCounit
import HeckeTemperleyLieb.JonesNormalisation

/-!
# The single-level mass is the only link-invariant linear amplitude

Let `T` be any family of linear functionals on the Hecke tower (`HeckeCoset.MarkovTraceFamily`)
with some Markov parameter `z`, and suppose the Jones normalisation of `T` is invariant under
positive Markov stabilisation, `q⁻²·[2]_q·z = 1`.  Then for every `n` and every `x`,

    T.tr n x = singleLevelMass n x  (= wtrace n x).

The proof composes two results:

* `JonesNormalisation.stab_pos_iff_conventionD`: the stabilisation identity holds iff
  `z (q² + 1) = q³`, so `z` is **forced** to convention D, not chosen;
* `SeminormalRep.eq_wtrace_of_markov`: at `z_D`, every Markov trace family is the
  Ocneanu-weighted seminormal trace `wtrace` (Ocneanu uniqueness).

So an amplitude `A` of braid words is `singleLevelMass` as soon as it is

* (M1) linear on the Hecke algebra (superpositions of words add amplitudes),
* (M2) normalised, `A(1) = 1`,
* (M3) invariant under conjugation and under adding an idle strand (Markov I and
  consistency along the tower),
* (M4) multiplied by a fixed `z` under adding a crossing on a new strand (Markov II),
* (M5) such that the Jones-normalised amplitude is a link invariant under that move.

(M1)-(M4) are the fields of `MarkovTraceFamily`; (M5) is the hypothesis `hstab`.  Divided by
`[2]^n`, the mass of `def:mass-identity` is the Markov trace, which has these properties: on the Frobenius algebra
`V^{⊗n} ⊗ (V^{⊗n})*` the mass of the cycle that names an operator is its closed trace
(`MathlibExt.InternalEndFrobenius.mass_is_closed_trace`), and for a braid this is `[2]^n` times the
Markov trace (`BraidKnotOctonion.BraidMassTrace.mass_eq_markov`).

No Hopf or weak Hopf counit is used: `MarkovQuotientCounit.no_algHom_eq_quotTrace` rules out the
trace being a bialgebra counit on `H_n/rad`.  No order and no absolute value enters.

-- Ref: [jones1987] V. F. R. Jones, Hecke algebra representations of braid groups and link
--   polynomials, Ann. of Math. 126 (1987) 335-388, §5 (Ocneanu trace, uniqueness) and §6
--   (the invariant is a Markov-normalised trace).
-/

namespace QOU.SchurWeyl.MassAmplitudeCharacterisation

open QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.TraceQuotGeneric
open QOU.SchurWeyl.MarkovQuotientCounit QOU.QBeta.TemperleyLiebTower QOU.QBeta

section Generic

variable {K : Type*} [CommRing K]

/-- **Link invariance forces the Markov parameter to convention D.**  A Markov trace family
whose Jones normalisation survives positive stabilisation has `z = q³ · (q² + 1)⁻¹`. -/
theorem markovParam_eq_conventionD_of_stab {q z : K} (hq0 : IsUnit q)
    (hstab : (Ring.inverse q) ^ 2 * (q + Ring.inverse q) * z = 1) :
    z = q ^ 3 * Ring.inverse (q ^ 2 + 1) :=
  JonesNormalisation.z_eq_mul_inverse q z hq0
    ((JonesNormalisation.stab_pos_iff_conventionD q z hq0).mp hstab)

/-- **Every link-invariant Markov amplitude is the Ocneanu trace.**  For any Markov trace
family `T` on the Hecke tower whose Jones normalisation is invariant under positive
stabilisation, `T` agrees with `wtraceOf` on every level. -/
theorem tr_eq_wtrace_of_stab {q qi z : K} (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q)
    (hq21 : IsUnit (q ^ 2 + 1)) (hgen : ∀ i : ℕ, 0 < i → IsUnit (1 - (q ^ 2 : K) ^ i))
    (T : HeckeCoset.MarkovTraceFamily K q qi z)
    (hstab : (Ring.inverse q) ^ 2 * (q + Ring.inverse q) * z = 1) (n : ℕ) (x : Hecke K q qi n) :
    T.tr n x = wtraceOf q qi hqi hq2 n x := by
  have hz := markovParam_eq_conventionD_of_stab (IsUnit.of_mul_eq_one (a := q) qi hqi) hstab
  subst hz
  exact eq_wtraceOf_of_markov q qi hqi hq2 hq21 hgen T n x

/-- **Non-vacuity: the hypotheses are satisfiable.**  `z_D` satisfies the stabilisation
identity, and the Ocneanu trace is a Markov trace family at `z_D`
(`ocneanuMarkovTraceOf`), so the theorems here apply to at least one amplitude and, by
uniqueness, to exactly one. -/
theorem stab_holds_at_conventionD {q : K} (hq0 : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1)) :
    (Ring.inverse q) ^ 2 * (q + Ring.inverse q) * (q ^ 3 * Ring.inverse (q ^ 2 + 1)) = 1 :=
  (JonesNormalisation.stab_pos_iff_conventionD q _ hq0).mpr (by
    unfold IsConventionD
    rw [mul_assoc, Ring.inverse_mul_cancel _ hq21, mul_one])

end Generic

section Mass

/-- **Every link-invariant Markov amplitude is the single-level mass**, under the hypotheses
(M1)-(M5). -/
theorem tr_eq_singleLevelMass_of_stab {q z : ℝ} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q)
    (T : HeckeCoset.MarkovTraceFamily ℝ q q⁻¹ z)
    (hstab : (q⁻¹) ^ 2 * (q + q⁻¹) * z = 1) (n : ℕ) (x : Hecke ℝ q q⁻¹ n) :
    T.tr n x = singleLevelMass hq0 hq2 n
      (x : QOU.QBeta.MarkovTraceQuotient.TraceQuot (wtrace q hq0 hq2 n)
        (wtrace_cyclic q hq0 hq2 n)) := by
  rw [singleLevelMass_mk, wtrace_apply_eq_wtraceOf]
  exact tr_eq_wtrace_of_stab (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2)
    (hq21_of_notRootOfUnity hq2).isUnit
    (fun i hi => (sub_ne_zero.mpr (hgen_of_notRootOfUnity hq2 i hi).symm).isUnit)
    T (by simpa only [Ring.inverse_eq_inv'] using hstab) n x

end Mass

end QOU.SchurWeyl.MassAmplitudeCharacterisation
