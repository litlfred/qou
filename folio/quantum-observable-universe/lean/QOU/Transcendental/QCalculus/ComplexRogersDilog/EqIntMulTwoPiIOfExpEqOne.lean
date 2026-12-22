import QOU.Transcendental.QCalculus.ComplexRogersDilog.CRogersLAddInvOfImNeg
import QOU.Transcendental.QCalculus.ComplexRogersDilog

/-! Chain step of `QOU.Transcendental.QCalculus.ComplexRogersDilog`: `eq_intMul_two_pi_I_of_exp_eq_one`. Statement and proof unchanged. -/

namespace QOU.MathlibExt
open Complex

/-- **A window pins the branch integer.** `exp u = 1` and
`Im u ∈ (2π(n−1), 2π(n+1))` force `u = n·2πi` — the window has width `4π` and
still contains only one multiple of `2π`, which is what makes the crude bounds
the saddle supplies sufficient. `Re u = 0` comes free; it is not a hypothesis. -/
theorem eq_intMul_two_pi_I_of_exp_eq_one {u : ℂ} {n : ℤ} (h : Complex.exp u = 1)
    (hlo : (2 * (n : ℝ) - 2) * Real.pi < u.im)
    (hhi : u.im < (2 * (n : ℝ) + 2) * Real.pi) :
    u = (n : ℂ) * (2 * (Real.pi : ℂ) * Complex.I) := by
  have hpi : (0 : ℝ) < Real.pi := Real.pi_pos
  obtain ⟨m, hm⟩ := Complex.exp_eq_one_iff.mp h
  have him : u.im = 2 * (m : ℝ) * Real.pi := by
    rw [hm]
    simp [Complex.mul_im, Complex.ofReal_im, Complex.ofReal_re]
    ring
  rw [him] at hlo hhi
  have hmn : m = n := by
    have h1 : (2 * (n : ℝ) - 2) < 2 * (m : ℝ) := by nlinarith
    have h2 : (2 * (m : ℝ)) < 2 * (n : ℝ) + 2 := by nlinarith
    have h1' : (2 * n - 2 : ℤ) < 2 * m := by exact_mod_cast h1
    have h2' : (2 * m : ℤ) < 2 * n + 2 := by exact_mod_cast h2
    omega
  rw [hm, hmn]

end QOU.MathlibExt
