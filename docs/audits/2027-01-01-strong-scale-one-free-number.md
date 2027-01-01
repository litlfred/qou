# The strong-coupling anchor and its reading are one free number

**Date:** 2027-01-01. **Bean:** qou-679y, selections S1 and S2.
**Lean:** `QOU/StandardModel/StrongScaleOneNumber.lean` (any ordered commutative ring), `QOU/Transcendental/StandardModel/StrongScale/` (real numbers, exact two-loop law). No `sorry`.
**Paper:** `prop:strong-scale-one-free-number`.
No measured value is used in a proof, nothing is fitted, and no production value, scorecard row or label changes.

## The two selections

1. **Anchor.** The three-flavour scale is the dressed cell `Λ₀ = (q² + 2) m_p/[3]²`, not the bare cell `μ₀ = m_p/[3]`.
2. **Reading.** That length is the scale `Λ` of the MS-bar scheme, not of another scheme.

## Result

* **They are one choice.** The coupling sees only `log Λ − s`, where `s` is the log of the scheme factor (`same_coupling_iff`). The dressed cell in one scheme equals the bare cell in another at every scale (`dressing_is_scheme_change`). What is selected is the single number `Λ_MSbar/m_p`.
* **That number is not derived from the other premises.** With the same `q`, `m_p` and running law, every `Λ > 0` and every `s` has a model (`exists_model`). No rule computes either (`no_anchor_rule`, `no_reading_rule`). The bare and dressed cells are two explicit models (`two_models`, and `real_two_models` at two loops).
* **It cannot be dropped.** In one reading the coupling at one scale fixes the anchor (`coupling_determines_anchor`).

The axioms of the quantum observable universe and S0–S2 name no coupling and no scale, so they add no condition to this list.

## Size

With `[3] = 3.043706` the two cells differ by the factor 1.0619. By the Celmaster–Gonsalves relation `Λ'/Λ = exp(6k/b₀)` with `b₀ = 27`, the dressing is the scheme change with `k = 0.270`. The schemes in use have `k = 7/4` (static potential) and `k = 43/12` (Bjorken sum rule). So the choice of cell is smaller than the choice of scheme.

## A difference between the two cells

The bare cell is unchanged under `q ↔ q⁻¹`, the dressed cell is not (`bare_reversal`, `dressed_not_reversal`). A rule that the strong scale must not see that exchange would exclude the dressed cell. No such rule is an axiom, and it would not fix the scheme. It is recorded and not used.

## What would remove the choice

Quantum chromodynamics defined without perturbation theory fixes `Λ_MSbar/m_p`; lattice computations evaluate it. The model has no continuum limit of its gauge theory yet (bean qou-cfn4), so the choice stands for a missing computation, not for a free constant of nature.

## Text corrected with this result

`prose:sm-params-strong-coupling` said that the dressed anchor "is fixed on structural grounds", because the module identifies it with the MS-bar scale. That identification is the selection itself. The sentence now says that the anchor is a choice and points to the proposition (owner card, 2027-01-01).

## Literature

* W. Celmaster, R. J. Gonsalves, Phys. Rev. D 20 (1979) 1420: the scale ratio of two schemes from one coefficient.
* A. Deur, S. J. Brodsky, G. F. de Téramond, [arXiv:1409.5488](https://arxiv.org/abs/1409.5488): the closest published route from a hadron mass to `Λ_MSbar`. It names its scheme first, and takes the shape of the low-energy coupling as input.
* M. Dalla Brida et al., [arXiv:1803.10230](https://arxiv.org/abs/1803.10230), and M. Bruno et al., [arXiv:1706.03821](https://arxiv.org/abs/1706.03821): `Λ` at three flavours from a definition without perturbation theory.
* No source found derives `Λ/m_p` from the gauge group and a quantum-group parameter.

## Limits

Independence is relative to the premises listed. Selection S3 (three flavours) and the heavy-quark thresholds are not treated.
