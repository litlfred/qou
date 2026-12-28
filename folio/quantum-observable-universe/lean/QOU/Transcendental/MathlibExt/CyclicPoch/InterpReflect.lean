import Mathlib.Analysis.Calculus.Deriv.Star
import QOU.Transcendental.MathlibExt.CyclicPoch.BReflect
import QOU.Transcendental.MathlibExt.CyclicPoch.InterpShift

/-!
# The reflection formula for the interpolation

Archimedean step: T3 interp_reflect
-/

set_option autoImplicit false

namespace QOU.MathlibExt.CyclicPoch

open Complex ComplexConjugate Finset Topology Filter

/-- **Reflection**: `interp (-1 - z) · conj (interp (conj z)) · (1 - e^{-2πiz}) = N` for `-1 < Re z < 0`. It interpolates
`(q)_{N-1-k} (q⁻¹)_k = N`. -/
theorem interp_reflect {N : ℕ} (hN : N ≠ 0) {z : ℂ} (h1 : -1 < z.re) (h2 : z.re < 0) :
    interp N (-1 - z) * conj (interp N (conj z)) * (1 - cexp (-(2 * Real.pi * I * z))) = N := by
  have hN' : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have cS : Convex ℝ {s : ℂ | -1 < s.re ∧ s.re < 0} := (convex_halfSpace_re_gt _).inter (convex_halfSpace_re_lt _)
  have oS : IsOpen {s : ℂ | -1 < s.re ∧ s.re < 0} :=
    (isOpen_lt continuous_const continuous_re).inter (isOpen_lt continuous_re continuous_const)
  let R : ℂ → ℂ := fun z => conj (interp N (conj z))
  let W : ℂ → ℂ := fun z => cexp (-(2 * Real.pi * I * z))
  let H : ℂ → ℂ := fun z => interp N (-1 - z) * R z * (1 - W z)
  have dR : ∀ w : ℂ, -1 < w.re → w.re < 1 → HasDerivAt R (R w * conj (B N (conj w))) w := fun w h1 h2 => by
    have := (hasDerivAt_interp hN (z := conj w) (by simpa using ⟨h1, h2⟩)).star_conj
    rw [conj_conj] at this
    refine this.congr_deriv ?_
    simp [R]
  have dW : ∀ w, HasDerivAt W (W w * -(2 * Real.pi * I)) w := fun w => by
    simpa [W] using ((hasDerivAt_id w).const_mul (2 * Real.pi * I)).neg.cexp
  have hd : ∀ w ∈ {s : ℂ | -1 < s.re ∧ s.re < 0}, HasDerivAt H 0 w := fun w hw => by
    have d1 := (hasDerivAt_interp hN (z := -1 - w) (by simp; constructor <;> linarith [hw.1, hw.2])).comp_const_sub (-1) w
    refine ((d1.mul (dR w hw.1 (by linarith [hw.2]))).mul ((dW w).const_sub 1)).congr_deriv ?_
    have hW : 1 - W w ≠ 0 := fun h => by
      obtain ⟨n, hn⟩ := exp_eq_one_iff.1 (sub_eq_zero.1 h).symm
      have e : w = ((-n : ℤ) : ℂ) := by
        push_cast; refine mul_left_cancel₀ two_pi_I_ne_zero ?_; linear_combination -hn
      have h1 := hw.1; have h2 := hw.2
      rw [e, intCast_re] at h1 h2
      have h1 : -1 < -n := by exact_mod_cast h1
      have h2 : -n < 0 := by exact_mod_cast h2
      omega
    have h := B_reflect hN hw.1 hw.2
    simp only [Pi.mul_apply]
    rw [h, show cexp (-(2 * Real.pi * I * w)) = W w from rfl]
    field_simp; ring
  have hc : ∀ w : ℂ, -1 < w.re → w.re < 0 → H w = H z := fun w a b =>
    oS.is_const_of_deriv_eq_zero cS.isPreconnected (fun w hw => (hd w hw).differentiableAt.differentiableWithinAt)
      (fun w hw => (hd w hw).deriv) ⟨a, b⟩ ⟨h1, h2⟩
  -- the value at `0⁻`
  let K : ℂ → ℂ := fun w => interp N (-w) * R w * ∑ m ∈ range N, Q N (-w) ^ m
  have hHK : ∀ w : ℂ, -1 < w.re → w.re < 0 → H w = K w := fun w a b => by
    have e := interp_add_one hN (z := -1 - w) (by simp; linarith) (by simp; linarith)
    rw [show -1 - w + 1 = -w by ring] at e
    have g := mul_neg_geom_sum (Q N (-w)) N
    have gW : Q N (-w) ^ N = W w := by
      rw [Q, ← exp_nat_mul]; refine congrArg cexp ?_; field_simp
    rw [gW] at g
    simp only [H, K]
    rw [e, ← g, Q]; ring
  have cK : ContinuousAt K 0 := by
    have c1 : ContinuousAt (interp N) 0 := (hasDerivAt_interp hN (z := 0) (by simp)).continuousAt
    refine ContinuousAt.mul (ContinuousAt.mul ?_ (dR 0 (by simp) (by simp)).continuousAt) ?_
    · exact ContinuousAt.comp (g := interp N) (by simpa using c1) continuous_neg.continuousAt
    · unfold Q; fun_prop
  have K0 : K 0 = N := by simp [K, R, interp, Q]
  have t1 : Tendsto (fun t : ℝ => K t) (𝓝[<] 0) (𝓝 (N : ℂ)) := by
    rw [← K0]
    have : Tendsto (fun t : ℝ => (t : ℂ)) (𝓝[<] 0) (𝓝 0) := by
      simpa using (continuous_ofReal.tendsto 0).mono_left nhdsWithin_le_nhds
    exact cK.tendsto.comp this
  have t2 : Tendsto (fun t : ℝ => K t) (𝓝[<] 0) (𝓝 (H z)) := by
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [Ioo_mem_nhdsLT (show (-1 : ℝ) < 0 by norm_num)] with t ht
    rw [← hHK t (by simpa using ht.1) (by simpa using ht.2), hc t (by simpa using ht.1) (by simpa using ht.2)]
  exact tendsto_nhds_unique t2 t1

end QOU.MathlibExt.CyclicPoch
