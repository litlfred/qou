# F9c pre-registration: genuinely three-body (Brunnian) couplers

Committed before any F9c computation. Lead relay 2026-12-01 of the owner's "Go on all".

## Question

Every coupler tested so far is pairwise, or reduces to pairwise. Does a Brunnian coupler bind?
In a Brunnian coupler every pair of nucleon cables is unlinked, but the triple (or quadruple) is linked.

## Test (owner cluster-decomposition ruling, 2026-12-01)

The test is κ_k = x_k(bound) / ∏ x_k(pieces). A nucleus binds at colour k if and only if κ_k > 1.

## Couplers (fixed here; none is chosen by binding)

Nucleons are fixed 3-strand words: `F2C.WP` and `F2C.WN`, the f10j/f10m presentation. Nucleon i occupies cable
{3i, 3i+1, 3i+2}. Let X_a = `R33(3a)` be the cable crossing, in which cable a passes over cable a+1, and let
A_{a,a+1} = X_a X_a be the cabled pure-braid generator.

* **B3-Bor**: the cabled Borromean braid (X_0 X_1⁻¹)³ on 3 cables.
* **B3-Com**: the cabled commutator [A_01, A_12] = A_01 A_12 A_01⁻¹ A_12⁻¹ on 3 cables.
* **B4-Com**: the cabled iterated commutator [[A_01, A_12], A_23] on 4 cables (⁴He). It is Brunnian.
* **B4-sub**: B3-Bor on cables 0, 1, 2 of ⁴He, a three-body coupler inside a four-body nucleus.

Each coupler is checked to be Brunnian before any κ is read:

* it is a pure braid;
* deleting any one cable gives the identity, by free reduction in the braid group, so κ_pair = 1 exactly;
* the exponent sum per pair is 0, so the coupler carries no framing.

## Bound words

* (a) **Brunnian alone:** base (juxtaposed nucleons) + coupler.
* (b) **Pairwise T2 + Brunnian:** the f10m T2 word, then the coupler.

  This is a diagnostic only. It is not a model change. The selection rule is unchanged.

## Charts (both orientations are reported)

* **Def chart:** R̂ with the def's per-letter unframing (`f10m_probe.Rdef`), x = 1/R̂.
* **Bar chart:** F10m's invariant R* (`f10m_probe.Rstar`). Both x = 1/R* and x = R* are reported, because
  Cauchy–Schwarz does not hold for *.

## Hypotheses

* H1: κ_1 > 1 for ³H and ³He under a Brunnian coupler alone.
* H2: κ_1 > 1 for ⁴He under B4-Com and under B4-sub.
* H3: in the def chart, adding the Brunnian term to T2 moves ³H/²H, ³He/²H and ⁴He/²H toward 3.81, 3.47 and
  12.72. ²H has no three-body term.

Chart-free numbers come first: κ_k and ln κ_k ratios. Chart ratios (B = colour-fidelity form, K = 1) come second.
AME is a diagnostic only.

## Scope

* k = 1 by the TL route. k ≥ 2 needs F7's `mtower_fusion_engine.py`, which is not on main; that is coordinated
  with F14.
* Presentations are fixed as above. R̂ is presentation-dependent, so R* is the cross-check.
* Verdicts are DERIVED, CHOSEN or REFUTED.
* Lean is required for the finite identities: the Brunnian deletion identities.
