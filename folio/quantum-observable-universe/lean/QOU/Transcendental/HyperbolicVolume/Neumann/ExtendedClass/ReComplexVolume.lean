import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.ExistsIntegralSolution

/-!
# The class of a surgery in the extended Bloch group, step 5 of 9: `Surgery.re_complexVolume`

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.ComplexVolumeRogers`.

Archimedean step: T3 Surgery.re_complexVolume
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing
open QOU.Archimedean.HyperbolicManifoldVolume

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} [Fintype ι] {B : Cusps h ι}

/-- **The real part of the complex volume of a surgery is its volume.** -/
theorem Surgery.re_complexVolume (M : Surgery B) {V : ℂ} (hV : IsComplexVolume M.Γ V) : V.re = M.vol := by
  obtain ⟨p, q, hc⟩ := M.exists_integral_solution ⟨V, hV, rfl⟩
  obtain ⟨C, hC⟩ := exists_sum_rogQuad h
  obtain ⟨E, X, k, rfl, hX, -⟩ := M.exists_labelData hV
  obtain ⟨N, h1, h2, h3⟩ := E.exists_branch M.mem.1
  rw [hC] at hX
  obtain ⟨j, hj⟩ := E.value M.mem.1 B.basis M.mem.2 hc M.filling h1 hX
  have hv := M.volume hc
  have h0 : alphaZero (fun i => (p i : ℂ)) (fun i => (q i : ℂ)) = 0 := by
    unfold alphaZero
    rw [Finset.sum_eq_zero fun i _ => ?_, mul_zero]
    have : star (p i : ℂ) * (q i : ℂ) = ((p i * q i : ℝ) : ℂ) := by
      rw [star_def, map_intCast]; push_cast; ring
    rw [this, ofReal_im]
  have e : (n * (Real.pi ^ 2 / 6) + C * (Real.pi ^ 2 / 3) + Real.pi * I / 2 * ∑ j, M.lam j +
      Real.pi ^ 2 / 2 * (∑ i, (N (i, 1) * (p i : ℂ) + N (i, 0) * (q i : ℂ)) + E.L.total N) + j * Real.pi ^ 2 : ℂ) =
      ((n * (Real.pi ^ 2 / 6) + C * (Real.pi ^ 2 / 3) + Real.pi ^ 2 / 2 * ((∑ i, (N (i, 1) * p i + N (i, 0) * q i) + E.L.total N : ℤ) : ℝ) +
        j * Real.pi ^ 2 : ℝ) : ℂ) + ((Real.pi / 2 : ℝ) : ℂ) * (I * ∑ j, M.lam j) := by
    push_cast; ring
  rw [e] at hj
  have h4 := congrArg im hj
  rw [add_im, add_im, ofReal_im, zero_add, im_ofReal_mul, I_mul_im, re_sum] at h4
  rw [h0, zero_add, neg_mul, neg_re, I_mul_re, neg_neg] at hv
  have h5 : ((k : ℂ) * (Real.pi ^ 2 * I)).re = 0 := by
    rw [show (k : ℂ) * (Real.pi ^ 2 * I) = ((k * Real.pi ^ 2 : ℝ) : ℂ) * I by push_cast; ring, re_ofReal_mul, I_re, mul_zero]
  rw [add_re, I_mul_re, h5]
  linarith

end QOU.HyperbolicVolume.Neumann
