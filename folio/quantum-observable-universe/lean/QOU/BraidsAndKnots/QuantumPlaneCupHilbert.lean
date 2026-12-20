/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.QuantumPlanePBW
import QOU.BraidsAndKnots.VacuumRingCupHilbert

/-!
# The `CupHilbert` instance at `n = 2`: the quantum plane

The vacuum ring at `n = 2` is the quantum plane `R⟨u, v⟩ / (u v − q v u)`, the cup algebra of
`E₀₁ = 1`, `E₁₀ = −q` (`QuantumPlane.cup_eq_rel`). Its PBW basis `vᵇ uᵃ`
(`QuantumPlane.basis`, in `MathlibExt.QuantumPlanePBW`) makes the degree-`k` piece free of
rank `k + 1` (`QuantumPlane.gradedRank_eq`).

So the named hypothesis `CupHilbert` of `VacuumRingCupHilbert` has an instance: the graded
ranks of the quantum plane satisfy `(Σ a_k tᵏ)(1 − 2t + t²) = 1` (`cupHilbert`), and the
quantum plane has finite Gelfand–Kirillov dimension (`gkFinite`) by `gkFinite_iff_eq_two`,
with no hypothesis left. Ring-first: any nontrivial commutative ring `R`, any `q ∈ R`. No
measured value enters.
-/

namespace QOU.BraidsAndKnots.QuantumPlaneCupHilbert

open VacuumRingCupHilbert

variable {R : Type*} [CommRing R] [Nontrivial R] (q : R)

/-- **The `CupHilbert` instance at `n = 2`.** The graded ranks of the quantum plane satisfy the
Hilbert identity of the cup algebra. -/
theorem cupHilbert : CupHilbert 2 (fun k => (QuantumPlane.gradedRank q k : ℤ)) where
  zero := by simp [QuantumPlane.gradedRank_eq]
  one := by simp [QuantumPlane.gradedRank_eq]
  step k := by simp only [QuantumPlane.gradedRank_eq]; push_cast; ring

/-- The quantum plane has finite Gelfand–Kirillov dimension, with no hypothesis. -/
theorem gkFinite : GKFinite (fun k => (QuantumPlane.gradedRank q k : ℤ)) :=
  (gkFinite_iff_eq_two (cupHilbert q) (fun _ => by positivity)).mpr rfl

/-- The graded ranks are the fibre ranks `rank τ(V_k)` at `n = 2`. -/
theorem gradedRank_eq_fibreRanks {d : ℕ → ℤ} (hd : QOU.BraidsAndKnots.FibreRankGrowth.FibreRanks 2 d)
    (k : ℕ) : (QuantumPlane.gradedRank q k : ℤ) = d k :=
  cupHilbert_eq_fibreRanks (cupHilbert q) hd k

end QOU.BraidsAndKnots.QuantumPlaneCupHilbert
