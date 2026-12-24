# What fixes the second order of the neutron–proton mass difference (2026-12-23)

Follow-up to `2026-12-23-np-trace-reading-bound.md`, issue #18375. Nothing is wired, no scored row moves, no block changes.
Lean: `QOU/Nuclear/NPSecondOrderClassification.lean`, no `sorry`, no new axioms. No numerical probe was run.

Setting: a commutative ring with invertible `q`, the bar involution `q ↦ q⁻¹`, and evaluation at `q = 1` with values in `ℤ`. `ℤ[q, q⁻¹]` is proved to be a model (`laurent`). Write `u = q − 1`.

| Input left open by the trace bound | Result | Lean |
|---|---|---|
| Tower step | **Forced at this order**, if the step generates the ideal `(u²)`: it is `±u²` modulo `u³`; the sign is discussed below | `step_forced`, `step_sign` |
| First level weight | **Forced to 1** (up to the `h⁴` trace term) by premise H applied at each level: a mass readout does not change when the trace is rescaled. Without that premise every weight occurs | `readout_forced`, `rescaled_trace` |
| Count | **`[2]²` if a strand counts as its closed loop.** For any other bar-even strand count with value 2 at `q = 1`, the prefactor moves by an integer multiple of `2u²` | `count_second_order` |
| Added term | **Not fixed.** A bar-even added term that vanishes at `q = 1` has no first order, and its second order is an integer | `even_second_order` |

Together (`classification`, `coefficient_unique`, `every_coefficient_occurs`): the cell is `2 + 4u + (5 + 2m)u²` modulo `u³` for exactly one integer `m`, and every integer `m` occurs. The scored cell is `m = 0`. The value at `q = 1` and the first order cannot be moved by any of these inputs.

## What this says

- The conditions listed do not decide `m`: the models `m([2] − 2)` satisfy all of them. So the missing term is independent of these conditions, and a derivation needs a new principle that produces a bar-even term.
- This is independence from the listed conditions, not from the whole paper. A further result of the paper could still fix `m`.
- The measured value does not select `m`. It is one number, and the third and higher orders of an added term are also free. No `m` is chosen here.

## The sign of the step

litlfred (2026-12-23) expects the sign of the step to be tied to one of the two allowed signed choices. The register has two: the choice of root `q` or `q⁻¹` (N32, the time bit `χ`) and the charge sign convention (N37, the bit `C`); see `2026-12-04-one-ordering-sign-bits.md` and `SignBitsAreConventions.lean`.

- **It is tied to the choice of root.** The step is a product of two factors `ħ = 1 − q⁻¹`. If both are read at the same root the step is `+u²` modulo `u³`, whichever root it is. If they are read at opposite roots it is `−u²` (`step_sign`). So the sign says whether the two factors use the same root.
- N32 makes one choice of root for the whole register. If the two factors of the step fall under it, the sign is `+`, as in the scored cell. Independently, a step that is a square has sign `+` (`square_step`).
- **It is not tied to N37.** A choice that fixes `q` leaves the step unchanged modulo `u³` (`fixed_root_second_order`).
- **The sign does not limit `m`.** With unit first weight and an added term `m u²`, the coefficient is `3 + 2s + 2m` for a step of sign `s` (`sign_and_added_term`). Changing the sign is undone by shifting `m` by 2. With `s = +1`, `m` is the coefficient of the added term alone. A global change of root also leaves `m` unchanged (`bar_second_order`), so invariance under it gives no equation for `m`.

What stays a premise: that the step pairs `ħ` with itself and not with its conjugate. `rem:np-split-galois-pairing` already lists this self-pairing as part of the C3 hypothesis.

## Limits

- Premise H is an adopted premise (owner, 2026-12-07), and "a strand counts as its closed loop" follows the quantum-dimension ruling of the same date. Neither is proved here.
- Values at `q = 1` are integers. With fractions allowed in the step or the weights, the step is no longer forced (over `ℤ[1/3]`, `3u²` also generates the ideal) and `m` need not be an integer.
- An added term that is not bar-even can move the first order, so it is outside the classification.

## Literature

The argument uses only the augmentation ideal of a Laurent polynomial ring and its involution, which is standard algebra. The searches for a quantum-group derivation of the split are recorded in the companion note; no source was found.
