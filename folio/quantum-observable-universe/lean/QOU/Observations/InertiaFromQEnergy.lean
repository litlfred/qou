import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Inertia and moment of inertia read off the corpus q-energy (Conditional readings)

Corpus (`q-energy.md`): rotational term `J_q² ħ_q`, translational term `p_q² ħ_q/(2[n]_q)`,
`ħ_q = 1 − q⁻¹`. Reading the two terms as `L²/(2I)` and `p²/(2m)`:
`I_rot = 1/(2ħ_q)` and `m_n = [n]_q/ħ_q`. These are readings of the corpus formula, not derivations;
no ordering is needed (generic field, §7c). Emergent inductance already exists in the corpus
(`QOU.Core.Suq2NetworkElectrodynamics.emergentInductance`, `L_eff = γ(q)² C`), not redefined here.
-/

set_option autoImplicit false

namespace QOU.Observations.InertiaFromQEnergy

variable {K : Type*} [Field K]

def hbar (q : K) : K := 1 - q⁻¹
def qnum (n : ℕ) (q : K) : K := (q ^ n - (q ^ n)⁻¹) / (q - q⁻¹)
def mTrans (n : ℕ) (q : K) : K := qnum n q / hbar q
def Irot (q : K) : K := 1 / (2 * hbar q)

/-- Non-additivity of the translational inertia: two strands weigh `q − 1` more than twice one. -/
theorem mTrans_two_defect (q : K) (h0 : q ≠ 0) (h1 : q - 1 ≠ 0) (h2 : q ^ 2 - 1 ≠ 0) :
    mTrans 2 q - 2 * mTrans 1 q = q - 1 := by
  have hq : q - q⁻¹ ≠ 0 := by
    have : q - q⁻¹ = (q ^ 2 - 1) / q := by field_simp
    rw [this]; exact div_ne_zero h2 h0
  have hh : 1 - q⁻¹ ≠ 0 := by
    have : 1 - q⁻¹ = (q - 1) / q := by field_simp
    rw [this]; exact div_ne_zero h1 h0
  unfold mTrans qnum hbar
  field_simp
  ring

/-- Single strand: `m₁ = 2 I_rot` (both come from the same `ħ_q`; not independent evidence). -/
theorem mTrans_one_eq_two_Irot (q : K) (two : (2 : K) ≠ 0) (h0 : q ≠ 0) (h2 : q ^ 2 - 1 ≠ 0) (h1 : q - 1 ≠ 0) :
    mTrans 1 q = 2 * Irot q := by
  have hh : 1 - q⁻¹ ≠ 0 := by
    have : 1 - q⁻¹ = (q - 1) / q := by field_simp
    rw [this]; exact div_ne_zero h1 h0
  have hq : q - q⁻¹ ≠ 0 := by
    have : q - q⁻¹ = (q ^ 2 - 1) / q := by field_simp
    rw [this]; exact div_ne_zero h2 h0
  unfold mTrans qnum Irot hbar
  simp only [pow_one]
  field_simp

/-- `I_rot` does not depend on the number of strands, so it is not extensive:
`I(n₁+n₂) = I(n₁) + I(n₂)` forces `I = 0`. -/
theorem Irot_not_extensive (q : K) (hI : Irot q ≠ 0) (h2 : (2 : K) ≠ 0) : Irot q ≠ Irot q + Irot q := by
  intro h
  exact hI (by simpa using h)

end QOU.Observations.InertiaFromQEnergy
