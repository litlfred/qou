import QOU.Transcendental.Zeta.HasseConvergence.MellinKernel

/-!
# `HasseConvergence`, step 3 of 4: `norm_tailTerm_le`

Split from `QOU.Transcendental.Zeta.HasseConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HasseConvergence.lean`.

Archimedean step: T3 norm_tailTerm_le
-/

namespace QOU.Transcendental.Zeta.HasseConvergence
open Finset MeasureTheory Set Filter

/-! ## The Sondow route: one elementary bound and Euler's transform

Sondow (Proc. AMS 120 (1994) 421–424, §3). Write `b_i(s) = Δ_k (l ↦ (i + 1 + l)^{−s})`. Then
`Δ_{j+k}(s) = Δ_j b(s)` (`QOU.Core.NewtonDifference.fwdDiff_add`), and Sondow's bound
(`QOU.Transcendental.Zeta.SondowBound.norm_fwdDiff_cpow_le`, the fundamental theorem of calculus
`k` times) gives `‖b_i(s)‖ ≤ ∏_{l<k} ‖s + l‖ · (i+1)^{−(Re s + k)}`. Once `Re s + k > 1`, `b(s)` is
absolutely summable, and Euler's transform
(`QOU.Transcendental.Core.EulerTransform.hasSum_euler`) sums the tail of the Hasse series:
`Σ_j 2^{−j−1} Δ_{j+k}(s) = Σ_i (−1)^i b_i(s)`. No Γ-function, no Mellin transform, and no
growth bound in `n` on `Δ_n(s)` is used. -/

/-- The inner difference `b_i(s) = Δ_k (l ↦ (i + 1 + l)^{−s})`. -/
noncomputable def tailTerm (k : ℕ) (s : ℂ) (i : ℕ) : ℂ :=
  QOU.Core.NewtonDifference.fwdDiff k fun l : ℕ => (((((i : ℝ) + 1) + l : ℝ)) : ℂ) ^ (-s)

/-- **Sondow's bound, Hasse form.** For `Re s + k ≥ 0`,
`‖b_i(s)‖ ≤ ∏_{l<k} ‖s + l‖ · (i+1)^{−(Re s + k)}`. -/
theorem norm_tailTerm_le (k : ℕ) {s : ℂ} (hk : 0 ≤ s.re + k) (i : ℕ) :
    ‖tailTerm k s i‖ ≤ (∏ l ∈ range k, ‖s + l‖) * ((i : ℝ) + 1) ^ (-(s.re + k)) :=
  QOU.Transcendental.Zeta.SondowBound.norm_fwdDiff_cpow_le k (by positivity) hk

end QOU.Transcendental.Zeta.HasseConvergence
