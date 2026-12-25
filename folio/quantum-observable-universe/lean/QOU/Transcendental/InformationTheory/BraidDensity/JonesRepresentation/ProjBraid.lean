import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.ExistsPower

/-!
# proj braid

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `proj_braid`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

/-! ## The braid relations -/

section Relations

variable {V : Type*} [Fintype V] [DecidableEq V] (B : Braiding V)

theorem proj_braid {n : ℕ} {i j : Fin n} (h : i.val + 1 = j.val) :
    proj B n i * proj B n j * proj B n i = (B.δ⁻¹ ^ 2) • proj B n i ∧
    proj B n j * proj B n i * proj B n j = (B.δ⁻¹ ^ 2) • proj B n j := by
  obtain ⟨h1, h2⟩ := gen_braid (D := B.toData) n i j h
  constructor
  · simp only [proj, smul_mul_smul_comm, ← map_mul, h1, smul_smul]; congr 1; ring
  · simp only [proj, smul_mul_smul_comm, ← map_mul, h2, smul_smul]; congr 1; ring

end Relations

end QOU.PathTower
