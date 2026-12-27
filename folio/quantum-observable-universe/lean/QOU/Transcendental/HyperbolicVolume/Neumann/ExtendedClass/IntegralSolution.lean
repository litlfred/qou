import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ChernSimonsFormula

/-!
# The class of a surgery in the extended Bloch group, step 2 of 9: `Surgery.exists_eq_of_integral`

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.ComplexVolumeRogers`.

Archimedean step: T3 Surgery.exists_eq_of_integral
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing
open QOU.Archimedean.HyperbolicManifoldVolume

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} [Fintype ι] {B : Cusps h ι}

/-- **For an integral solution of the gluing equations the constant in Neumann's formula is a multiple of `iπ²/6`.** -/
theorem Surgery.exists_eq_of_integral (M : Surgery B) {p q : Fin n → ℤ} (hc : IsSolution h B.l B.m (fun i => (p i : ℂ)) fun i => (q i : ℂ))
    {x : ℝ} (hx : IsChernSimons M.Γ x) : ∃ k : ℤ,
      (M.vol + x * I : ℂ) = -(Real.pi / 2 * ∑ j, M.lam j) - I * simplicialSum (fun i => (p i : ℂ)) (fun i => (q i : ℂ)) M.tiling.shape +
        k * (Real.pi ^ 2 / 6 * I) := by
  obtain ⟨C, hC⟩ := exists_sum_rogQuad h
  obtain ⟨E, N, -, -, -, j, hj⟩ := M.exists_value hC hc hx
  have hv := M.volume hc
  have h0 : alphaZero (fun i => (p i : ℂ)) (fun i => (q i : ℂ)) = 0 := by
    unfold alphaZero
    rw [Finset.sum_eq_zero fun i _ => ?_, mul_zero]
    have : star (p i : ℂ) * (q i : ℂ) = ((p i * q i : ℝ) : ℂ) := by
      rw [star_def, map_intCast]; push_cast; ring
    rw [this, ofReal_im]
  have e : (n * (Real.pi ^ 2 / 6) + C * (Real.pi ^ 2 / 3) + Real.pi ^ 2 / 2 * (∑ i, (N (i, 1) * (p i : ℂ) + N (i, 0) * (q i : ℂ)) + E.L.total N) : ℂ) =
      (((n + 2 * C + 3 * (∑ i, (N (i, 1) * p i + N (i, 0) * q i) + E.L.total N) : ℤ) : ℝ) * (Real.pi ^ 2 / 6) : ℝ) := by
    push_cast; ring
  rw [e, ofReal_re] at hj
  rw [h0, zero_add] at hv
  refine ⟨n + 2 * C + 3 * (∑ i, (N (i, 1) * p i + N (i, 0) * q i) + E.L.total N) + 6 * j, ?_⟩
  set S := simplicialSum (fun i => (p i : ℂ)) (fun i => (q i : ℂ)) M.tiling.shape
  set m : ℤ := n + 2 * C + 3 * (∑ i, (N (i, 1) * p i + N (i, 0) * q i) + E.L.total N)
  have h1 : (∑ j, M.lam j) = ((∑ j, (M.lam j).re : ℝ) : ℂ) + ((∑ j, (M.lam j).im : ℝ) : ℂ) * I := by
    rw [← re_sum, ← im_sum, re_add_im]
  have h2 : S.im = M.vol + Real.pi / 2 * ∑ j, (M.lam j).re := by rw [hv, neg_mul, neg_re, I_mul_re, neg_neg]
  have h3 : S = (S.re : ℂ) + (S.im : ℂ) * I := (re_add_im S).symm
  rw [h1, h3, h2, hj]
  push_cast
  linear_combination ((M.vol : ℂ) + Real.pi / 2 * ∑ j, ((M.lam j).re : ℂ)) * I_sq

end QOU.HyperbolicVolume.Neumann
