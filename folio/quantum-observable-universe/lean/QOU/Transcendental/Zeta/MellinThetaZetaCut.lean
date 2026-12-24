import QOU.Transcendental.Zeta.MellinThetaCut
import Mathlib.NumberTheory.LSeries.RiemannZeta

/-!
# `Γ_ℝ(s) ζ(s)` as the Mellin transform of `θ − 1`, for real `s > 1`, as a located cut

With `a = s/2`, the cut of `MellinThetaCut` has the point
`π^(−s/2) Γ(s/2) · Re ζ(s)` for real `s > 1`: the Dirichlet series of `ζ` is the sum of the
termwise Mellin values. Together with `ThetaPoissonCut` (the Poisson identity as cuts) this puts
both inputs of Riemann's theta proof of the functional equation in located-cut form on `s > 1`.
The continuation of the identity to the strip is not claimed here.

Literature: Riemann (1859); Edwards §1.6. Archimedean step: T3 `mellin_theta_zeta_convergesTo`.

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.Zeta.MellinThetaZetaCut

open QOU.Core.CutLimit

/-- **Mellin transform of `θ − 1` is `Γ_ℝ(s) ζ(s)`, as a located cut (real `s > 1`).** -/
theorem mellin_theta_zeta_convergesTo {s : ℝ} (hs : 1 < s) :
    ConvergesTo
      (fun N : ℕ => ∫ t in Set.Ioc (1 / ((N : ℝ) + 1)) ((N : ℝ) + 1),
        t ^ (s / 2 - 1) * ∑' n : ℕ, Real.exp (-(Real.pi * (((n : ℝ) + 1) ^ 2) * t)))
      ((1 / Real.pi) ^ (s / 2) * Real.Gamma (s / 2) * (riemannZeta (s : ℂ)).re) := by
  have h := QOU.Transcendental.Zeta.MellinThetaCut.mellin_theta_convergesTo
    (a := s / 2) (by linarith)
  have hz : riemannZeta (s : ℂ) = ((∑' n : ℕ, 1 / ((n : ℝ) + 1) ^ s : ℝ) : ℂ) := by
    rw [zeta_eq_tsum_one_div_nat_add_one_cpow (by simpa using hs), Complex.ofReal_tsum]
    refine tsum_congr fun n => ?_
    have hn : (0 : ℝ) ≤ (n : ℝ) + 1 := by positivity
    push_cast
    rw [← Complex.ofReal_natCast, ← Complex.ofReal_one, ← Complex.ofReal_add,
      ← Complex.ofReal_cpow hn]
  have hre : (riemannZeta (s : ℂ)).re = ∑' n : ℕ, 1 / ((n : ℝ) + 1) ^ s := by
    rw [hz, Complex.ofReal_re]
  have hpt : (∑' n : ℕ, (1 / (Real.pi * (((n : ℝ) + 1) ^ 2))) ^ (s / 2) * Real.Gamma (s / 2)) =
      (1 / Real.pi) ^ (s / 2) * Real.Gamma (s / 2) * (riemannZeta (s : ℂ)).re := by
    rw [hre, ← tsum_mul_left]
    refine tsum_congr fun n => ?_
    have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    have e : 1 / (Real.pi * (((n : ℝ) + 1) ^ 2)) = (1 / Real.pi) * (1 / ((n : ℝ) + 1)) ^ 2 := by
      field_simp
    rw [e, Real.mul_rpow (by positivity) (by positivity), ← Real.rpow_natCast,
      ← Real.rpow_mul (by positivity), Real.div_rpow zero_le_one hn.le, Real.one_rpow]
    norm_num
    ring_nf
  rwa [hpt] at h

end QOU.Transcendental.Zeta.MellinThetaZetaCut
