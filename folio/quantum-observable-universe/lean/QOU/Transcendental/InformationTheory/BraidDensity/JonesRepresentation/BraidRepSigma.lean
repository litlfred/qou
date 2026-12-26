import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.GateComm

/-!
# braidRep σ

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `braidRep_σ`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

section Relations

variable {V : Type*} [Fintype V] [DecidableEq V] (B : Braiding V)

/-- The unitary representation of the braid group on the paths with `n + 1` steps. -/
noncomputable def braidRep (hB : (B.b - B.a) ^ 2 * B.δ⁻¹ ^ 2 = -(B.a * B.b)) (n : ℕ) :
    BraidGroup n →* unitary (Lev B.toData (n + 1)) :=
  PresentedGroup.toGroup (f := gate B n) (by
    rintro _ (⟨i, j, h, rfl⟩ | ⟨i, h, rfl⟩)
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [gate_comm B h, mul_inv_cancel_right, mul_inv_cancel]
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [gate_braid B hB rfl, mul_inv_cancel])

theorem braidRep_σ (hB : (B.b - B.a) ^ 2 * B.δ⁻¹ ^ 2 = -(B.a * B.b)) (n : ℕ) (i : Fin n) :
    braidRep B hB n (σ i) = gate B n i := PresentedGroup.toGroup.of _

end Relations

end QOU.PathTower
