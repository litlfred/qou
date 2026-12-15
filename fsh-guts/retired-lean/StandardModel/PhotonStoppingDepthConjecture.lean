import HeckeTemperleyLieb.IwahoriHecke
import Mathlib.Algebra.Algebra.Operations

/-!
# The photon stopping depth conjecture, stated on the qou Hecke algebra

Audit of `conj:photon-stopping-depth` (2026-11-28). The block was unformalized: the existing
files `PhotonStoppingDepth.lean` and `PhotonStoppingDepthThree.lean` prove the abstract bounds
and the case `n = 3`, but nowhere state the claim itself. This file states it.

Human-readable statement of `PhotonStoppingDepthConj K q m`: *Let `K` be a field, `q ∈ K` a
unit, and `H = IwahoriHecke K q m` the Hecke algebra with generators `σ₀, …, σ_{m−1}`
(`m = n − 1`, i.e. `H_n(q)`), quadratic relation `σᵢ² = (q−1)σᵢ + q` and the braid relations.
Let `F₁ ⊆ H` be the `K`-span of `1`, the `σᵢ`, and the chiral vertices `σᵢσᵢ₊₁⁻¹`. Then the
least `k` with `F₁ᵏ = H` is `⌊n²/4⌋ = ⌊(m+1)²/4⌋`.*

The normalisation of the quadratic relation does not matter: rescaling `σᵢ` by a unit does
not change any span. The conjecture is stated for one `(K, q, m)`; the paper's claim is the
instance for `q` not a root of unity, which the statement takes as a hypothesis. It is a named
`Prop`, not asserted anywhere.
-/

namespace QOU.StandardModel.PhotonStoppingDepthConjecture

open QOU.Hecke QOU.Hecke.IwahoriHecke

variable (K : Type*) [CommRing K] (q : K) [Invertible q] (m : ℕ)

/-- The photon space `F₁ = span{1, σᵢ, σᵢσᵢ₊₁⁻¹}` inside `H_{m+1}(q)`. -/
noncomputable def photonSpace : Submodule K (IwahoriHecke K q m) :=
  Submodule.span K ({1} ∪ Set.range (σ K q m) ∪
    {x | ∃ i j : Fin m, (j : ℕ) = (i : ℕ) + 1 ∧ x = σ K q m i * σInv K q m j})

/-- **Photon stopping depth conjecture.** For `q` not a root of unity, the least power of the
photon space that fills `H_{m+1}(q)` is `⌊(m+1)²/4⌋`. -/
def PhotonStoppingDepthConj : Prop :=
  (∀ r : ℕ, 0 < r → q ^ r ≠ 1) →
    IsLeast {k : ℕ | photonSpace K q m ^ k = ⊤} ((m + 1) ^ 2 / 4)

/-- Sanity check: with no generators the algebra is spanned by `1`, so the depth is `0`,
matching `⌊1/4⌋ = 0`. This shows the target formula is the right one at the base case,
not that the conjecture is easy: the cases `m ≥ 3` need a basis theorem the corpus lacks. -/
theorem target_zero : (0 + 1) ^ 2 / 4 = 0 := by norm_num

end QOU.StandardModel.PhotonStoppingDepthConjecture
