import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Dimension.Finrank
import MathlibExt.DeligneGoncharovNumbers
import MathlibExt.PolylogWords

/-!
# Multiple polylogarithm values at roots of unity

For a word `(s₁, ζ₁), …, (sₙ, ζₙ)` of positive integers and `N`-th roots of unity with `(s₁, ζ₁) ≠ (1, 1)` the multiple
polylogarithm value is

  `Li_{s₁,…,sₙ}(ζ₁, …, ζₙ) = ∑_{k₁ > … > kₙ > 0} ζ₁^k₁ ⋯ ζₙ^kₙ / (k₁^s₁ ⋯ kₙ^sₙ)`,

the limit of the partial sums over `k₁ ≤ K`. Its weight is `s₁ + ⋯ + sₙ` and its level is `N`.

* `polylogSum`: the partial sums.
* `polylogSpan w N`: the `ℚ`-subspace of `ℂ` spanned by the values, `MPV(w, N)` in the source.
* `DeligneGoncharovBound w N`: the statement `d(w, N) ≤ D(w, N)`.

-- Ref: [zhao2008-mpl-roots-of-unity] J. Zhao, arXiv:0810.1064, equation (1) and Proposition 1, which cites Deligne and
Goncharov, 5.25.
-/

set_option autoImplicit false

open Filter Topology

/-- The partial sum over `K ≥ k₁ > … > kₙ > 0`. -/
noncomputable def polylogSum : List (ℕ × ℂ) → ℕ → ℂ
  | [], _ => 1
  | a :: l, K => ∑ k ∈ Finset.range K, a.2 ^ (k + 1) / ((k + 1 : ℕ) : ℂ) ^ a.1 * polylogSum l k

/-- **The span of the multiple polylogarithm values** of weight `w` at the `N`-th roots of unity. -/
noncomputable def polylogSpan (w N : ℕ) : Submodule ℚ ℂ :=
  Submodule.span ℚ {v | ∃ l : List (ℕ × ℂ), IsPolylogWord N w l ∧ Tendsto (polylogSum l) atTop (𝓝 v)}

/-- **The bound of Deligne and Goncharov**: the values of weight `w` at the `N`-th roots of unity span a rational space
of dimension at most `D(w, N)`, for every `N ≥ 1`.

Cited result: arxiv-0810.1064v1#proposition:1 -/
def DeligneGoncharovBound (w N : ℕ) : Prop := 1 ≤ N → (Module.finrank ℚ (polylogSpan w N) : ℤ) ≤ dgNumber w N
