import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle

/-!
# `FigureEightVolumeSaddle`, step 1 of 10: `kashaevProd_eq_sin`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.FigureEightVolume

open Real Finset

/-- **The Kashaev product in sin form.** The `k`-th factor of the figure-eight
    Kashaev invariant is `4ᵏ (∏ⱼ₌₁ᵏ sin(πj/N))²` — the `2 − 2cos = 4sin²`
    rewrite that turns `log ⟨4₁⟩` into a Lobachevsky Riemann sum. -/
theorem kashaevProd_eq_sin (N k : ℕ) :
    kashaevProd N k
      = 4 ^ k * (∏ j ∈ Finset.Icc 1 k, Real.sin (π * j / N)) ^ 2 := by
  unfold kashaevProd
  have hfac : ∀ j ∈ Finset.Icc 1 k,
      2 - 2 * Real.cos (2 * π * j / N) = 4 * Real.sin (π * j / N) ^ 2 := by
    intro j _
    have hx : 2 * π * (j : ℝ) / N = 2 * (π * j / N) := by ring
    rw [hx, two_sub_two_cos_two_mul]
  rw [Finset.prod_congr rfl hfac, Finset.prod_mul_distrib, Finset.prod_const,
    Finset.prod_pow, Nat.card_Icc, Nat.add_sub_cancel]

end QOU.Knot.FigureEightVolume
