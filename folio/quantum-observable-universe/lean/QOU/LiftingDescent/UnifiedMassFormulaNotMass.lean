import QOU.LiftingDescent.MassNotHolonomyPlusDilog
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Linarith

/-!
# The unified mass formula does not give the mass of the unknot

`conj:knot-mass-formula-unified` states that the categorical mass of a vortex with braid word `w`
on `n` strands is

`|tr_M(T_w)| − (∑ i, Li₂^q(−|V̂ i|) + z² ∑ i < j, Li₂^q(−|V̂ i · V̂ j|)) + m_e · tr_M(C_dimq)`,

with `i, j` running over the `n − 1` generator slots. `unifiedRHS` is this right-hand side, with
the dilogarithm an arbitrary function `F`, the slot values `v` and the coupling `z` arbitrary, and
the co-Casimir trace a number `c`. The categorical mass (`def:mass-identity`) of the unknot is `1`
(`TwoStrandTrace.mass_unknot` for the closure of `σ`).

* **One strand** (`unifiedRHS_zero_slots`, `one_strand_unknot_forces_mE_zero`). With no slots both
  sums are empty, so the right-hand side is `|tr| + m_e c`. For the trivial braid on one strand
  `tr = 1` and `c = 1` (one partition of `1`, of quantum dimension `1`), so the formula gives
  `1 + m_e`, and equals the unknot's mass only if `m_e = 0`. No property of `F`, `z` or the slot
  values is used.
* **Two strands** (`two_strand_unknot_bound`, `two_strand_unknot_not_unit`). For `σ`, whose
  closure is the unknot, `tr = z` and `c = 2`. If the dilogarithm term is not positive, the formula
  forces `|z| + 2 m_e ≤ 1`. With the third term read in units of `m_e` (coefficient `1`) this is
  false.
* **Two presentations** (`unknot_presentations_agree_iff`). The values on `1 ∈ B₁` and `σ ∈ B₂`
  agree exactly when the dilogarithm term equals `|z| + m_e − 1`.
* **Same strands, same trace** (`unifiedRHS_eq_iff_tower_eq`). On a fixed number of strands, two
  words with the same trace get the same value exactly when their towers agree; so the formula is
  constant on a conjugacy class only if the tower is.

Scope. This is about the formula as stated, read as the categorical mass. The co-Casimir trace
theorem and the dilogarithm identities are not affected, and nothing here says that either
ingredient cannot enter some other mass formula.
-/

set_option autoImplicit false

namespace QOU.Torsion.UnifiedMassFormulaNotMass

open Finset QOU.Torsion.MassNotHolonomyPlusDilog

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The right-hand side of the unified mass formula for a word with `m` generator slots (so on
`m + 1` strands): `t` is the Markov trace of the word, `v` the slot values, `z` the coupling, `F`
the function in the place of the symmetric `q`-dilogarithm, `mE` the scale and `c` the co-Casimir
trace. -/
def unifiedRHS (m : ℕ) (t : K) (v : Fin m → K) (z : K) (F : K → K) (mE c : K) : K :=
  |t| - ((∑ i, F (-|v i|)) + z ^ 2 * ∑ i, ∑ j, if i < j then F (-|v i * v j|) else 0) + mE * c

/-- The tower part of `unifiedRHS`. -/
def tower (m : ℕ) (v : Fin m → K) (z : K) (F : K → K) : K :=
  (∑ i, F (-|v i|)) + z ^ 2 * ∑ i, ∑ j, if i < j then F (-|v i * v j|) else 0

omit [IsStrictOrderedRing K] in
theorem unifiedRHS_eq (m : ℕ) (t : K) (v : Fin m → K) (z : K) (F : K → K) (mE c : K) :
    unifiedRHS m t v z F mE c = |t| - tower m v z F + mE * c := rfl

/-- **No slots.** On one strand the right-hand side is `|t| + m_e c`, whatever `F` and `z` are. -/
theorem unifiedRHS_zero_slots (t : K) (v : Fin 0 → K) (z : K) (F : K → K) (mE c : K) :
    unifiedRHS 0 t v z F mE c = |t| + mE * c := by
  simp [unifiedRHS]

