# What is missing for a beta decay rate

**Date:** 2026-12-24. **Lean:** `BraidKnotOctonion/BraidNoBetaTransition.lean`. No measured value enters, and nothing is adopted.

## Question

Start from the postulates `def:quantum-universe`, `def:quantum-observable-universe` and
`def:flavoured-quantum-observable-universe`, with nothing else. Do they give a rate for the decay of a neutron?

## What is proved (words in two letters, over a commutative ring)

The proton has the letters `uud` and the neutron `udd`.

1. **Braid operators do not turn one into the other** (`amplitude_eq_zero`). More generally, an operator on three strands
   that does so cannot commute with the projectors on the letter content (`not_commute_of_amplitude`).
2. **Braid operators release no energy** (`no_release`, over a ring without zero divisors). The raising operator joins the
   two states and commutes with the braid action, so both have the same eigenvalue. A release needs an operator that does not
   commute with raising (`not_commute_of_release`).
3. **Creating a pair of strands does give a transition** (`emission_amplitude`). Put a pair `c₀₁ e₀e₁ + c₁₀ e₁e₀` beside the
   neutron and cross one neutron strand with one strand of the pair. The amplitude for a proton beside the word `11` is
   `c₀₁`. The total letter content is unchanged, and the pair carries the difference. The postulates include duals, and
   duals supply such pairs. So the change of letter by itself is not the obstacle.

## What is missing

A postulate, or a theorem from the postulates, that supplies all of these:

| | Statement needed | Why the postulates do not give it today |
|---|---|---|
| M1 | The evolution contains the emission term, with a fixed coefficient. | The energy operator is not selected by the postulates (the first break of the chain), so no term in it has a coefficient. |
| M2 | The emitted pair is an electron and an antineutrino. | The paper names the electron as the braid σ₀σ₁σ₀ on three strands. Nothing found links it to a pair of dual strands. |
| M3 | A term in the evolution that does not commute with raising. | Item 2: without it the neutron and the proton have the same energy, whatever the braid word. |
| M4 | A measure on the states of the emitted pair, and a unit of time. | The postulates contain no distance and no density of states. `conj:neutron-lifetime-weak-bridge` says that the phase space is an input of the rate law, not of the model. |

M1 and M3 depend on the energy operator. M2 and M4 are separate.

## What the paper uses now

- `Δ_β = ½(q − q⁻¹)·1` in the transfer-matrix calculus is the difference of two crossing matrices, before and after. It is a
  scalar, so it is a shift between two given configurations. It is not a transition operator.
- The decay functional gives the two trace sectors different weights. That supplies a difference between neutron and proton
  through the choice of functional, not through an operator in the evolution.
- The scored lifetimes use the standard rate formula, with its phase space and photon corrections taken from the literature.

## Scope

Items 1 to 3 are about words in two letters under the braid action used in the paper. They do not show that no other reading of
the postulates gives M1 to M4. The list of postulates was read by the first-principles thread and not re-checked here in full.
