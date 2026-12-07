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

Each is a primary conjecture (§3b-cond): a `Prop` class with no instance. Proved here, under the
classes: the share of a nucleon of degree `≤ 3` is `1`, every nucleon's total bond share is at
most `3`, and the pair weight is `m_e·(1 + q)/ħ_q³·b₁`. The value of `b₁` and of `q₀` are not
part of this file, which is generic over a field.
-/

namespace QOU.Nuclear.ProductionBindingHypotheses

open QOU.Nuclear.CKMWebPortCapAndModeSum QOU.MassTheory.MTower.SpectralLoopCurrent

/-- **Conjecture (no instance): the three-strand port cap.** `share d` is the share of a degree-`d`
nucleon's binding budget given to each of its bonds; the conjecture is that it is the cap of
three quark-strand ports, `min(1, 3/d)`. -/
class ThreeStrandPortCap (K : Type*) [Field K] [LinearOrder K] (share : K → K) : Prop where
  share_eq : ∀ d : K, share d = cap3Strand d

/-- Under the port cap, a nucleon with at most three bonds gives each bond its full weight. -/
theorem share_eq_one_of_le_three {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {share : K → K} [h : ThreeStrandPortCap K share] {d : K} (hd : d ≤ 3) : share d = 1 := by
  rw [h.share_eq d]
  unfold cap3Strand
  split_ifs with h0
  · rfl
  · have hd0 : 0 < d := lt_of_not_ge h0
    have : 1 ≤ 3 / d := by rw [le_div_iff₀ hd0]; linarith
    exact min_eq_left this

/-- Under the port cap, the total share a nucleon of degree `d ≥ 0` hands out is at most `3`. -/
theorem total_share_le_three {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {share : K → K} [h : ThreeStrandPortCap K share] {d : K} (hd : 0 ≤ d) : d * share d ≤ 3 := by
  rw [h.share_eq d]
  unfold cap3Strand
  split_ifs with h0
  · have : d = 0 := le_antisymm h0 hd
    subst this; norm_num
  · have hd0 : 0 < d := lt_of_not_ge h0
    calc d * min 1 (3 / d) ≤ d * (3 / d) := mul_le_mul_of_nonneg_left (min_le_right _ _) hd
      _ = 3 := by field_simp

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
