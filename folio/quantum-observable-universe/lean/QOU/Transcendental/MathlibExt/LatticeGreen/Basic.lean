import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.MathlibExt.Heun.WalkPolynomials
import QOU.Transcendental.MathlibExt.CitedLatticeCountsReal

/-!
# Lattice Green functions of the cubic lattices: definitions

`torusEval k p` is the value of a Laurent polynomial `p` at `(e^{i k₀}, e^{i k₁}, e^{i k₂})`, and
`zoneMean f` is the mean of a function over the zone `[−π, π]³`. The structure functions are
`fccLambda` (`CitedLatticeCountsReal`), `scLambda`, `bccLambda` and `diamondLambda`; the Green
function at the origin is the mean of `1 / (1 − z λ(k))`.
-/

namespace LatticeGreen

open Real

/-- The character of `ℤ³` with angles `k`. -/
noncomputable def character (k : Fin 3 → ℝ) : Multiplicative (Fin 3 → ℤ) →* ℂ where
  toFun v := Complex.exp (∑ i, (v.toAdd i : ℂ) * k i * Complex.I)
  map_one' := by simp
  map_mul' v w := by
    rw [← Complex.exp_add, ← Finset.sum_add_distrib]; congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [toAdd_mul, Pi.add_apply]; push_cast; ring

/-- The value of a Laurent polynomial at the point of the torus with angles `k`. -/
noncomputable def torusEval (k : Fin 3 → ℝ) : LatticeWalk.Laurent →+* ℂ :=
  (AddMonoidAlgebra.lift ℤ ℂ (Fin 3 → ℤ) (character k)).toRingHom

/-- The mean of a function over the zone `[−π, π]³`. -/
noncomputable def zoneMean (f : (Fin 3 → ℝ) → ℂ) : ℂ :=
  ((2 * π)⁻¹ : ℂ) ^ 3 * ∫ k in Set.pi Set.univ (fun _ : Fin 3 => Set.Icc (-π) π), f k

/-- The structure function of the simple cubic lattice. -/
noncomputable def scLambda (k : Fin 3 → ℝ) : ℝ := (cos (k 0) + cos (k 1) + cos (k 2)) / 3

/-- The structure function of the body-centred cubic lattice. -/
noncomputable def bccLambda (k : Fin 3 → ℝ) : ℝ := cos (k 0) * cos (k 1) * cos (k 2)

/-- The structure function of the diamond lattice for two steps: its Green function is the mean of
`1/(1 − z² λ(k))`. -/
noncomputable def diamondLambda (k : Fin 3 → ℝ) : ℝ :=
  (1 + cos (k 0) * cos (k 1) + cos (k 0) * cos (k 2) + cos (k 1) * cos (k 2)) / 4

end LatticeGreen
