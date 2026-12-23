import QOU.Transcendental.MathlibExt.ConvergentSeries.Unit
import QOU.Transcendental.MathlibExt.ConvergentSeries.Exp
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.SCMul
import HeckeTemperleyLieb.GenericParameter

/-!
# The points where `q = e^{4πih}` is not a root of unity

`exists_generic_ne`: a convergent power series `f ≠ 0` has a nonzero value at some `h` in the disc with `q = e^{4πih}` not a root of unity.

The power series `s = e^{2πih}` and `s⁻¹ = e^{−2πih}` are `sS`, `siS`.

Archimedean step: T3 `exists_generic_ne`
-/

set_option autoImplicit false

namespace ConvergentSeries

open PowerSeries Filter Topology KZHolonomy.Cabling QOU.Mass.KohnoAssembly QOU.SchurWeyl

/-- `s = e^{2πih}`. -/
noncomputable def sS (r : ℝ) (hr : 0 ≤ r) : Conv r hr := expS r hr (2 * (Real.pi * Complex.I))

/-- `s⁻¹ = e^{−2πih}`. -/
noncomputable def siS (r : ℝ) (hr : 0 ≤ r) : Conv r hr := expS r hr (-(2 * (Real.pi * Complex.I)))

theorem ev_sS {r : ℝ} (hr : 0 ≤ r) {κ : ℂ} (hκ : ‖κ‖ ≤ r) : ev hr hκ (sS r hr) = sC (2 * κ) := by
  rw [sS, ev_expS, sC]; exact congrArg _ (by ring)

theorem ev_siS {r : ℝ} (hr : 0 ≤ r) {κ : ℂ} (hκ : ‖κ‖ ≤ r) : ev hr hκ (siS r hr) = (sC (2 * κ))⁻¹ := by
  rw [siS, ev_expS, sC, ← Complex.exp_neg]; exact congrArg _ (by ring)

theorem sS_mul {r : ℝ} (hr : 0 < r) : sS r hr.le * siS r hr.le = 1 := sub_eq_zero.1 (eq_zero_of_frequently hr _ (Eventually.frequently
  (Eventually.of_forall fun κ hκ => by rw [map_sub, map_mul, ev_sS, ev_siS, sC_mul, map_one, sub_self])))

/-- `q` is not a root of unity if `h` is not real. -/
theorem notRoot_of_im {h : ℂ} (h0 : h.im ≠ 0) : GenericParameter.NotRootOfUnity (qC (2 * h)) := fun n hn e => by
  have h1 := congrArg norm e
  rw [norm_pow, norm_one, qC, Complex.norm_exp] at h1
  have h2 : (2 * (2 * h) * (Real.pi * Complex.I)).re = -(4 * Real.pi * h.im) := by simp; ring
  rw [h2, ← Real.exp_nat_mul, Real.exp_eq_one_iff] at h1
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have hp := Real.pi_ne_zero
  rcases mul_eq_zero.1 h1 with h3 | h3
  · exact hn' h3
  · rw [neg_eq_zero] at h3
    rcases mul_eq_zero.1 h3 with h4 | h4
    · exact hp (by linarith)
    · exact h0 h4

theorem exists_generic_ne {r : ℝ} (hr : 0 < r) (f : Conv r hr.le) (hf : f ≠ 0) :
    ∃ z : {κ : ℂ // ‖κ‖ ≤ r ∧ GenericParameter.NotRootOfUnity (qC (2 * κ))}, ev hr.le z.2.1 f ≠ 0 := by
  by_contra hno
  push_neg at hno
  refine hf (eq_zero_of_frequently hr f ?_)
  have h1 : Tendsto (fun t : ℝ => (t : ℂ) * Complex.I) (𝓝[>] 0) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : Continuous fun t : ℝ => (t : ℂ) * Complex.I := by fun_prop
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with t ht
      simpa using (ne_of_gt ht)
  refine h1.frequently (Eventually.frequently ?_)
  filter_upwards [self_mem_nhdsWithin] with t ht hκ
  exact hno ⟨_, hκ, notRoot_of_im (by simpa using (ne_of_gt ht))⟩

end ConvergentSeries
