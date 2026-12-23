import QOU.Transcendental.Zeta.WeilPositivity.WeilPositivityOfRH
import QOU.Transcendental.Zeta.WeilPositivity
import QOU.Transcendental.Zeta.WeilPositivity.ReHalfOfWeilPositivity
import QOU.Transcendental.Zeta.WeilPositivity.ExistsUniqueWeilSum
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.SpecialFunctions.Gamma.Deligne
import Mathlib.Analysis.MellinTransform
import Mathlib.Analysis.Analytic.Order
import Mathlib.Analysis.Complex.CauchyIntegral
import QOU.Core.RiemannXiAlgebra

/-!
# `WeilPositivity`, step 3 of 3: `rh_iff_weilPositivity`

Split from `QOU.Transcendental.Zeta.WeilPositivity` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `WeilPositivity.lean`, which holds step 1.

Archimedean step: T3 rh_iff_weilPositivity
-/

namespace QOU.Transcendental.Zeta.Weil
open Complex ComplexConjugate
open scoped ComplexOrder

/-- **Weil positivity ⇒ RH**, the converse half of Weil's criterion.
Refs: A. Weil, *Sur les « formules explicites » de la théorie des nombres premiers*, Comm.
Sém. Math. Univ. Lund (1952), tome suppl., 252–265; E. Bombieri, *Remarks on Weil's quadratic
functional in the theory of prime numbers I*, Rend. Mat. Acc. Lincei (9) 11 (2000) 183–233;
A. Connes, C. Consani, *Weil positivity and trace formula, the archimedean place*, Selecta
Math. 27 (2021), arXiv:2006.13771. -/
theorem rh_of_weilPositivity (h : WeilPositivity) : RiemannHypothesis := fun _ hz ht h1 =>
  re_half_of_weilPositivity h (zeroMult_ne_zero_iff.mpr (riemannXi_eq_zero_of_zeta hz ht h1))

/-- **Weil's criterion:** the Riemann hypothesis is equivalent to Weil positivity. -/
theorem rh_iff_weilPositivity : RiemannHypothesis ↔ WeilPositivity :=
  ⟨weilPositivity_of_RH, rh_of_weilPositivity⟩

end QOU.Transcendental.Zeta.Weil
