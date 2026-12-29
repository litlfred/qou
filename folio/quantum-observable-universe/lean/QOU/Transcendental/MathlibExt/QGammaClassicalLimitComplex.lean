import QOU.Transcendental.MathlibExt.QGammaClassicalLimitComplex.TendstoQGammaInv

/-!
# MathlibExt.QGammaClassicalLimitComplex — `Γ_q(s) → Γ(s)` as `q → 1⁻`, complex `s`

* `tendsto_qGammaInv`: `1/Γ_q(s) → 1/Γ(s)` for every complex `s`.
* `tendsto_qGamma`: `Γ_q(s) → Γ(s)` for every complex `s` other than `0, −1, −2, …`.

This completes place 4c of the `q`-Gamma plan (issue #11976); `QGammaClassicalLimit` is the case of
real `x > 0`. The Jackson weights are positive, so `|Γ_q(s)| ≤ Γ_q(re s)` (`norm_qGamma_le`), and
log-convexity bounds `Γ_q` near each point of `0 < re s`, uniformly for `q` near 1. The Vitali–Porter
theorem extends the real limit to that half plane, and `1/Γ_q(s) = [s]_q /Γ_q(s+1)` to the plane.

Archimedean step: T1 tendsto_qGamma

-- Ref: [askey1978] R. Askey, *The q-gamma and q-beta functions*, Applicable Analysis 8(2)
--   (1978), 125–141; [gasper-rahman-2004] G. Gasper, M. Rahman, *Basic Hypergeometric Series*,
--   2nd ed., CUP 2004, §1.10.
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower MathlibExt.QGamma

/-- **The classical limit, complex form**: `Γ_q(s) → Γ(s)` as `q → 1⁻`, for every complex `s` that
is not a pole `0, −1, −2, …` of `Γ`. -/
theorem tendsto_qGamma {s : ℂ} (hs : ∀ m : ℕ, s ≠ -m) :
    Tendsto (fun q : ℝ => qGamma q s) (𝓝[<] 1) (𝓝 (Complex.Gamma s)) := by
  have h := (tendsto_qGammaInv s).inv₀ (inv_ne_zero (Complex.Gamma_ne_zero hs))
  rw [inv_inv] at h
  refine h.congr fun q => ?_
  rw [qGammaInv, qGamma, inv_div, mul_comm, div_eq_mul_inv, mul_inv, ← Complex.cpow_neg, neg_sub]
  ring

end MathlibExt.QGammaClassicalLimit
