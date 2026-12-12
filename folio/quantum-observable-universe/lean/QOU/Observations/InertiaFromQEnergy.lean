import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Ring.Defs

/-!
# Inertia and moment of inertia read off the corpus q-energy (Conditional readings)

Corpus (`q-energy.md`): rotational term `J_q² ħ_q`, translational term `p_q² ħ_q/(2[n]_q)`,
`ħ_q = 1 − q⁻¹`. Reading the two terms as `L²/(2I)` and `p²/(2m)`:
`I_rot = 1/(2ħ_q)` and `m_n = [n]_q/ħ_q`. These are readings of the corpus formula, not derivations.
Commutative ring `R` (§7c): no division and no ordering. The inverses are carried as arguments with
hypotheses: `qi` with `q qi = 1`, `w` inverting `q − qi`, `hi` inverting `ħ_q`, `half` with `2 half = 1`.
Emergent inductance already exists in the corpus
(`QOU.Core.Suq2NetworkElectrodynamics.emergentInductance`, `L_eff = γ(q)² C`), not redefined here.
-/

set_option autoImplicit false

namespace QOU.Observations.InertiaFromQEnergy

variable {R : Type*} [CommRing R]

def hbar (qi : R) : R := 1 - qi
/-- `[n]_q` as `(q^n − qi^n) w`, `w` the inverse of `q − qi`. -/
def qnum (n : ℕ) (q qi w : R) : R := (q ^ n - qi ^ n) * w
/-- Translational inertia `[n]_q / ħ_q`. -/
def mTrans (n : ℕ) (q qi w hi : R) : R := qnum n q qi w * hi
/-- Rotational inertia `1/(2ħ_q)`. -/
def Irot (half hi : R) : R := half * hi

/-- Non-additivity of the translational inertia: two strands weigh `q − 1` more than twice one. -/
theorem mTrans_two_defect (q qi w hi : R) (hq : q * qi = 1) (hw : (q - qi) * w = 1)
    (hh : (1 - qi) * hi = 1) :
    mTrans 2 q qi w hi - 2 * mTrans 1 q qi w hi = q - 1 := by
  have e2 : (q ^ 2 - qi ^ 2) * w = q + qi := by linear_combination (q + qi) * hw
  unfold mTrans qnum
  linear_combination hi * e2 - 2 * hi * hw + (q - 1) * hh + hi * hq

/-- Single strand: `m₁ = 2 I_rot` (both come from the same `ħ_q`; not independent evidence). -/
theorem mTrans_one_eq_two_Irot (q qi w hi half : R) (hw : (q - qi) * w = 1) (two : 2 * half = 1) :
    mTrans 1 q qi w hi = 2 * Irot half hi := by
  unfold mTrans qnum Irot
  linear_combination hi * hw - hi * two

/-- `I_rot` does not depend on the number of strands, so it is not extensive:
`I = I + I` forces `I = 0`. -/
theorem Irot_not_extensive (half hi : R) (h : Irot half hi = Irot half hi + Irot half hi) :
    Irot half hi = 0 := by
  linear_combination (-1) * h

end QOU.Observations.InertiaFromQEnergy
