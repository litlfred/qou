# A bound on all higher corrections to the strength of the electric force (2026-12-29)

**Question** (owner, 2026-12-29): the corrections to the fine-structure constant are a list at each order that never ends. Can the rest be bounded? First route to try: treat a loop as a term in a normal form reduction that appears and disappears.

**Answer.** Yes, for one exactly stated quantity: the change of strength between the lattice scale and far away, for spinless charged strands on a finite lattice with an open gap. All orders together change it by an amount between zero and the one-loop value, up to a factor `1/(1 - αC)`. The bound does not grow with the volume. It is not sharp enough to test the measured value, and for spin 1/2 only a weaker upper side is proved.

## Setting

- The strand hops on a finite lattice. Its field equation is that of N64: the hops sum to `δ`, with `δ` larger than the number of links at a site when `q ≠ 1`. `q` sets the **bare** gap.
- The photon is a Gaussian field on the links, with bare strength `t` (`t = 4πα`). This field is added; the paper does not derive it.
- In a photon field the strand's vacuum weight is `1/det(δ - H)`, which is a constant times `exp(sum of w_i cos(phase around loop i))`. Every `w_i` is positive, because `-log det(1 - H/δ)` is the sum of closed walks divided by their length and `δ^length`.

**The quantity.** Let `P` be the response of the averaged vacuum to a background, per unit of field energy, with every order in `t` included. A Gaussian integration by parts gives the strength far away as `t(1 - tP)`. So

    1/α(far) = 1/α(bare) + 4πP/(1 - tP).

The bare value enters once, at one scale, and drops out of the change. The corrections say nothing about it, for or against. In the paper it is `q[9]_q[10]_q`.

## What is proved (Lean, no `sorry`, standard axioms only)

`QOU/StandardModel/ChargedLoopShift.lean` (algebra: `site_elimination`, `inverse_strength`, `shift_le`) and `QOU/Transcendental/StandardModel/ChargedLoopBound.lean` (the rest). Before a pull request, the general lemmas on `exp` and `cos` should move to `MathlibContrib` in the mathlib4 fork, since the per-theorem audit allows one archimedean statement per module.

| Statement | Lean |
|---|---|
| Removing `m` sites that do not touch each other leaves `δ^m`, which does not see the photon field; the field passes to the new links | `site_elimination` |
| Cut the series in `t` after `n` orders: the error has the sign of the next term and is no larger | `order_n_envelope` |
| The cost of a background, all orders, is at most its one-loop value; it is at least zero when the averaged weight is a sum of positive currents | `response_le_one_loop` |
| The upper side for loops of either sign: the ceiling is the sum of the sizes of the loops | `one_loop_ceiling` |
| `P` between `0` and `X` puts the shift between `0` and `X/(1 - tX)` | `shift_le` |
| `[2]_q/(8π) > (2/(3π))^2` for every `q > 0` | `formula_exceeds_ceiling` |

By hand, not in Lean: that `-log det` is such a sum over loops; that a Gaussian average gives positive currents (each `exp(i J·A)` averages to `exp(-tQ/2)` with `Q ≥ 0`); and the formula for the strength far away.

**Why the ceiling holds.** `cos u + u²/2` is convex. So in every photon field the loop sum bends down no faster than at zero field, where it gives the one-loop value. Averages keep this.

## The normal form route: what survives

- **Survives.** Elimination is exact and does not depend on the order of steps, since the product of the factors is the determinant. The scalar left by a step is `δ` per removed site, as expected from `e² = δe`.
- **Does not survive.** That scalar carries no charge information. In the first step every effect of the photon sits in the new links. So the change of strength cannot be read from `δ`, and the guess that `δ` gives the sum of squared charges is wrong.
- **What replaces it.** Sorting by closed loops instead of by photons. The loop sum converges in every photon field, with ratio (links at a site)/`δ`, and its weights are positive. The ceiling comes from there.

## What fails

1. **The series in the number of photons does not converge.** A loop run `k` times has weight about `r^k` and damping `exp(-t k² Q/2)`. For `t < 0` the sum diverges, so the radius is zero, as Dyson argued in 1952. `order_n_envelope` is still true at each `n`, but the error cannot be made as small as one likes.
2. **`order_n_envelope` grows with the volume.** It bounds the averaged weight and its currents, not their ratio. Only the ceiling is uniform in the volume.
3. **The lower side is weak.** By hand (Brascamp–Lieb), `P ≥ X - tB/2 - tg²/(1 - tg)`, with `B` the two-loop sum and `g` the largest one-loop response, if `tg < 1`. The crude estimate of `B` at `q₀` is much larger than `X`: loops are about 120 links long there and the photon shifts the gap. A useful lower side needs the observed gap held fixed.
4. **Spin 1/2 is covered on one side only.** Its loops carry signs. An upper side still holds in every order and every volume (`one_loop_ceiling`), with the sum of the sizes of the loops in place of the one-loop value. It needs that sum to be finite, and it is larger than one loop. The lower side is open, and no number was computed.

## Size

One spinless strand of unit charge on A₄*, `C = 4πX` (`computations/probes/fine_structure_bound/a4star.py`; the values of `C` agree with the note of 2026-12-28):

| q | C, one loop | most that all higher orders can add |
|---|---|---|
| 1.05 | 0.1406 | 2.0e-4 |
| q₀ (comparison only) | 0.1009 | 7.4e-5 |
| 1.5 | 0.0355 | 2.6e-7 |
| 2 | 0.0161 | 5.6e-10 |

The whole shift at `q₀` is then between 0 and 0.1009, on a bare value of about 136.8. That is under 0.1 percent, far wider than the measured precision.

## The paper's formula

Read order by order, the formula has the constant `C = 2/(3π)` and then `C₁α` with `C₁ = [2]_q/(8π)`. The ceiling needs `C₁ ≤ C²`. Here `C₁ ≥ 0.0796` and `C² = 0.0450`, for every `q`. So **these two terms are not the one-loop and next corrections of spinless charged strands**, for any charges, if `q` is the bare gap. This does not refute the formula: the terms may come from something else, from spin 1/2, or from a different split between orders. It does rule out one way to match it.

## Checks

`check.py`: nine sites, four plaquettes, averaged exactly through the Fourier series of `1/det`. For 2 gaps, 2 backgrounds and 4 couplings: all loop weights and current weights are nonnegative to rounding, the exact response lies between the lower side and the one-loop value in all 16 cases, and the series envelopes the exact value at each order tried.

## Literature

The searches were short, and the papers below were not read in full for this note.

- F. J. Dyson, *Divergence of perturbation theory in quantum electrodynamics*, Phys. Rev. 85, 631 (1952).
- W. H. Furry, *A symmetry theorem in the positron theory*, Phys. Rev. 51, 125 (1937).
- D. Brydges, J. Fröhlich, E. Seiler, *On the construction of quantized gauge fields I*, Ann. Phys. 121, 227 (1979): diamagnetic inequalities for lattice gauge fields with matter, the closest known relative of the ceiling.
- *Dyson's instability in lattice gauge theory*, <https://arxiv.org/abs/0910.5785>.

The ceiling is a short convexity argument and may be known. No source for it was found, which does not show that it is new.

## Next

Beans qou-afb0 (epic) and qou-afb1 to qou-afb6. The most useful step is qou-afb4, spin 1/2; then qou-afb6, the two-sided bound at fixed observed gap. No page of the paper and no named choice changes here.
