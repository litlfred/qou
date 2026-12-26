import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.GateBraid

/-!
# gate comm

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `gate_comm`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

section Relations

variable {V : Type*} [Fintype V] [DecidableEq V] (B : Braiding V)

theorem gate_comm {n : ℕ} {i j : Fin n} (h : i.val + 1 < j.val) :
    gate B n i * gate B n j = gate B n j * gate B n i := by
  have h1 : proj B n i * proj B n j = proj B n j * proj B n i := by
    simp only [proj, smul_mul_smul_comm, ← map_mul, gen_comm n i j h]
  refine Subtype.ext ?_
  show (B.a • 1 + (B.b - B.a) • proj B n i) * (B.a • 1 + (B.b - B.a) • proj B n j) =
    (B.a • 1 + (B.b - B.a) • proj B n j) * (B.a • 1 + (B.b - B.a) • proj B n i)
  simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, h1]
  module

end Relations

end QOU.PathTower
