import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ExistsLabelData
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SumTiles
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.Branch
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ValueFormula

/-!
# The Chern–Simons invariant of a surgery, for its labels

Archimedean step: T3 Surgery.exists_value
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing
open MathlibExt.PermFourWeight QOU.Archimedean.HyperbolicManifoldVolume

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} [Fintype ι] {B : Cusps h ι}

/-- **The Chern–Simons invariant of a surgery**, with a constant that comes from the branches of the logarithms. The number `C` belongs to
the gluing. -/
theorem Surgery.exists_value {C : ℤ} (hC : ∀ L : TileLabels G, ∑ i, ∑ σ : Equiv.Perm (Fin 4), (Equiv.Perm.sign σ : ℤ) •
      ExtendedBloch.rogQuad (labelP (L.x i)) (L.c i) (.v (σ 0)) (.e s(σ 0, σ 1)) (.f (σ 3)) .o =
    ∑ i, L.R i (.v 0) (.v 1) (.v 2) (.v 3) - ∑ p ∈ QOU.Core.GluingFlags.faceRep G, L.defect p + C • ExtendedBloch.cls (Real.pi ^ 2 / 3))
    (M : Surgery B) {c' c'' : Fin n → ℂ} (hc : IsSolution h B.l B.m c' c'') {x : ℝ} (hx : IsChernSimons M.Γ x) :
    ∃ (E : LabelData h M.Γ M.tiling.shape) (N : Fin n × Fin 3 → ℤ),
      (∀ x, E.L.edgeLog x = logParam M.tiling.shape x + N x * (Real.pi * I)) ∧ (∀ i, ∑ c, N (i, c) = -1) ∧
      (∀ i, (N (i, 0) : ZMod 2) = numA (E.L.sign i) ∧ (N (i, 1) : ZMod 2) = numB (E.L.sign i)) ∧ ∃ j : ℤ,
      x = (n * (Real.pi ^ 2 / 6) + C * (Real.pi ^ 2 / 3) + Real.pi ^ 2 / 2 * (∑ i, (N (i, 1) * c' i + N (i, 0) * c'' i) + E.L.total N) : ℂ).re -
        Real.pi / 2 * ∑ j, (M.lam j).im - (simplicialSum c' c'' M.tiling.shape).re + j * Real.pi ^ 2 := by
  obtain ⟨V, hV, rfl⟩ := hx
  obtain ⟨E, X, k, rfl, hX, -⟩ := M.exists_labelData hV
  obtain ⟨N, h1, h2, h3⟩ := E.exists_branch M.mem.1
  rw [hC] at hX
  obtain ⟨j, hj⟩ := E.value M.mem.1 B.basis M.mem.2 hc M.filling h1 hX
  refine ⟨E, N, h1, h2, h3, j + k, ?_⟩
  have e1 : ∀ r : ℝ, ∀ w : ℂ, ((r : ℂ) * w).re = r * w.re := fun r w => re_ofReal_mul r w
  have e2 : ((Real.pi : ℂ) * I / 2 * ∑ j, M.lam j).re = -(Real.pi / 2 * ∑ j, (M.lam j).im) := by
    rw [show (Real.pi : ℂ) * I / 2 * ∑ j, M.lam j = ((Real.pi / 2 : ℝ) : ℂ) * (I * ∑ j, M.lam j) by push_cast; ring, e1, I_mul_re, im_sum, mul_neg]
  have e3 : ∀ k : ℤ, ((k : ℂ) * (Real.pi : ℂ) ^ 2) = ((k * Real.pi ^ 2 : ℝ) : ℂ) := fun k => by push_cast; ring
  have hj' := congrArg re hj
  rw [show ∀ a b c d e : ℂ, a + b + c + d + e = (a + b + d) + c + e from fun a b c d e => by ring, add_re, add_re, add_re, e2, e3, ofReal_re] at hj'
  rw [add_im, I_mul_im, ← mul_assoc, e3, im_ofReal_mul, I_im]
  push_cast
  linarith

end QOU.HyperbolicVolume.Neumann
