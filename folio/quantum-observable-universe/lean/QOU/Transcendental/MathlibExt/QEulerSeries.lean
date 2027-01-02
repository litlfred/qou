import QOU.Transcendental.MathlibExt.QEulerSeries.NormRecTermMono

/-!
# MathlibExt.QEulerSeries — Euler's two `q`-series and the Jackson sum

Over any complete normed commutative ring with `‖1‖ = 1`, for `‖q‖ < 1` (the denominators
`(q;q)_n` are units, and `1/u` is `Ring.inverse u`):

* `pochInf_eq_tsum_eulerTerm`: `(z;q)_∞ = Σ (−1)ⁿ q^{n(n−1)/2} zⁿ/(q;q)_n` for every `z`,
  the infinite form of Rothe's theorem (`QOU.Core.QRothe.rothe`);
* `pochInf_mul_tsum_recTerm`: `(z;q)_∞ · Σ zⁿ/(q;q)_n = 1` for `‖z‖ < 1`;
* `hasSum_jackson_ring`: `Σ zⁿ (q^{n+1};q)_∞ = (q;q)_∞/(z;q)_∞` for `‖z‖ < 1`, and
  `hasSum_jackson` over a field; at `z = q^x` this is the Jackson integral of the `q`-Gamma
  function (place 3 of the `q`-Gamma plan, issue #11976).

Both series satisfy a first-order `q`-difference equation, term by term; iterating it `N` times
and letting `N → ∞` gives the product. The ring may be `ℝ`, `ℂ`, a
`p`-adic field, or a commutative Banach algebra over one of them.

Archimedean step: T2 norm_inv_pochInf_le

-- Ref: [gasper-rahman-2004] G. Gasper, M. Rahman, *Basic Hypergeometric Series*, 2nd ed.,
--   CUP 2004, §1.3 (Euler's identities) and §1.10–1.11 (the `q`-Gamma function, Jackson integral).
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {𝕜 : Type*} [NormedField 𝕜]
variable [CompleteSpace 𝕜]

/-- `1/(z;q)_∞` is bounded on `‖z‖ ≤ ‖w‖ < 1` by the majorant series at `w`. -/
theorem norm_inv_pochInf_le {q z w : 𝕜} (hq : ‖q‖ < 1) (hw : ‖w‖ < 1) (h : ‖z‖ ≤ ‖w‖) :
    ‖(pochInf q z)⁻¹‖ ≤ ∑' n, ‖recTerm q w n‖ := by
  have hz : ‖z‖ < 1 := h.trans_lt hw
  have s1 : Summable fun n => ‖recTerm q z n‖ := summable_recTerm hq hz
  have s2 : Summable fun n => ‖recTerm q w n‖ := summable_recTerm hq hw
  rw [inv_pochInf hq hz]
  exact (norm_tsum_le_tsum_norm s1).trans (Summable.tsum_le_tsum (norm_recTerm_mono q h) s1 s2)

end MathlibExt.QEulerSeries
