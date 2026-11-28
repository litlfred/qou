import Leitner2005.Thesis
import Leitner2005.ThesisSkewed

/-!
# Thesis statements whose proofs are pending

Statements of numbered results of F. C. Leitner's 2005 thesis that are **formalised but not
proved**. Each proof is `sorry`, and the block that points here says "statement formalized, proof
pending". Nothing in this file is claimed proved; `#print axioms` on it shows `sorryAx`.

* `prop_2_2_5`: Proposition 2.2.5. `½{ , }` integrates to order `n` iff `π_<` does. The intended
  proof (erratum E2.9, the thesis gives none) transports a deformation along
  `f = id − λφ`, with `φ` from `lem_2_2_4`. It needs the inverse of `f` modulo `λⁿ⁺¹` and the
  transported coefficient maps, which are not yet written.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 2.2.5.
-/

namespace Leitner2005.Thesis

open MvPolynomial

variable {σ : Type*} [Fintype σ] [LinearOrder σ] {k : Type*} [CommRing k]

/-- `π_<` as a `k`-bilinear map. -/
noncomputable def piLtBilin (br : σ → σ → MvPolynomial σ k) :
    MvPolynomial σ k →ₗ[k] MvPolynomial σ k →ₗ[k] MvPolynomial σ k :=
  ∑ α, ∑ β, if β < α then
    ((LinearMap.mul k (MvPolynomial σ k)).comp (pderiv α).toLinearMap).compl₂
      ((LinearMap.mulRight k (br α β)).comp (pderiv β).toLinearMap)
  else 0

/-- The KKS bracket `{ , }` as a `k`-bilinear map. -/
noncomputable def kksBilin (br : σ → σ → MvPolynomial σ k) :
    MvPolynomial σ k →ₗ[k] MvPolynomial σ k →ₗ[k] MvPolynomial σ k :=
  ∑ α, ∑ β,
    ((LinearMap.mul k (MvPolynomial σ k)).comp (pderiv α).toLinearMap).compl₂
      ((LinearMap.mulRight k (br α β)).comp (pderiv β).toLinearMap)

theorem piLtBilin_apply (br : σ → σ → MvPolynomial σ k) (a b : MvPolynomial σ k) :
    piLtBilin br a b = piLt br a b := by
  simp only [piLtBilin, piLt, LinearMap.coeFn_sum, Finset.sum_apply]
  refine Finset.sum_congr rfl fun α _ => Finset.sum_congr rfl fun β _ => ?_
  split_ifs <;> simp [mul_assoc]

theorem kksBilin_apply (br : σ → σ → MvPolynomial σ k) (a b : MvPolynomial σ k) :
    kksBilin br a b = kks br a b := by
  simp [kksBilin, kks, LinearMap.coeFn_sum, Finset.sum_apply, mul_assoc]

/-- **Proposition 2.2.5** (statement formalized, proof pending). For an alternating bracket and
`2` invertible in `k`, the infinitesimal `½{ , }` lifts to a deformation of order `n` of `S𝔤` iff
the infinitesimal `π_<` does. -/
theorem prop_2_2_5 [Invertible (2 : k)] (br : σ → σ → MvPolynomial σ k)
    (hskew : ∀ α β, br β α = -br α β) (n : ℕ∞) :
    (∃ D : Deformation k (MvPolynomial σ k) n, D.star 1 = (⅟2 : k) • kksBilin br) ↔
      (∃ E : Deformation k (MvPolynomial σ k) n, E.star 1 = piLtBilin br) := by
  sorry

end Leitner2005.Thesis
