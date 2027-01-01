import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower.StarProj

/-!
# gate coe

One step of `ClosedTower.lean`.

Archimedean step: T3 `gate_coe`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

/-- The unitary of a braid generator. -/
noncomputable def gate (n : ℕ) (i : Fin n) : unitary (Lev B.toData (n + 1)) :=
  ⟨B.a • 1 + (B.b - B.a) • proj B n i, by
    have h1 := proj_sq B n i
    have hs : star (B.a • (1 : Lev B.toData (n + 1)) + (B.b - B.a) • proj B n i) =
        star B.a • 1 + (star B.b - star B.a) • proj B n i := by
      rw [star_add, star_smul, star_smul, star_one, star_proj, star_sub]
    refine Unitary.mem_iff.2 ⟨?_, ?_⟩ <;>
    · rw [hs]
      simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, h1]
      linear_combination (norm := module) B.ha • (1 - proj B n i) + B.hb • proj B n i⟩

theorem gate_coe (n : ℕ) (i : Fin n) :
    (gate B n i : Lev B.toData (n + 1)) = B.a • 1 + (B.b - B.a) • proj B n i := rfl

end QOU.PathTower
