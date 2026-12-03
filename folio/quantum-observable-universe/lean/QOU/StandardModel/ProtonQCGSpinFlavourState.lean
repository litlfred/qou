import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# The q-Clebsch–Gordan proton spin–flavour state (conjecture carrier)

Bean `qou-jbnv`, PR #10904. The classical axial coupling uses the `Sym³` spin–flavour
expectation `5/3`. The conjecture `ProtonQCGSpinFlavourState` says the proton state is built
with `U_q(su₂) × U_q(su₂)` Clebsch–Gordan coefficients (symmetric coproduct, quantum dimension
of spin-1/2 equal to `[2]_q = q + q⁻¹`) and an undeformed axial operator, so that its axial
expectation `G` satisfies `G · [3]_q = 3[3]_q − 4`, i.e. `G = 3 − 4/[3]_q`
(exact sympy computation, `computations/probes/ga_qcg_axial/ga_qcg_axial_probe.py`).

The class carries that hypothesis on `G` only. The theorem below derives the axial coupling
from it together with the `(2,1)` depletion `1 − [2]_q⁻²`; it does not assume its conclusion.
No instance is given: the conjecture is open.

**Caveat (2026-12-03, PR #10937).** The value `G` above is the spin-up member of the proton
doublet only. `Σᵢ σ_z⁽ⁱ⁾ τ₃⁽ⁱ⁾` is not a `q`-tensor operator, and on the spin-down member the same
construction gives `g_A = 1.21858` (−4.46 %); the doublet average is `1.24375` (−2.48 %). The
operator half of this conjecture therefore fails as stated, and it is not wired into the scorecard.
-/

namespace QOU.StandardModel.ProtonQCG

variable {R : Type*} [Field R]

/-- `[2]_q = q + q⁻¹`. -/
def qTwo (q : R) : R := q + q⁻¹

/-- `[3]_q = q² + 1 + q⁻²`. -/
def qThree (q : R) : R := q ^ 2 + 1 + q⁻¹ ^ 2

theorem qTwo_sq_sub_one (q : R) (hq : q ≠ 0) : qTwo q ^ 2 - 1 = qThree q := by
  unfold qTwo qThree; field_simp; ring

/-- **Conjecture `ProtonQCGSpinFlavourState`.** The axial spin–flavour expectation `G` of the
proton, computed in the `U_q(su₂) × U_q(su₂)` Clebsch–Gordan state, satisfies
`G · [3]_q = 3 [3]_q − 4`. -/
class ProtonQCGSpinFlavourState (q : R) where
  /-- the proton's axial spin–flavour expectation `⟨p| Σᵢ σ_z⁽ⁱ⁾ τ₃⁽ⁱ⁾ |p⟩ / ⟨p|p⟩` -/
  G : R
  /-- the q-Clebsch–Gordan value of that expectation -/
  G_mul_qThree : G * qThree q = 3 * qThree q - 4

/-- Under the conjecture, the depleted axial coupling `G · (1 − [2]_q⁻²)` equals
`(3[3]_q − 4)/[2]_q²`. -/
theorem gA_eq (q : R) (hq : q ≠ 0) (h2 : qTwo q ≠ 0) [c : ProtonQCGSpinFlavourState q] :
    c.G * (1 - (qTwo q ^ 2)⁻¹) = (3 * qThree q - 4) / qTwo q ^ 2 := by
  have h3 : qThree q = qTwo q ^ 2 - 1 := (qTwo_sq_sub_one q hq).symm
  have hG := c.G_mul_qThree
  rw [← hG, h3]
  field_simp

/-- The closed form reduces to the classical `5/3` value at `q = 1`: `3 − 4/[3]_1 = 5/3`. -/
theorem classical_limit : (3 : ℚ) - 4 / qThree (1 : ℚ) = 5 / 3 := by
  unfold qThree; norm_num

end QOU.StandardModel.ProtonQCG
