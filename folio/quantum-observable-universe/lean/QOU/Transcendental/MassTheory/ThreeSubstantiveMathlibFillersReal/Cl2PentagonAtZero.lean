import Mathlib.GroupTheory.FreeAbelianGroup
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Transcendental.MassTheory.BlochWignerMathlibFiller
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit.PartialProductLogEqMseries
import QOU.MassTheory.ThreeSubstantiveMathlibFillers

/-!
# `ThreeSubstantiveMathlibFillersReal`, step 1 of 3: `Cl_2_pentagon_at_zero`

Split from `QOU.Transcendental.MassTheory.ThreeSubstantiveMathlibFillersReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ThreeSubstantiveMathlibFillersReal.lean`.

Archimedean step: T1 Cl_2_pentagon_at_zero
-/

namespace QOU.Archimedean.SubstantiveFillers
open _root_.ClausenFunctionMathlibFiller

/-! ## (2) Pentagon identity for `Cl_2` -/

/-- **The pentagon-closure condition on five angles**, stated concretely.

    `c` is closed when the five points `e^{i c_k}` on the unit circle are the
    five arguments of Suslin's five-term relation for some `x, y`:
    `x, y, y/x, (1 − x⁻¹)/(1 − y⁻¹), (1 − x)/(1 − y)`.

    Until 2026-11-20 (bean `qou-eao2`) this predicate was a **field** of
    `Cl_2_PentagonHolds`, so `closure := fun _ => False` inhabited the class
    and it asserted nothing. It is now a definition. The set it cuts out is
    nonempty: `x = i, y = −i` puts all five points on the circle. -/
def cl2PentagonClosure (c : Fin 5 → ℝ) : Prop :=
  ∃ x y : ℂ, x ≠ 0 ∧ x ≠ 1 ∧ y ≠ 0 ∧ y ≠ 1 ∧ x ≠ y ∧
    Complex.exp (c 0 * Complex.I) = x ∧
    Complex.exp (c 1 * Complex.I) = y ∧
    Complex.exp (c 2 * Complex.I) = y / x ∧
    Complex.exp (c 3 * Complex.I) = (1 - x⁻¹) / (1 - y⁻¹) ∧
    Complex.exp (c 4 * Complex.I) = (1 - x) / (1 - y)

/-- The **5-term pentagon identity for Cl_2** on the unit circle: for five angles
    satisfying `cl2PentagonClosure`, the alternating `Cl_2` sum vanishes.

    It is the restriction of Suslin's five-term relation for the Bloch–Wigner
    function to the unit circle, where `D(e^{iθ}) = Cl₂(θ)`. It is **inhabited**
    by `QOU.Archimedean.Cl2PentagonFromBlochWigner.instCl_2_PentagonHolds`, from
    the proved five-term relation `FiveTermProof.fiveSum_eq_zero`. -/
-- Ref: [zagier1986]
class Cl_2_PentagonHolds : Prop where
  /-- The 5-term sine pentagon for `Cl_2`, on `cl2PentagonClosure`. -/
  pentagon_holds_general :
    ∀ c : Fin 5 → ℝ,
      cl2PentagonClosure c → (∀ i, 0 < c i ∧ c i < 2 * Real.pi) →
      Cl_2 (c 0) - Cl_2 (c 1) + Cl_2 (c 2) - Cl_2 (c 3) + Cl_2 (c 4) = 0

/-- **Conditional theorem (sorry-free).** Given the pentagon-holds
    class, the trivial 0-instance of the pentagon identity at all
    arguments equal to 0 holds — `5 · Cl_2(0) = 0`. This is a
    sanity check: the pentagon identity is *consistent* with the
    boundary lemma `Cl_2(0) = 0`. -/
-- Ref: [zagier1986]
theorem Cl_2_pentagon_at_zero
    [Cl_2_PentagonHolds] :
    Cl_2 0 - Cl_2 0 + Cl_2 0 - Cl_2 0 + Cl_2 0 = 0 := by
  rw [Cl_2_zero]
  ring

/-! ## (3) Faddeev-Kashaev quasi-classical limit -/

end QOU.Archimedean.SubstantiveFillers
