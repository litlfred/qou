import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.ProjBraid

/-!
# gate braid

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `gate_braid`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

section Relations

variable {V : Type*} [Fintype V] [DecidableEq V] (B : Braiding V)

theorem gate_braid (hB : (B.b - B.a) ^ 2 * B.δ⁻¹ ^ 2 = -(B.a * B.b)) {n : ℕ} {i j : Fin n}
    (h : i.val + 1 = j.val) :
    gate B n i * gate B n j * gate B n i = gate B n j * gate B n i * gate B n j := by
  obtain ⟨h1, h2⟩ := proj_braid B h
  have h3 := proj_sq B n i
  have h4 := proj_sq B n j
  refine Subtype.ext ?_
  show (B.a • 1 + (B.b - B.a) • proj B n i) * (B.a • 1 + (B.b - B.a) • proj B n j) *
      (B.a • 1 + (B.b - B.a) • proj B n i) = (B.a • 1 + (B.b - B.a) • proj B n j) *
      (B.a • 1 + (B.b - B.a) • proj B n i) * (B.a • 1 + (B.b - B.a) • proj B n j)
  simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, h1, h2, h3, h4]
  have e : ∀ X : Lev B.toData (n + 1), ((B.b - B.a) ^ 2 * B.δ⁻¹ ^ 2 + B.a * B.b) • X = 0 :=
    fun X => by rw [hB]; simp
  linear_combination (norm := module) (B.b - B.a) • e (proj B n i) - (B.b - B.a) • e (proj B n j)

end Relations

end QOU.PathTower
