import QOU.Transcendental.Zeta.CarlsonReduction.ZetaCarlsonNat

/-!
# `CarlsonReduction`, step 8 of 11: `zeta_neg_eq_of_interpolation`

Split from `QOU.Transcendental.Zeta.CarlsonReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonReduction.lean`.

Archimedean step: T3 zeta_neg_eq_of_interpolation
-/

namespace QOU.Transcendental.Zeta.CarlsonReduction
open Complex Filter Topology

/-- The single analytic input: `ζ(−s)/Γ(1+s)` has exponential type `< π` on `Re s ≥ 0`.
Proved in `QOU.Transcendental.Zeta.ZetaGrowth.zetaCarlsonType` (type `π/2 + 1`) from the
functional equation `ζ(−s)/Γ(1+s) = 2(2π)^{−(1+s)} cos(π(1+s)/2) ζ(1+s)` and the bound
`‖ζ(1+s)‖ ≤ 2(1+‖s‖)` on `Re s ≥ 0`, `‖s‖ ≥ 1` (Titchmarsh, *The theory of the Riemann
zeta-function*, §3.5, for the sharper logarithmic bound). -/
def ZetaCarlsonType : Prop := ∃ τ : ℝ, τ < Real.pi ∧ HasTypeOnRight zetaCarlson τ

/-- **The continuation of `ζ` to the left half-plane is determined by its rational values at
the negative integers, given the growth bound.** By Carlson's theorem and the type bound,
any `G` holomorphic on `Re s > 0`, continuous on `Re s ≥ 0`, of type `< π`, with
`G(n) = (−1)ⁿ B_{n+1}/((n+1)·n!)`, gives `ζ(−s) = Γ(1+s)·G(s)` for every `Re s ≥ 0`.
The growth bound is proved; the unconditional form is
`ZetaGrowth.zeta_neg_eq_of_interpolation'`. -/
theorem zeta_neg_eq_of_interpolation (hζ : ZetaCarlsonType) {G : ℂ → ℂ}
    {σ : ℝ} (hσ : σ < Real.pi) (hGd : DifferentiableOn ℂ G {z | 0 < z.re})
    (hGc : ContinuousOn G {z | 0 ≤ z.re}) (hG : HasTypeOnRight G σ)
    (hval : ∀ n : ℕ, G n = ((-1 : ℚ) ^ n * bernoulli (n + 1) / ((n + 1) * n.factorial) : ℚ)) :
    ∀ s : ℂ, 0 ≤ s.re → riemannZeta (-s) = Gamma (1 + s) * G s := by
  obtain ⟨τ, hτ, hF⟩ := hζ
  intro s hs
  have e := eq_of_eq_on_nat hτ hσ differentiableOn_zetaCarlson hGd continuousOn_zetaCarlson hGc
    hF hG (fun n => by rw [zetaCarlson_nat, hval]) s hs
  have hΓ : Gamma (1 + s) ≠ 0 := Gamma_ne_zero (fun m h => by
    have := congrArg re h
    simp at this; linarith [(m.cast_nonneg : (0 : ℝ) ≤ m)])
  rw [← e, zetaCarlson, mul_comm, inv_mul_cancel_right₀ hΓ]

end QOU.Transcendental.Zeta.CarlsonReduction
