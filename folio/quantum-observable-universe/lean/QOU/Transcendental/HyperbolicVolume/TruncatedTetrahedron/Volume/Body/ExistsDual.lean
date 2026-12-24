import QOU.Core.HyperbolicVolume.TruncatedCorners
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Corner
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Lorentz

/-!
# The volume of the truncated tetrahedron as a sum over boundary triangles: `exists_dual`

A step of `Body.lean`.

Archimedean step: T3 exists_dual
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain TruncatedRegions

/-- The coordinates in a basis are given by linear functionals. -/
theorem exists_dual {K : Fin 4 → ℝ × ℂ × ℝ} (hK : det4 K ≠ 0) : ∃ w : Fin 4 → Fin 4 → ℝ,
    (∀ Y, Y = ∑ i, lin (w i) Y • K i) ∧ ∀ i j, lin (w i) (K j) = if j = i then 1 else 0 := by
  have e : ∀ i Y, det4 (Function.update K i Y) = lin ![det4 (Function.update K i (1, 0, 0)),
      det4 (Function.update K i (0, 1, 0)), det4 (Function.update K i (0, Complex.I, 0)),
      det4 (Function.update K i (0, 0, 1))] Y := by
    intro i Y
    fin_cases i <;> simp only [lin, det4, d4, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
      Function.update_self, ne_eq, Fin.reduceEq, not_false_eq_true, Function.update_of_ne,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, Complex.zero_re, Complex.zero_im,
      Complex.one_re, Complex.one_im, Complex.I_re, Complex.I_im] <;> ring
  refine ⟨fun i m => (det4 K)⁻¹ * (![det4 (Function.update K i (1, 0, 0)),
      det4 (Function.update K i (0, 1, 0)), det4 (Function.update K i (0, Complex.I, 0)),
      det4 (Function.update K i (0, 0, 1))] : Fin 4 → ℝ) m, ?_, ?_⟩
  · intro Y
    have h : ∀ i, lin (fun m => (det4 K)⁻¹ * (![det4 (Function.update K i (1, 0, 0)),
        det4 (Function.update K i (0, 1, 0)), det4 (Function.update K i (0, Complex.I, 0)),
        det4 (Function.update K i (0, 0, 1))] : Fin 4 → ℝ) m) Y =
        (det4 K)⁻¹ * det4 (Function.update K i Y) := fun i => by
      rw [e i Y]; simp only [lin]; ring
    simp only [h, mul_smul, ← Finset.smul_sum]
    rw [← det4_smul_eq_sum, smul_smul, inv_mul_cancel₀ hK, one_smul]
  · intro i j
    have h : lin (fun m => (det4 K)⁻¹ * (![det4 (Function.update K i (1, 0, 0)),
        det4 (Function.update K i (0, 1, 0)), det4 (Function.update K i (0, Complex.I, 0)),
        det4 (Function.update K i (0, 0, 1))] : Fin 4 → ℝ) m) (K j) =
        (det4 K)⁻¹ * det4 (Function.update K i (K j)) := by
      rw [e i (K j)]; simp only [lin]; ring
    rw [h]
    split_ifs with hij
    · rw [hij, Function.update_eq_self, inv_mul_cancel₀ hK]
    · have h0 : det4 (Function.update K i (K j)) = 0 :=
        det4_eq_zero_of_eq (Function.update K i (K j)) (Ne.symm hij) (by
          rw [Function.update_self, Function.update_of_ne hij])
      rw [h0, mul_zero]

end QOU.HyperbolicVolume.TruncatedTetrahedron
