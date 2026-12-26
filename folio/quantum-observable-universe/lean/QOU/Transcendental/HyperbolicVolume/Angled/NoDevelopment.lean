import QOU.Transcendental.HyperbolicVolume.Angled.ClosedPolygon
import QOU.Transcendental.HyperbolicVolume.Angled.FlatLink

/-!
# A flat surface has no development with a fixed centre

If the coordinates in the triangles can be chosen so that all changes of coordinates are
rotations about the origin, then the distance to the origin is a function on the surface. At a
vertex where it is greatest, some side leads further away.

Archimedean step: T3 no_development
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled.FlatLink

open QOU.Core.AngledGluing

/-- **No development of a flat surface has a fixed centre.** -/
theorem no_development {D : Type*} (F : FlatLink D) [Finite D] [Nonempty D] (f : D → ℂ)
    (h1 : ∀ e, f (F.around e) = F.c (F.rot e) * f e)
    (h2 : ∀ d, f (F.rot (F.rot d)) - f (F.rot d) = F.r d * F.ν d) : False := by
  have cn : ∀ d, ‖(F.c d : ℂ)‖ = 1 := fun d => by simp [LinkFrame.c, F.ν_norm]
  obtain ⟨e, he⟩ := Finite.exists_max fun d => ‖f d‖
  have a : ∀ j, ∃ k : ℂ, ‖k‖ = 1 ∧ f (F.around^[j] e) = k * f e ∧
      (F.ν (F.rot (F.rot (F.around^[j] e))) : ℂ) = k * F.ν (F.rot (F.rot e)) *
        Complex.exp ((∑ i ∈ Finset.range j, F.p (F.around^[i] e) : ℝ) * Complex.I) := by
    intro j
    induction j with
    | zero => exact ⟨1, by simp, by simp, by simp⟩
    | succ j ih =>
      obtain ⟨k, k1, k2, k3⟩ := ih
      refine ⟨F.c (F.rot (F.around^[j] e)) * k, by rw [norm_mul, cn, k1, one_mul], ?_, ?_⟩
      · rw [Function.iterate_succ_apply', h1, k2, mul_assoc]
      · rw [Function.iterate_succ_apply', F.ν_around, Units.val_mul, Units.val_mul, k3, F.E_eq,
          Finset.sum_range_succ, Complex.ofReal_add, add_mul, Complex.exp_add]
        ring
  set z := (starRingEnd ℂ) (f e) * (F.ν (F.rot (F.rot e)) : ℂ) with hz
  have pl : ∀ d, F.p d < Real.pi := fun d => by
    linarith [F.p_sum d, F.p_pos (F.rot d), F.p_pos (F.rot (F.rot d))]
  obtain ⟨j, -, hj⟩ := exists_nonneg_direction z.re z.im (fun i => F.p (F.around^[i] e)) _
    (fun _ => F.p_pos _) (fun _ => pl _) (F.angle e)
  obtain ⟨k, k1, k2, k3⟩ := a j
  have h := h2 (F.rot (F.rot (F.around^[j] e)))
  rw [F.rot_rot_rot, sub_eq_iff_eq_add, F.rot_rot_rot, k3, k2] at h
  have hm := he (F.rot (F.around^[j] e))
  set S := ∑ i ∈ Finset.range j, F.p (F.around^[i] e)
  have hr := F.r_pos (F.rot (F.rot (F.around^[j] e)))
  set r := F.r (F.rot (F.rot (F.around^[j] e)))
  have e1 : f (F.rot (F.around^[j] e)) =
      k * (f e + r * (F.ν (F.rot (F.rot e)) * Complex.exp (S * Complex.I))) := by
    rw [h]
    ring
  set w := F.ν (F.rot (F.rot e)) * Complex.exp (S * Complex.I) with hw
  have w1 : ‖w‖ = 1 := by rw [hw, norm_mul, F.ν_norm, Complex.norm_exp_ofReal_mul_I, one_mul]
  simp only [e1, norm_mul, k1, one_mul] at hm
  have hsq := mul_self_le_mul_self (norm_nonneg _) hm
  rw [← sq, ← sq, ← Complex.normSq_eq_norm_sq, ← Complex.normSq_eq_norm_sq, Complex.normSq_add]
    at hsq
  have w2 : Complex.normSq (r * w) = r ^ 2 := by
    rw [Complex.normSq_eq_norm_sq, norm_mul, w1, mul_one, Complex.norm_real, Real.norm_eq_abs,
      sq_abs]
  have w3 : (f e * (starRingEnd ℂ) (r * w)).re = r * (z.re * Real.cos S - z.im * Real.sin S) := by
    have : f e * (starRingEnd ℂ) (r * w) =
        (starRingEnd ℂ) (r * (z * Complex.exp (S * Complex.I))) := by
      rw [hz, hw]
      simp only [map_mul, Complex.conj_conj, Complex.conj_ofReal]
      ring
    rw [this, Complex.conj_re, Complex.re_ofReal_mul, Complex.mul_re, Complex.exp_ofReal_mul_I_re,
      Complex.exp_ofReal_mul_I_im]
  rw [w2, w3] at hsq
  nlinarith [mul_nonneg hr.le hj, pow_pos hr 2]

end QOU.HyperbolicVolume.Angled.FlatLink
