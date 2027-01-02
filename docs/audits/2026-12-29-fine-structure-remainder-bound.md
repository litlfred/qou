# A bound on all higher corrections to the strength of the electric force (2026-12-29)

**Question** (owner, 2026-12-29): the corrections to the fine-structure constant are a list at each order that never ends. Can the rest be bounded? First route to try: treat a loop as a term in a normal form reduction that appears and disappears.

**Answer.** Yes, for one exactly stated quantity: the change of strength between the lattice scale and far away, for spinless charged strands on a finite lattice with an open gap. All orders together change it by an amount between zero and the one-loop value, up to a factor `1/(1 - αC)`. The bound does not grow with the volume. It is not sharp enough to test the measured value, and for spin 1/2 the proved ceiling is finite but far larger than one loop.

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
| The ceiling for a strand of any spin, given a bound on the bend in every field | `average_ceiling` |
| A spin 1/2 strand keeps its gap in every photon field | `hop_norm`, `gap_in_every_field` |
| Error after `n` orders for weights of either sign; it tends to zero on a finite lattice | `order_n_error`, `order_n_error_tendsto` |
| On a ring some field exceeds one loop; the average does not | `ring_exceeds_one_loop`, `ring_average_le` |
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
4. **Spin 1/2** needs its own argument, because its loops carry signs. See the next section.

## Spin 1/2

The strand is the one the project already has: `D = m + sum over directions of (1 - T_μ)`, where `T_μ` steps half of the spin forward and the other half back (Wilson weight one), and `m² = 2(q + 1/q - 2)`. The weight in a photon field is `det D`.

**1. A ceiling in every order and every volume.** On an open box, for every `m > 0`, the response is at most a finite number `X₁` that depends only on `m` and the dimension. No expansion in the photon is made.

*Proof (by hand, except where Lean is named).*
- Each `T_μ` keeps lengths in every photon field, because the two halves stay orthogonal (`hop_norm`). So the gap is at least `m` in every field (`gap_in_every_field`), and `det D > 0`: it is real, and it never vanishes as `m` grows to infinity.
- With `d` directions, `log det D` is a constant minus the sum over `L` of `Tr T^L / (L (d + m)^L)`, with `T = sum of T_μ` of norm at most `d`. This converges in every field, with ratio `ρ = d/(d + m) < 1`.
- Take the part of `Tr T^L` that starts and ends at a site `x`. It does not depend on the gauge, so use the gauge that vanishes along paths out from `x`. There the background on a link is a sum of at most `L/2` fluxes, all within distance `L/2 + 1` of `x`. So the second derivative at `x` is at most `r L² d^L (L/2)` times the sum of the squared fluxes in that ball, with `r` the number of spin components.
- Summing over `x` counts each flux at most `V(L)` times, the number of sites in the ball. In every photon field the logarithm therefore bends down by at most

      X₁ = (r/2) · sum over L of L² V(L) ρ^L   per unit of squared flux.

- Averaging over the photon keeps this bound (`average_ceiling`). ∎

`X₁` is finite but has no numerical use: in four dimensions at the `m` of `q₀` it is of order 10¹².

**2. Order `n` with a proved error.** On a finite lattice `det D` is a finite sum of currents. So the series in `t` for the averaged weight converges at every coupling, and the error after `n` orders is at most the next term taken with sizes (`order_n_error`, `order_n_error_tendsto`). This differs from the spinless strand, where the series has radius zero. The error is not uniform in the volume, and the response is a ratio of two such sums.

**3. Is the one-loop value itself a ceiling?** Open.
- *Not field by field.* On a ring with a small gap some photon field gives more than the one-loop value (`ring_exceeds_one_loop`). So the spinless proof cannot be repeated.
- *After averaging, no failure was found.* On that ring the ceiling returns (`ring_average_le`). The rules in `spin-rules.md` were written before the runs. Five open lattices, four values of `m` and four couplings were averaged exactly (`spin_check.py`): in all 80 cases the response lies between zero and one loop, as matrices. This is evidence on lattices of at most 18 sites, not a proof.
- *Some currents have negative weight,* down to `-2·10⁻⁴` of the largest, so the spinless proof of the lower side fails too. Reflection positivity is the natural replacement on a hypercubic lattice; this was not worked out.

`one_loop_ceiling` also covers loops of either sign, but needs the sum of their sizes to be finite. For this strand that was not shown at a small gap, so `X₁` is the bound to use.

**A₄\*.** The proof above is for hypercubic boxes. The same steps should work on A₄*, with another constant; this was not written out.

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

`check.py` (its rules were not written down beforehand): nine sites, four plaquettes, averaged exactly through the Fourier series of `1/det`. For 2 gaps, 2 backgrounds and 4 couplings: all loop weights and current weights are nonnegative to rounding, the exact response lies between the lower side and the one-loop value in all 16 cases, and the series envelopes the exact value at each order tried.

## Literature

The searches were short, and the papers below were not read in full for this note.

- F. J. Dyson, *Divergence of perturbation theory in quantum electrodynamics*, Phys. Rev. 85, 631 (1952).
- W. H. Furry, *A symmetry theorem in the positron theory*, Phys. Rev. 51, 125 (1937).
- D. Brydges, J. Fröhlich, E. Seiler, *On the construction of quantized gauge fields I*, Ann. Phys. 121, 227 (1979): diamagnetic inequalities for lattice gauge fields with matter, the closest known relative of the ceiling.
- H. D. Cornean, M. Moscolari, *On the magnetic perturbation theory for Chern insulators*, <https://arxiv.org/abs/2503.20763>: the choice of gauge centred at a point, used above, belongs to this method.
- *Dyson's instability in lattice gauge theory*, <https://arxiv.org/abs/0910.5785>.

The ceiling is a short convexity argument and may be known. No source for it was found, which does not show that it is new.

## Next

Beans qou-afb0 (epic) and qou-afb1 to qou-afb6. Most useful next: decide whether the averaged one-loop ceiling holds for spin 1/2 (qou-afb4), then the two-sided bound at fixed observed gap (qou-afb6). No page of the paper and no named choice changes here.
