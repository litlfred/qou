# Polarizabilities and dispersion constants add over independent parts

Date: 2026-12-27. Bean `qou-zf5a`, the Coulomb route named in section 5 of [the note on the trace](2026-12-27-neutral-pair-response.md). Lean: [`QOU/Observations/SecondOrderAdditive.lean`](../../folio/quantum-observable-universe/lean/QOU/Observations/SecondOrderAdditive.lean), over a commutative ring, axioms `propext`, `Classical.choice`, `Quot.sound`.

## What is proved

A body is made of parts whose operators commute with each other. The expectation of a product of operators of different parts is the product of the expectations, and each disturbance has expectation zero.

| Statement | Lean |
|---|---|
| The first-order operators of the parts add up to one for the whole body | `first_order_sum` |
| The second-order energies add, so a polarizability is a sum over the parts | `second_order_sum` |
| The second-order energy between two bodies is a sum over pairs, one part from each body | `pair_second_order_sum` |

Unlike the trace, a second-order energy is downward for a ground state, so this route has the right sign. That sign is standard and is not proved here.

## Alkanes

`CₙH₂ₙ₊₂` has `n - 1` bonds C–C and `2n + 2` bonds C–H. If each bond is an independent part, then with no other input:

- the polarizability is linear in `n` (`alkane_linear`);
- the energy between two equal chains is quadratic in `n` (`alkane_pair_quadratic`).

These hold whatever the two bonds contribute. They are the only predictions that do not need the constants of the bonds. They were not scored: I had seen the measured values before writing them down, so a test on the same alkanes would show nothing.

## What is assumed, and what is still missing

- **Independence of the bonds** is an assumption. Bonds that share a carbon atom are not independent, and the paper has no estimate of the error.
- **The bond constants.** The target ratios need `α(C–C)/α(C–H)`, a length and an energy gap for each bond. The corpus has these for hydrogen only. This is the blocker of `qou-zf5a`, and with it of `qou-zf5b`, `qou-zfe5` and `qou-zfe6`.

## Literature

Additive bond polarizabilities are an old rule of thumb in chemistry (K. G. Denbigh, Trans. Faraday Soc. 36 (1940) 936). It is cited from memory and was not checked. The theorem here says under which assumption the rule is exact.
