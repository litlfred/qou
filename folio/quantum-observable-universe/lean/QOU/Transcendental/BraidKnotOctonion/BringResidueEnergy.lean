/-
# The residue dependence of the Bring energy

Owner, 2026-10-12: "derive the residue dependence of the Bring energy" (bean `qou-jfx8`). Inputs, all
already on record: the canonical fibre linking residue `ℓ = −1/6` (geodesic ruling,
`BringUTContactChirality` §9), the convolution flow `σ^t = q^t P_S + q^{−t} e^{iπt} P_A` with branch
`σ ↔ e^{+iπ}` (`ConvolutionFlowFibre`), the single-segment collision state (Part A of
`SegmentCollisionDatum`: the collision sees only the Markov value of the bridge letter), and the
convention-D channel weights `w_S = (q⁴+q²+1)/(q²+1)²`, `w_A = q²/(q²+1)²` (Part B).

## Where the residue enters (the modelling step, stated)

A full twist `σ²` adds linking number `1` between two strands. Two fibre strands of `UT(Σ₄)` have
ambient linking `ℓ`, so in the local braid model the ambient linking enters as the fractional twist
`σ^{2ℓ}`, i.e. the convolution flow at time `t = 2ℓ`. For the abelian (linking/writhe) part this is
exact: linking is additive and a local twist and an ambient linking contribute the same way. Using
the Hecke flow `σ^t` for the full non-abelian part is the identification made here; it is a
modelling step, not a theorem. **Tested (owner request 2026-10-12, `fractional_twist_consistency_probe.py`,
7/7):** on every H₃/H₆ block the fractional twist obeys the group law, `(σ^{2ℓ})⁶ = σ^{−2}`, far
commutativity, and the trace-level Markov property (`σ^t ∈ span{1, σ}`); but the BRAID RELATION FAILS for
fractional `t` on the 2-dim block `(2,1)` (defect 0.569 at `t = ±1/3`, exactly 0 at `t = 1`). So `σ^{2ℓ}` is
consistent as a single-bridge object and is NOT a braid-group action: fractional twists on two adjacent
pairs at once are not defined by this step. Consistency (`six_pairs_full_twist`): `e·ℓ = 6·(−1/6) = −1`, so the
six fibre pairs in the torsion class make one full negative twist, `σ^{−2}`.

## The energy (derived, given that step)

With the bridge state of Part A, the Bring term is `E(ℓ) = −log μ(2ℓ)` with the real Markov value

    μ(t) = q^t w_S + q^{−t} cos(π t) w_A

(the corpus's binding form `−α log tr`; the real part is the branch-independent part). Then:

* `mirror_eq_bar` — **orientation reversal is the bar involution**: `μ_q(−t) = μ_{q⁻¹}(t)`. This is the
  joint symmetry (orientation, `q ↦ q⁻¹`), now proved for this energy.
* `classical_limit_achiral` — at `q = 1` the energy is even in `ℓ`: there is no chirality in the
  classical limit.
* `chiral_split` — **the chiral part factors**: `μ(t) − μ(−t) = (q^t − q^{−t})(w_S − cos(πt) w_A)`.
* `chiral_factor_pos_conventionD` — under convention D, `w_S − c·w_A > 0` for every `c ≤ 1`, so the
  chirality vanishes only when `q^t = q^{−t}`: **for every `q > 0, q ≠ 1` and `ℓ ≠ 0` the Bring
  energy is chiral**, with the sign of `μ(2ℓ) − μ(−2ℓ)` equal to the sign of `ℓ·ln q`.

At the canonical point (`q₀ > 1`, `ℓ = −1/6`, `t = −1/3`), `μ(−1/3) < μ(+1/3)`, so `E(−1/6) > E(+1/6)`.
Values are in `bring_residue_energy_probe.py`. Nothing is fitted: no parameter is adjusted, and the
only inputs are `q₀`, the two convention-D weights, and `ℓ`.

**Not derived:** the angle dependence `E(θ, ℓ)` at the collision (which crossing angle realises which
`t`), and the overall scale `α`.

§7c: over `ℝ` (real powers, `cos`, order).

-- Ref: [manuscript] bean qou-jfx8; BringUTContactChirality §6–9; ConvolutionFlowFibre;
   SegmentCollisionDatum Parts A, B, G. Linking additivity: standard.
-/
import QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy.MuDerivZeroClassical
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!

This file is split into a chain under `BringResidueEnergy/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

namespace QOU.MassTheory.BringResidueEnergy

open Real

/-- **Six fibre pairs make one full negative twist**: `e·ℓ = 6·(−1/6) = −1`, i.e. `6·(2ℓ) = −2`. -/
theorem six_pairs_full_twist : (6 : ℚ) * (2 * (-1 / 6)) = -2 := by norm_num

/-- **Under convention D the second factor is positive** for every `c ≤ 1`:
`w_S − c w_A = (q⁴ + (1 − c) q² + 1)/(q² + 1)²`. -/
theorem chiral_factor_pos_conventionD (q c : ℝ) (hc : c ≤ 1) :
    0 < (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 - c * (q ^ 2 / (q ^ 2 + 1) ^ 2) := by
  have hd : 0 < (q ^ 2 + 1) ^ 2 := by positivity
  rw [← mul_div_assoc, div_sub_div_same]
  apply div_pos _ hd
  nlinarith [sq_nonneg (q ^ 2), sq_nonneg q]
end QOU.MassTheory.BringResidueEnergy
