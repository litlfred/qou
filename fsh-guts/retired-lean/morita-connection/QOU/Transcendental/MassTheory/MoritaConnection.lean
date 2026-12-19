import Mathlib.MeasureTheory.Integral.CircleIntegral
import Mathlib.Analysis.SpecialFunctions.Pow.Complex
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Analysis.Complex.Basic

/-!
# Morita's connection formula for the Hahn–Exton `q`-Bessel equation (state only)

Bean `qou-dhdn`, issue #13895. **Statement only: no downstream declaration uses it, and nothing in
the corpus is claimed to follow from it.** The result is a cited one (Morita 2011, arXiv 1105.1998,
§2.3 and Theorem 1); the single `sorry` is the analytic proof, which is out of reach here.

**Scope: `0 < ‖p‖ < 1` only**, where `p` is Morita's base and `q = p²`. The corpus evaluates at
a base greater than one; the formula is *not* claimed there (the series `1φ1` is entire for a base
above one, but the `p`-Laplace contour argument is not available, and base `1/p` is a different
function, see `computations/probes/hahn_exton_morita_connection/FINDINGS.md`).

The base ring is `ℂ` because the statement uses an infinite product, a `tsum` and a contour
integral; this is an archimedean construction (§7c).

What is stated is the residue-sum form of §2.3, i.e. the `p`-Laplace transform of the `p`-Borel
transform `g(τ) = 1/((−p^{2ν+2}τ; p)_∞ (−p²τ; p)_∞)` equals the two-term `θ_p`-weighted
`1φ1` combination. Theorem 1 as printed is this identity divided by the normalising factor
`θ_p(−p^{ν+2}/x)`. The identity was checked numerically (60 digits, two parameter points) by the probe
above; that is evidence, not a proof. We write `c = p^{2ν}`, so `p^{2ν+2} = c p²`, `p^{1+2ν} = p c`,
`p^{1−2ν} = p / c`, `p^{−2ν} = c⁻¹`.

-- Ref: [morita2011] arXiv:1105.1998 Theorem 1 and §2.3 (proof of the connection formula)
-/

namespace QOU.Transcendental.MassTheory.MoritaConnection

open Complex

/-- Finite `q`-Pochhammer symbol `(a; q)_n = ∏_{k<n} (1 - a q^k)`. -/
noncomputable def qPochFin (a q : ℂ) (n : ℕ) : ℂ := ∏ k ∈ Finset.range n, (1 - a * q ^ k)

/-- Infinite `q`-Pochhammer symbol `(a; q)_∞ = ∏_{k≥0} (1 - a q^k)`. For `‖q‖ < 1` the product
converges; outside that range `tprod` returns the junk value `1`, and no claim is made there. -/
noncomputable def qPochInf (a q : ℂ) : ℂ := ∏' k : ℕ, (1 - a * q ^ k)

/-- Jacobi theta function of Morita, Definition 1: `θ_p(z) = ∑_{n∈ℤ} p^{n(n-1)/2} z^n`
(equal to `(p, -z, -p/z; p)_∞` by the triple product; that identity is not used here). -/
noncomputable def theta (p z : ℂ) : ℂ := ∑' n : ℤ, p ^ (n * (n - 1) / 2) * z ^ n

/-- The series `₁φ₁(0; c; p, x) = ∑_{n≥0} (-1)^n p^{n(n-1)/2} x^n / ((p;p)_n (c;p)_n)`
(Morita's `1φ1(0, c; p, x)`). -/
noncomputable def phi11 (p c x : ℂ) : ℂ :=
  ∑' n : ℕ, (-1) ^ n * p ^ (n * (n - 1) / 2) * x ^ n / (qPochFin p p n * qPochFin c p n)

/-- The `p`-Borel transform `g(τ) = 1 / ((−c p² τ; p)_∞ (−p² τ; p)_∞)` of the formal
solution at infinity, with `c = p^{2ν}`. -/
noncomputable def borelG (p c τ : ℂ) : ℂ :=
  (qPochInf (-(c * p ^ 2) * τ) p * qPochInf (-(p ^ 2) * τ) p)⁻¹

/-- **Morita 2011, §2.3 / Theorem 1 (residue-sum form), for `0 < ‖p‖ < 1`; statement only.**
For `c = p^{2ν}` with `(c⁻¹; p)_∞ ≠ 0` and `(c; p)_∞ ≠ 0` (the non-integer-`ν` hypothesis) and
`0 < r < min (1/‖c p²‖) (1/‖p‖²)`, the `p`-Laplace transform
`(1/2πi) ∮_{‖τ‖=r} g(τ) θ_p(t/τ) dτ/τ` equals
`θ_p(−c p² t)/((c⁻¹, p; p)_∞) · 1φ1(0, p c; p, 1/t) +
 θ_p(−p² t)/((c, p; p)_∞) · 1φ1(0, p/c; p, c⁻¹/t)`. -/
theorem morita_connection_formula
    (p c t : ℂ) (hp0 : 0 < ‖p‖) (hp1 : ‖p‖ < 1) (hc : c ≠ 0) (ht : t ≠ 0)
    (h1 : qPochInf c⁻¹ p ≠ 0) (h2 : qPochInf c p ≠ 0)
    (r : ℝ) (hr0 : 0 < r) (hr : r < min (1 / ‖c * p ^ 2‖) (1 / ‖p‖ ^ 2)) :
    (1 / (2 * (Real.pi : ℂ) * I)) * (∮ τ in C(0, r), borelG p c τ * theta p (t / τ) / τ)
      = theta p (-(c * p ^ 2) * t) / (qPochInf c⁻¹ p * qPochInf p p) * phi11 p (p * c) (1 / t)
        + theta p (-(p ^ 2) * t) / (qPochInf c p * qPochInf p p) * phi11 p (p / c) (c⁻¹ * (1 / t)) := by
  -- Ref: [morita2011] arXiv:1105.1998 §2.3 (Borel–Laplace; residues at τ = -p^{-2ν-2-k}, -p^{-2-k})
  sorry

end QOU.Transcendental.MassTheory.MoritaConnection
