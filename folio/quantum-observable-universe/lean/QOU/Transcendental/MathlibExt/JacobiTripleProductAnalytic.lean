import QOU.Transcendental.MathlibExt.JacobiTripleProductAnalytic.ProdEqTsum

/-!
# MathlibExt.JacobiTripleProductAnalytic — the Jacobi triple product over `ℂ`

`jacobiTripleProduct` proves the statement `MathlibExt.QPochhammerTheta.JacobiTripleProduct`:

  `Σ_{k ∈ ℤ} (−1)^k q^{k(k+1)/2} t^k = (qt;q)_∞ (t⁻¹;q)_∞ (q;q)_∞`, `t ≠ 0`, `0 < ‖q‖ < 1`.

The finite bilateral Rothe identity (`MathlibExt.JacobiTripleProduct.bilateral_rothe_gw_units`)
is the same statement at stage `N`, with the central `q`-binomials `[2N, N+k]` as weights. Each
weight tends to `1/(q;q)_∞` and all of them are bounded by one constant, because `(q;q)_n` and
its inverse are convergent sequences. Dominated convergence for series gives the limit.

Archimedean step: T2 jacobiTripleProduct

-- Ref: [andrews1976] Andrews, The Theory of Partitions (1976), Theorem 2.8
-- Ref: [garoufalidis-wheeler-modular] §2.1, eq. (46)
-/

set_option autoImplicit false

namespace MathlibExt.JacobiTripleProductAnalytic

open Filter Topology Finset MathlibExt.QEulerSeries MathlibExt.JacobiTripleProduct
open MathlibExt.QPochhammerTheta (qPochInf jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable tri)
open QOU.Core.QGammaTower (cPoch)

variable {q : ℂ}

/-- **The Jacobi triple product**: `Σ_{k ∈ ℤ} (−1)^k q^{k(k+1)/2} t^k =
(qt;q)_∞ (t⁻¹;q)_∞ (q;q)_∞` for `t ≠ 0`, `0 < ‖q‖ < 1`. -/
theorem jacobiTripleProduct : MathlibExt.QPochhammerTheta.JacobiTripleProduct := by
  intro t q ht hq0 hq
  obtain ⟨C, hC⟩ := exists_bound_central hq
  have hs : Summable fun k => ‖jacobiThetaTerm t q k‖ * C :=
    (jacobiThetaTerm_summable ht hq0 hq).norm.mul_right C
  have h1 := tendsto_tsum_of_dominated_convergence (𝓕 := atTop)
    (f := fun N k => jacobiThetaTerm t q k * central q N k)
    (g := fun k => jacobiThetaTerm t q k * (pochInf q q)⁻¹) hs
    (fun k => (tendsto_central hq k).const_mul _)
    (Eventually.of_forall fun N k => by
      rw [norm_mul]; exact mul_le_mul_of_nonneg_left (hC N k) (norm_nonneg _))
  simp only [← prod_eq_tsum ht] at h1
  have h2 := (tendsto_cPoch hq (q * t)).mul (tendsto_cPoch hq t⁻¹)
  have h3 := tendsto_nhds_unique h2 h1
  rw [tsum_mul_right] at h3
  change _ = pochInf q (q * t) * pochInf q t⁻¹ * pochInf q q
  rw [h3, mul_assoc, inv_mul_cancel₀ (pochInf_ne_zero hq hq), mul_one]; rfl

end MathlibExt.JacobiTripleProductAnalytic
