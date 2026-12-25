import QOU.Transcendental.MathlibExt.ArithmeticHomologyDimension.BasicClassBijectiveOfLe

/-!
# The dimension of the rational homology of arithmetic groups

Let `K` be a number field with `r₁` real and `r₂` complex places, and let `Γ` be a subgroup of
`GL_N(K)` that is commensurable with `GL_N(𝓞)`.  For `0 < q` and `16 q + 2 ≤ N`, the dimension of
`H_q(Γ; ℚ)` is the coefficient of `X^q` in the product of `(1 + X)^(r₁ + r₂ - 1)`, the `r₁`-th power
of `∏ (1 + X^(4 i + 5))` and the `r₂`-th power of `∏ (1 + X^(2 i + 3))`.

Reference: A. Borel, *Stable real cohomology of arithmetic groups*, Ann. Sci. ÉNS 7 (1974), 235–272.

Archimedean step: T3 `GeneralLinear.finrank_rational_homology`
-/

namespace MathlibExt.GeneralLinear

open LieCohomology NumberField Module

variable {K : Type} [Field K] [NumberField K] {N : ℕ} {Γ : Subgroup (GLK K (Fin N))}

/-- **The rational homology of an arithmetic group in the stable range.** -/
theorem finrank_rational_homology (hΓ : Γ.Commensurable (integerGroup K (Fin N))) {q : ℕ}
    (hq : 1 ≤ q) (hN : 16 * q + 2 ≤ N) :
    Module.Finite ℚ (groupHomology (Rep.trivial ℚ Γ ℚ) q) ∧
      finrank ℚ (groupHomology (Rep.trivial ℚ Γ ℚ) q) = PowerSeries.coeff q
        (normOneSeries (InfinitePlace.nrRealPlaces K) (InfinitePlace.nrComplexPlaces K) N) := by
  obtain ⟨q, rfl⟩ := Nat.exists_eq_add_of_le' hq
  let _ : Fintype {w : InfinitePlace K // w.IsReal} := Fintype.ofFinite _
  let _ : Fintype {w : InfinitePlace K // w.IsComplex} := Fintype.ofFinite _
  have hc : realCount ℝ (fun w : Places K => PlaceField w) = InfinitePlace.nrRealPlaces K ∧
      complexCount ℝ (fun w : Places K => PlaceField w) = InfinitePlace.nrComplexPlaces K := by
    have h := counts_sum ℝ (fun w : Places K => PlaceField w)
      (fun _ => Module.finrank_self ℝ) fun _ => by
        change finrank ℝ ℂ ≠ 1
        rw [Complex.finrank_real_complex]
        decide
    exact ⟨by convert h.1, by convert h.2⟩
  have h₁ := finrank_homology_of_basicForms (by rw [Fintype.card_fin]; omega) _
    (basicClass_bijective_of_le hΓ hN)
  rw [Fintype.card_fin, hc.1, hc.2] at h₁
  exact h₁

end MathlibExt.GeneralLinear