/-- **One slot.** On two strands the pair sum is empty. -/
theorem unifiedRHS_one_slot (t : K) (v : Fin 1 → K) (z : K) (F : K → K) (mE c : K) :
    unifiedRHS 1 t v z F mE c = |t| - F (-|v 0|) + mE * c := by
  simp [unifiedRHS]

/-- **The unknot on one strand.** With trace `1` and co-Casimir trace `1`, the formula gives
`1 + m_e`. It equals the unknot's mass `1` only if `m_e = 0`. -/
theorem one_strand_unknot_forces_mE_zero (v : Fin 0 → K) (z : K) (F : K → K) (mE : K)
    (h : unifiedRHS 0 1 v z F mE 1 = 1) : mE = 0 := by
  rw [unifiedRHS_zero_slots, abs_one, mul_one] at h
  linarith

/-- The same with the third term in units of `m_e`: the formula gives `2`, not `1`. -/
theorem one_strand_unknot_not_unit (v : Fin 0 → K) (z : K) (F : K → K) :
    unifiedRHS 0 1 v z F 1 1 ≠ 1 := by
  intro h
  have := one_strand_unknot_forces_mE_zero v z F 1 h
  exact one_ne_zero this

section TwoStrands

variable {A : Type*} [Ring A] [Algebra K A] {q qi z : K} {s : A} {tr : A →+ K}

/-- **The unknot on two strands.** For `σ`, whose closure is the unknot of mass `1`, the trace is
`z` and the co-Casimir trace is `2`. If the dilogarithm term is not positive and the formula gives
the mass, then `|z| + 2 m_e ≤ 1`. -/
theorem two_strand_unknot_bound (H : TwoStrandTrace q qi z s tr) (v : Fin 1 → K) (F : K → K)
    (mE : K) (hF : F (-|v 0|) ≤ 0)
    (h : unifiedRHS 1 (tr s) v z F mE 2 = massPos q qi tr 1 s) : |z| + 2 * mE ≤ 1 := by
  rw [H.mass_unknot, unifiedRHS_one_slot, H.gen] at h
  linarith

/-- With the third term in units of `m_e`, the formula does not give the mass of the unknot on two
strands, for any dilogarithm whose term is not positive. -/
theorem two_strand_unknot_not_unit (H : TwoStrandTrace q qi z s tr) (v : Fin 1 → K) (F : K → K)
    (hF : F (-|v 0|) ≤ 0) : unifiedRHS 1 (tr s) v z F 1 2 ≠ massPos q qi tr 1 s := by
  intro h
  have hb := two_strand_unknot_bound H v F 1 hF h
  have hz : 0 ≤ |z| := abs_nonneg z
  linarith

/-- **Two presentations of the unknot.** The values of the formula on the trivial braid on one
strand and on `σ` on two strands agree exactly when the dilogarithm term is `|z| + m_e − 1`. -/
theorem unknot_presentations_agree_iff (H : TwoStrandTrace q qi z s tr) (v₀ : Fin 0 → K)
    (v : Fin 1 → K) (F : K → K) (mE : K) :
    unifiedRHS 0 1 v₀ z F mE 1 = unifiedRHS 1 (tr s) v z F mE 2 ↔
      F (-|v 0|) = |z| + mE - 1 := by
  rw [unifiedRHS_zero_slots, unifiedRHS_one_slot, H.gen, abs_one]
  constructor <;> intro h <;> linarith

end TwoStrands

/-- **Same strands, same trace.** Two words on the same number of strands with the same trace get
the same value exactly when their towers agree. A trace is constant on conjugacy classes, so the
formula is constant on a conjugacy class only if the tower is. -/
theorem unifiedRHS_eq_iff_tower_eq (m : ℕ) (t : K) (v v' : Fin m → K) (z : K) (F : K → K)
    (mE c : K) :
    unifiedRHS m t v z F mE c = unifiedRHS m t v' z F mE c ↔ tower m v z F = tower m v' z F := by
  rw [unifiedRHS_eq, unifiedRHS_eq]
  constructor <;> intro h <;> linarith

end QOU.Torsion.UnifiedMassFormulaNotMass
