import QOU.Transcendental.MassTheory.BalancedKernelConfluence.CarlemanConditionFactorial

/-!
# `BalancedKernelConfluence`, step 2 of 5: `stieltjesDeterminate_factorial`

Split from `QOU.Transcendental.MassTheory.BalancedKernelConfluence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedKernelConfluence.lean`.

Archimedean step: T1 stieltjesDeterminate_factorial
-/

namespace QOU.Archimedean.BalancedKernelConfluence

open MeasureTheory Filter Topology
open QOU.MathlibExt.FrechetShohat

/-- **Factorial-moment determinacy, conditional on classical Carleman.**
The Stieltjes moment problem for `{k!}` is determinate. The ONLY
unformalized input is the classical Carleman–Stieltjes theorem (the
`[CarlemanDeterminacyStieltjes]` hypothesis class, a Mathlib gap); its
divergence hypothesis is Lean-proved. -/
theorem stieltjesDeterminate_factorial [CarlemanDeterminacyStieltjes] :
    StieltjesDeterminate fun k => (k.factorial : ℝ) :=
  CarlemanDeterminacyStieltjes.determinate _
    (fun k => by exact_mod_cast k.factorial_pos)
    carlemanCondition_factorial

end QOU.Archimedean.BalancedKernelConfluence
