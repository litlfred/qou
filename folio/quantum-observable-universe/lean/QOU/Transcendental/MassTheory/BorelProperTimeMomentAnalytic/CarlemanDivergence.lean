import QOU.Transcendental.MassTheory.BorelProperTimeMomentAnalytic
import QOU.MassTheory.BorelProperTimeMoment
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.PSeries

/-!
# `BorelProperTimeMomentAnalytic`, step 2 of 3: `carleman_divergence`

Split from `QOU.Transcendental.MassTheory.BorelProperTimeMomentAnalytic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 carleman_divergence
-/


namespace QOU.Archimedean.BorelProperTimeMoment

open MeasureTheory


/-- **Carleman divergence.** `Σ_k (k!)^{−1/(2k)} = ∞` (stated as
non-summability): the Carleman condition for the Stieltjes moment problem
of `{k!}` HOLDS. By the classical Carleman–Stieltjes determinacy theorem
(Simon 1998; NOT formalized in Mathlib — this lemma proves its exact
hypothesis) the problem is determinate: `e^{−s}·ds` is the UNIQUE positive
measure on `(0,∞)` with moments `{k!}`. -/
theorem carleman_divergence :
    ¬ Summable (fun k : ℕ => (k.factorial : ℝ) ^ (-(1 / (2 * (k : ℝ))))) := by
  intro hsum
  have h : Summable (fun k : ℕ => (1:ℝ) / k) := by
    refine Summable.of_nonneg_of_le (fun k => by positivity)
      (fun k => ?_) hsum
    rcases Nat.eq_zero_or_pos k with hk | hk
    · subst hk
      simp
    · exact carleman_minorant k hk
  exact Real.not_summable_one_div_natCast h

/-! ## The conditional reduction class (§3b-tax; content-bearing; NO
instance — the fields are the conjecture's two open hypotheses) -/

/-- **Conjecture carrier (primary; no instance exists or may be created).**
The binding Borel resummation kernel — the weight `K_b(s)·ds` realizing the
keystone-forced normalizer as `N(n+1) = n! = ∫ s^{n+1}·K_b(s)·ds/s` — is a
positive measure on `(0,∞)` with exactly the factorial `ds/s`-moments.
These fields are the two OPEN hypotheses that Attack A reduces the
conjecture "binding Borel variable = loop proper time" to:

* `positive` + `integrable` — the substrate resummation weight is a genuine
  positive measure (open: no corpus result establishes it; the C1 carrier
  coefficients `I(n)/n!` are NOT themselves a Stieltjes moment sequence —
  log-convexity fails at `m = 2` — so this is a statement about the
  kernel, not the coefficients);
* `moments` — its moments are the keystone-forced factorials (open: the
  keystone forces the NORMALIZER values `(n−1)!`, not that they arise as
  the moments of the substrate's own kernel).

Given both, `kernel_moments_eq_schwinger` below (proved) plus classical
Carleman–Stieltjes determinacy (`carleman_divergence` proves its
hypothesis; the theorem itself is classical, unformalized) force
`K_b(s)·ds = e^{−s}·ds` — the identification. Creating an `instance` of
this class would launder the conjecture (§Axiomatization is NOT a Proof);
none exists. -/
class BindingKernelSchwingerRepresentation (Kb : ℝ → ℝ) : Prop where
  positive : ∀ s : ℝ, 0 < s → 0 ≤ Kb s
  integrable : ∀ n : ℕ,
    IntegrableOn (fun s : ℝ => s ^ (n + 1) * Kb s / s) (Set.Ioi 0)
  moments : ∀ n : ℕ,
    ∫ s in Set.Ioi (0:ℝ), s ^ (n + 1) * Kb s / s = (n.factorial : ℝ)


end QOU.Archimedean.BorelProperTimeMoment
