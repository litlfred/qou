import QOU.Transcendental.InformationTheory.BraidDensity.ThreeStrands

/-!
# toAlg gate

One step of `FullTwist.lean`.

Archimedean step: T3 `toAlg_gate`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

section Braid

variable {m : ℕ} (B : Braiding (Fin m))

/-- The coefficient of the Temperley–Lieb generator in the braid generator. -/
noncomputable def xc : ℂ := (B.b - B.a) * B.δ⁻¹

theorem toAlg_gate (n : ℕ) (i : Fin n) :
    toAlg B.toData (n + 1) (gate B n i) = B.a • 1 + xc B • gen n i := by
  rw [gate_coe, map_add, map_smul, map_smul, map_one, proj, map_smul, AlgEquiv.apply_symm_apply,
    smul_smul, xc]

end Braid

end QOU.PathTower
