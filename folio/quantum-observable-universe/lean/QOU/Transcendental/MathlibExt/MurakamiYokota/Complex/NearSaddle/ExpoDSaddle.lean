import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.NearSaddle.ExistsLocal

/-!
# The growth rate near the saddle point: `expoD_saddle`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `expoD_saddle`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo)

namespace MathlibExt.MurakamiYokota

/-- The saddle point `w₀(u)` close to `5πi/3`. -/
noncomputable def saddle (u : ℂ) : ℂ := phiC u + 2 * Real.pi * I

theorem expoD_saddle {u : ℂ} (h1 : 1 - exp (-saddle u - u) ∈ slitPlane)
    (h2 : 1 - exp (saddle u - u) ∈ slitPlane) (h : ‖expoD u (saddle u)‖ ≤ 1 / 40) :
    expoD u (saddle u) = 0 := by
  have hc : cosh (saddle u) = cosh u - 1 / 2 := by
    rw [← cosh_phiC, saddle, Complex.cosh, Complex.cosh, neg_add, Complex.exp_periodic,
      Complex.exp_add (-phiC u), Complex.exp_neg (2 * Real.pi * I), Complex.exp_two_pi_mul_I,
      inv_one, mul_one]
  have h3 : exp (expoD u (saddle u)) = 1 := by
    rw [expoD, Complex.exp_add, Complex.exp_add, Complex.exp_log (slitPlane_ne_zero h1),
      Complex.exp_log (slitPlane_ne_zero h2)]
    set w := saddle u
    have a1 : exp (w - u) = exp w * exp (-u) := by rw [← Complex.exp_add]; rfl
    have a2 : exp (-w - u) = exp (-w) * exp (-u) := by rw [← Complex.exp_add]; rfl
    have a3 : exp u * exp (-u) = 1 := by rw [← Complex.exp_add]; simp
    have a4 : exp w * exp (-w) = 1 := by rw [← Complex.exp_add]; simp
    rw [Complex.cosh, Complex.cosh] at hc
    rw [a1, a2]
    linear_combination (-exp w - exp (-w) + exp (-u)) * a3 + exp u * exp (-u) ^ 2 * a4 - 2 * hc
  obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.1 h3
  rcases eq_or_ne n 0 with rfl | h0
  · simpa using hn
  · exfalso
    rw [hn, norm_mul, Complex.norm_intCast, norm_mul, Complex.norm_I, mul_one, norm_mul,
      Complex.norm_real, Real.norm_of_nonneg Real.pi_pos.le, Complex.norm_two] at h
    have : (1 : ℝ) ≤ |(n : ℝ)| := by exact_mod_cast Int.one_le_abs h0
    nlinarith [Real.pi_gt_three]

end MathlibExt.MurakamiYokota
