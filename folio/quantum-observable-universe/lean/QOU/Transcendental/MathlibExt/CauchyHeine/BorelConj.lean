import QOU.Transcendental.MathlibExt.CauchyHeine.BorelDefs
import QOU.Transcendental.MathlibExt.CauchyHeine.CoeffUnique

/-!
# Complex conjugation of Borel transforms

One step of the chain in `SeveralSaddles.lean`.

Archimedean step: T3 borel_conj
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **Complex conjugation**: if `L'(−t)` is the complex conjugate of `L(−t)`, the coefficients are complex conjugate, and
`B'(conj ζ) = conj B(ζ)`. -/
theorem borel_conj {ι ι' : Type*} [Fintype ι] [Fintype ι'] {r A a a₁ a₁' ω ω' : ℝ} {κ κ' : ℂ} {L L' Φ₀ Φ₀' : ℂ → ℂ} {σ : ι → ℤˣ}
    {σ' : ι' → ℤˣ} {p : ι → ℕ → ℂ} {p' : ι' → ℕ → ℂ} {c : ι → ℂ} {c' : ι' → ℂ} {Φ : ι → ℂ → ℂ} {Φ' : ι' → ℂ → ℂ}
    {b b' : ℕ → ℂ} {B B' : ℂ → ℂ} (hr : 0 < r) (hB : IsBorelSum r A a a₁ ω κ L Φ₀ σ p c Φ b B)
    (hB' : IsBorelSum r A a a₁' ω' κ' L' Φ₀' σ' p' c' Φ' b' B')
    (hL : ∀ t ∈ Ioc 0 (r / 2), L' (-(t : ℂ)) = (starRingEnd ℂ) (L (-(t : ℂ)))) :
    (∀ n, b' n = (starRingEnd ℂ) (b n)) ∧ ∀ ζ ∈ Metric.ball (0 : ℂ) a, B' ((starRingEnd ℂ) ζ) = (starRingEnd ℂ) (B ζ) := by
  have e : b' = fun n => (starRingEnd ℂ) (b n) :=
    coeff_unique (f := fun t => L' (-(t : ℂ))) (half_pos hr) hB'.asymptotic fun N => by
      obtain ⟨C, hC⟩ := hB.asymptotic N
      refine ⟨C, fun t ht => ?_⟩
      have h := hC t ht
      rw [← norm_conj, map_sub, ← hL t ht, map_sum] at h
      simpa only [map_mul, map_pow, map_neg, conj_ofReal] using h
  refine ⟨congrFun e, fun ζ hζ => ?_⟩
  refine (hB'.hasSum _ (by simpa using hζ)).unique ((Complex.hasSum_conj'.2 (hB.hasSum ζ hζ)).congr_fun fun n => ?_)
  simp only [e, map_mul, map_div₀, map_pow, map_natCast]

end Complex.CauchyHeine
