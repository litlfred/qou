import Mathlib.Tactic
import QOU.Nuclear.CKMWebPortCapAndModeSum
import QOU.MassTheory.MTower.SpectralLoopCurrentBridge

/-!
# QOU.Nuclear.ProductionBindingHypotheses — the two hypotheses of the production binding

Conjecture carriers for `conj:three-strand-port-cap` and `conj:linear-spectral-measure`
(owner, 2026-12-04: "condtional needs conjecture in a paper and llinked in things like accuracy
dashboard... conditonallity should be clear").

The production binding (`computations/tetrahedral_3d_simplicial_binding.py`, evaluator
`TetrahedralSimplicialEvaluator`) has no fitted parameter but rests on two hypotheses that the
corpus does not derive:

* **port cap**: a nucleon of degree `d` gives each of its bonds the share `cap3Strand d =
  min(1, 3/d)` of its three quark-strand ports (a simplex then carries the geometric mean of its
  vertices' shares);
* **linear spectral measure**: the pair weight is `m_e · q·ℳ₁(q⁻¹) · b₁`, the cubic spectral pole
  `ℳ₁(x) = (1 + x)/(1 − x)³` taken at the linear argument `x = q⁻¹` (not, e.g., `q⁻²`), times the
  one-slot Markov bond coefficient `b₁`.

`LinearSpectralMeasure` is a primary conjecture (§3b-cond): a `Prop` class with no instance.
`ThreeStrandPortCap` is restated over natural degrees (owner card 2026-12-07) and has an instance
derived from three placement premises (`QOU.Nuclear.ThreeStrandPortCapDerivation`). Proved here,
under the classes: the share of a nucleon of degree `1..3` is `1`, every nucleon's total bond share is at
most `3`, and the pair weight is `m_e·(1 + q)/ħ_q³·b₁`. The value of `b₁` and of `q₀` are not
part of this file, which is generic over a field.
-/

namespace QOU.Nuclear.ProductionBindingHypotheses

open QOU.Nuclear.CKMWebPortCapAndModeSum QOU.MassTheory.MTower.SpectralLoopCurrent

/-- **Conjecture: the three-strand port cap** (restated over natural degrees, owner card
2026-12-07). `share d` is the share of a degree-`d` nucleon's binding budget given to each of its
bonds; the conjecture is that it is the cap of three quark-strand ports, `min(1, 3/d)`.
An instance is derived in `QOU.Nuclear.ThreeStrandPortCapDerivation` from the placement premises
`SymmetricSaturatedStrandPlacement` (one strand pair per bond, saturation, permutation
invariance), which carry no instance; so the class is conditional on those premises. -/
class ThreeStrandPortCap (K : Type*) [CommRing K] [LinearOrder K] (share : ℕ → K) : Prop where
  share_eq : ∀ d : ℕ, share d = cap3Strand (d : K)

/-- Under the port cap, a nucleon with between one and three bonds gives each bond its full
weight. -/
theorem share_eq_one_of_le_three {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {share : ℕ → K} [h : ThreeStrandPortCap K share] {d : ℕ}
    (hu : IsUnit (d : K)) (hd1 : 1 ≤ d) (hd : d ≤ 3) : share d = 1 := by
  rw [h.share_eq d]
  unfold cap3Strand
  have hd0 : (0 : K) < d := by exact_mod_cast hd1
  rw [if_neg (not_le.mpr hd0)]
  exact min_eq_left (one_le_mul_inverse hu hd0 (by exact_mod_cast hd))

/-- Under the port cap, the total share a nucleon of degree `d` hands out is at most `3`. -/
theorem total_share_le_three {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {share : ℕ → K} [h : ThreeStrandPortCap K share] (d : ℕ) : (d : K) * share d ≤ 3 := by
  rw [h.share_eq d]
  exact mul_cap3Strand_le_three (Nat.cast_nonneg d)

/-- **Conjecture (no instance): the linear spectral measure.** The pair weight `pairWeight` of the
production binding is `m_e · q·ℳ₁(q⁻¹) · b₁`: the cubic spectral pole at the linear argument
`q⁻¹`, times the one-slot Markov bond coefficient `b₁`. -/
class LinearSpectralMeasure (K : Type*) [Field K] (q me b1 pairWeight : K) : Prop where
  pair_eq : pairWeight = me * (q * spectralMultiplierM1 q⁻¹) * b1

/-- Under the linear spectral measure, the pair weight is `m_e·(1 + q)/ħ_q³·b₁`
(from `spectral_pole_enhances_k1_by_inv_hbar_cubed`). -/
theorem pairWeight_eq {K : Type*} [Field K] {q me b1 pairWeight : K}
    [h : LinearSpectralMeasure K q me b1 pairWeight]
    (hq0 : q ≠ 0) (hq1 : q ≠ 1) (hqm : q ≠ -1) (hq2 : 1 + q ^ 2 ≠ 0) :
    pairWeight = me * ((1 + q) / (hbarQ q) ^ 3) * b1 := by
  have h1q : IsUnit (1 - q) := isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr (Ne.symm hq1))
  have hpq : IsUnit (1 + q) := isUnit_iff_ne_zero.mpr (by
    intro h; apply hqm; linear_combination h)
  have hk := (spectral_pole_enhances_k1_by_inv_hbar_cubed.2.1 (isUnit_iff_ne_zero.mpr hq0) h1q hpq
    (isUnit_iff_ne_zero.mpr hq2)).2.1
  rw [Ring.inverse_eq_inv'] at hk
  rw [h.pair_eq, hk, div_eq_mul_inv]

end QOU.Nuclear.ProductionBindingHypotheses
