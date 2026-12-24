import QOU.Transcendental.QCalculus.FaddeevCompactCurve.RatioConst

/-!
# Faddeev–Volkov rigidity against a compact-curve function class

Categorify audit 2026-11-15, item 3. Uniqueness of the Faddeev quantum dilogarithm has the
same shape as Bloch–Wigner rigidity (PR #7946) with `ℙ¹` replaced by the elliptic curve
`E = ℂ/⟨ib, i/b⟩`: the solution set is a torsor under the doubly periodic functions, and the
one analytic axiom is that such functions in the class are constant (`H⁰(E, O) = ℂ`).

* `CompactCurveClass bas`: members are continuous, and lattice-periodic members are constant.
* `ratio_const`: if the ratio of two `FaddeevPhi` solutions lies in the class, it is constant.
  Both periods are **derived** (`periodic_b_of_continuous`, `periodic_binv_of_continuous`).
* `entireClass`: the holomorphic instance (Liouville, `const_of_doublyPeriodic`).
  `ratio_const_of_entire` needs neither the nowhere-zero hypothesis nor the separate `i/b`
  period that `FaddeevRigidityReduction.uniqueUpToScalar_of_entire` takes.

**What this does not do.** It does not prove that the ratio for the concrete `Φ_b` lies in any
class (for `entireClass` that is `hratio`, bean `qou-cons`, which `RigidityReductionScope`
shows is equivalent to the conclusion there). It moves the analysis to that one membership
statement. A bounded-meromorphic instance (`BoundedMeromorphicLiouville`) and the algebraic
function field of `E` are natural further instances, not built here.

-- Ref: [leitner2026] /mnt/project-files/qou-categorify-audit/analytic-steps-ranked-2026-11-15.md item 3

The earlier steps of this file are a chain of modules under `FaddeevCompactCurve/`, one
archimedean step each (issue #12834).

Archimedean step: T3 ratio_const_of_entire
-/
open Complex Module
open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.Mathlib.FaddeevRatioPeriodic

namespace QOU.QBeta.FaddeevCompactCurve

/-- **The holomorphic instance** (Liouville): entire functions. -/
def entireClass (bas : Basis (Fin 2) ℝ ℂ) : CompactCurveClass bas where
  mem f := Differentiable ℂ f
  continuous_of_mem _ hf := hf.continuous
  const_of_periodic _ hf hper :=
    DoublyPeriodicLiouville.const_of_doublyPeriodic hf hper

/-- The entire instance recovers the reduction: an entire ratio of two solutions is constant,
with **both** periods derived (compare `FaddeevRigidityReduction.uniqueUpToScalar_of_entire`,
which takes the `i/b`-period as a hypothesis and needs `Φ` nowhere zero). -/
theorem ratio_const_of_entire {b : ℂ} {Φ Ψ : ℂ → ℂ} (hΦ : FaddeevPhi b Φ)
    (hΨ : FaddeevPhi b Ψ) {bas : Basis (Fin 2) ℝ ℂ} (hb0 : bas 0 = I * b) (hb1 : bas 1 = I / b)
    (hr : Differentiable ℂ (fun z => Ψ z / Φ z)) :
    ∃ c, ∀ z, Ψ z / Φ z = c :=
  ratio_const hΦ hΨ hb0 hb1 (entireClass bas) hr

end QOU.QBeta.FaddeevCompactCurve
