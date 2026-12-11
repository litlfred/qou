import QOU.Transcendental.MassTheory.FormCQWalkLocatedCuts.AbsBesselTermLe
import QOU.Transcendental.MassTheory.QWalkHeatKernel.HasSumExpMulExp

/-!
# Form C and q-walk series as located cuts, with explicit rates

Owner rulings 2026-11-27 (one non-constructive axiom, Lawvere `coev = 0`) and
2026-11-30 ("push coev": no theorem takes `[Coev E]`; locatedness comes from an
explicit rate). Routes three `tsum` quantities for `scripts/coev-routing-audit.py`,
route (a), without editing their defining modules:

* `deltaB2_convergesTo`: `Δ_{B₂}(q) = Σ (1 − q^{−2n})/n²` (`FormCMellinOrder.deltaB2`) is a
  located cut for `q² ≥ 1`, by the rate `2/(n+1)` of its inverse-square majorant;
* `kmsMeanCharge_located`: the KMS mean charge (`FormCThermalCharge.kmsMeanCharge`) is the
  quotient of two located cuts for `q > 1`, the numerator `Σ n·q^{−2n}` by the geometric rate
  `(1 + q^{−2})/2` and the denominator `Σ q^{−2n}` by the rate `q^{−2}`, and it equals the
  algebraic `1/(q² − 1)` (`kmsMeanCharge_eq`);
* `besselI_convergesTo`: `I_n(2t) = Σ_k t^{2k+n}/(k!(k+n)!)` (`QWalkHeatKernel.besselI`) is a
  located cut for every `t`, by the geometric rate `1/2` from `x^k/k! ≤ eˣ` at `x = 2t²`.

No `[Coev E]`, no `axiom`, no empirical value.

The earlier steps of this file are a chain of modules under `FormCQWalkLocatedCuts/`, one
archimedean step each (issue #12834).

Archimedean step: T1 besselI_convergesTo
-/

set_option autoImplicit false
namespace QOU.Transcendental.FormCQWalkLocatedCuts
open QOU.Core.CutLimit
open QOU.Transcendental.GeometricSeriesLocatedCut (convergesTo_tsum_of_abs_le_geometric)
open QOU.Transcendental.InvSquareRateLocatedCut (convergesTo_tsum_of_abs_le_inv_sq)
open scoped Nat

/-- **`I_n(2t)` is a located cut for every `t`, by the geometric rate `1/2`.** -/
theorem besselI_convergesTo (n : ℕ) (t : ℝ) :
    ConvergesTo
      (fun N => ∑ k ∈ Finset.range N, QOU.Transcendental.MassTheory.QWalkHeatKernel.besselTerm n t k)
      (QOU.Transcendental.MassTheory.QWalkHeatKernel.besselI n t) :=
  convergesTo_tsum_of_abs_le_geometric (C := |t| ^ n * Real.exp (2 * t ^ 2)) (by norm_num)
    (by norm_num) (abs_besselTerm_le n t)

end QOU.Transcendental.FormCQWalkLocatedCuts
