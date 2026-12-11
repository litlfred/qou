import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# Quantum-2 algebraic identities

Proves over any `[CommRing F]` with unit `q : Fˣ` the identity connecting the symmetric
quantum integer `[2]_q = q + q⁻¹` to `q · ℏ_q² = q · (1 − q⁻¹)²`:

    -(q + q⁻¹) = -2 - q · (1 - q⁻¹)²

Corrected 2026-08-30 (bean `qou-6bla`): `ℏ_q = 1 - q⁻¹`, so the gap from `-2` is `q · ℏ_q²`,
not `ℏ_q²`.

-- Ref: [leitner2026] docs/coordination/ck-dk-canonical-registry.md §3 (c₃ row)
-- Ref: CuspWindingLattice (G(0,1) = -2 = classical limit of -[2]_q)
-/

namespace QOU.QBeta.QuantumTwoIdentity

variable {F : Type*} [CommRing F]

/-- Symmetric quantum integer `[2]_q = q + q⁻¹`. -/
def quantumTwo (q : Fˣ) : F := (q : F) + ((q⁻¹ : Fˣ) : F)

/-- `q · ℏ_q² = q · (1 - q⁻¹)²` (`= (q - 1)² / q`), the exact Laurent-polynomial gap in `[2]_q`. -/
def qHbarSq (q : Fˣ) : F := (q : F) * (1 - ((q⁻¹ : Fˣ) : F)) ^ 2

/-- **KEY IDENTITY.** `-(q + q⁻¹) = -2 - q · (1 - q⁻¹)²` for any unit `q : Fˣ`. -/
theorem neg_quantumTwo_eq (q : Fˣ) :
    -((q : F) + ((q⁻¹ : Fˣ) : F)) = -2 - (q : F) * (1 - ((q⁻¹ : Fˣ) : F)) ^ 2 := by
  have hq : (q : F) * ((q⁻¹ : Fˣ) : F) = 1 := q.mul_inv
  linear_combination (-2 + ((q⁻¹ : Fˣ) : F)) * hq

/-- Reformulation using the named definitions. -/
theorem neg_quantumTwo_eq' (q : Fˣ) :
    -quantumTwo q = -2 - qHbarSq q := by
  unfold quantumTwo qHbarSq
  exact neg_quantumTwo_eq q

/-- At `q = 1`, `-[2]_q` evaluates to `-2`. -/
theorem neg_quantumTwo_at_one : -(1 : ℤ) - (1 : ℤ) = -2 := by norm_num

/-- The `c₂ · [2]_q` recursion at `c₂ = -1`. -/
theorem c2_times_quantumTwo (q : Fˣ) : (-1 : F) * quantumTwo q = -quantumTwo q := by
  ring

end QOU.QBeta.QuantumTwoIdentity
