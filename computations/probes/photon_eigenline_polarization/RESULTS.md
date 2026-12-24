# Photon eigenlines as polarization points: results (2026-12-22)

Scored against `PREREGISTRATION.md` (commit 98d7637a60f). Exact sympy throughout; output in `probe.json`.

| | hypothesis | result | verdict |
|---|---|---|---|
| H1 | relations hold for the 2×2 matrices | σ₀ = diag(q, −q⁻¹), σ₁ real symmetric (below); braid and quadratic relations hold identically | pass |
| H2 | Δ(φ) polynomial in φ over ℚ(q), conjugation-invariant | yes, both, for g = σ₀, σ₁ | pass |
| H3 | at real q > 1 both signs of Δ occur on real φ; the φ₀₁ = 0 slice has Δ ≥ 0 | q = 11/10, 729-point grid: 556 positive, 172 negative, 1 zero; φ₀₁ = 0 slice: 80 positive, 1 zero (φ = 0) | pass |
| H4 | at real q the two eigenlines are not orthogonal in the standard Hermitian form | inner product 1016501/6077500 ≠ 0 at (φ₀, φ₁, φ₀₁) = (1/2, 1/3, 1/5) | pass |
| H5 | at \|q\| = 1 the invariant form is definite and the eigenlines are orthogonal in it | the invariant form is unique up to scale at both test points but **definite at q = (3+4i)/5 and indefinite at q = (5+12i)/13**; the eigenlines are not orthogonal in it at either | **fail** |

σ₁ = [[−1/(q³ + q), −√(q⁴+q²+1)/(q²+1)], [−√(q⁴+q²+1)/(q²+1), q³/(q²+1)]]. The square root is
√([3]_q) up to q-powers, as usual for the orthogonal form.

## The closed form

Δ(φ) = tr ρ(P)² − 4 det ρ(P), times q⁴:

  (q²+1)² q² φ₀² + (q²+1)² q² φ₁² − 2q²(q⁴+1) φ₀φ₁ − 2q(q⁶−1)(φ₀ − φ₁)φ₀₁ + (q⁸ − 2q⁶ − q⁴ − 2q² + 1) φ₀₁².

On φ₀₁ = 0 it is (q²+1)²(φ₀² + φ₁²) − 2(q⁴+1)φ₀φ₁ over q². That is a positive-definite binary form,
because (q⁴+1) < (q²+1)². So **a photon without the chiral vertex term always has two real
polarization points ("linear"), and a complex-conjugate pair ("circular") needs φ₀₁ ≠ 0.** Every
coefficient lies in ℤ[q, q⁻¹], and Δ is a class function on the photon's B₃-conjugacy class, so it
depends only on the photon, not on the representative.

## Reading

- qou-tvrx (the dictionary λ): the eigenlines of ρ(P) are canonical points of ℙ¹ that conjugation
  moves equivariantly, so no dictionary λ is needed to name a photon's polarization points.
  Whether they are real (linear) or complex (circular) is the sign of Δ(φ), which is invariant.
- qou-qs2u open item 2 (no map φ ↦ p): this gives one, the two eigenlines of ρ(P). It is a map to an
  unordered pair of points of ℙ¹, not to a single point of S².
- qou-qs2u open item 1 and qou-8ava: at real q the two points of one photon are not Hermitian-
  orthogonal (H4). B₃ preserves an indefinite form there (Squier; SL(2,ℝ)), so "perpendicular"
  cannot mean Hermitian orthogonality at real q. This agrees with `PolarizationActionHecke.lean`.
- H5 failed in two ways. The invariant form on the unit circle is definite only on part of it: on
  the circle, positivity of Squier's form depends on the argument of q, and the second test point
  lies outside the positive arc. Also, the test used a generic photon rather than one whose image is
  self-adjoint for the form, as the preregistration worded it, so eigenline orthogonality was not
  to be expected. This is recorded as a fail and not repaired.

Nothing here changes a block. If the owner wants the Δ classification in the paper, it goes on a
card as a math change. A Lean statement of the φ₀₁ = 0 positivity over a commutative ordered ring
is a natural next step.
