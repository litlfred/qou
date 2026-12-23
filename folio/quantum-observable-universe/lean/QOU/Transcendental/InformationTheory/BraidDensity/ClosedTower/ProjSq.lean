import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower.StarDelta

/-!
# proj sq

One step of `ClosedTower.lean`.

Archimedean step: T3 `proj_sq`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

/-- The projection proportional to a generator. -/
noncomputable def proj (n : ℕ) (i : Fin n) : Lev B.toData (n + 1) :=
  B.δ⁻¹ • (toAlg B.toData (n + 1)).symm (gen n i)

theorem proj_sq (n : ℕ) (i : Fin n) : proj B n i * proj B n i = proj B n i := by
  rw [proj, smul_mul_smul_comm, ← map_mul, gen_sq, map_smul, smul_smul, mul_assoc,
    inv_mul_cancel₀ B.δ_ne, mul_one]

end QOU.PathTower
