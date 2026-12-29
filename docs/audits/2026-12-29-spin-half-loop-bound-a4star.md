# Spin 1/2 on A₄*: the one-loop number, why the sizes ceiling fails at q₀, and where a lower side is known (2026-12-29)

Bean qou-afb4 (epic qou-afb0, issue #21610). This note adds to `2026-12-29-fine-structure-remainder-bound.md` (PR #21611), whose section "Spin 1/2" covers hypercubic boxes. Here the lattice is A₄*, the one the spinless numbers were computed on. Nothing in this note enters a proof with a measured value; `q₀` appears only as a column of comparison.

## The strand (a choice, stated as one)

Ten hop directions `±e_a`, `a = 0..4`, unit vectors with `e_a·e_b = −1/4` for `a ≠ b`. The spin-1/2 strand hops with the projectors `P_{±e} = (1 ± e·γ)/2` (Wilson weight one):

    D(p) = δ_f − Σ_a cos θ_a − i Σ_a sin θ_a (e_a·γ),   θ_a = p·e_a.

The gap is chosen equal to the spinless strand's physical gap: `M = 2(q + 1/q − 2)`, `m_s² = 4M/5`, `δ_f = 5 + (5/4) m_s`. At `q₀` this is `δ_f = 5.16505`. Other choices (the hypercubic `m² = M` of PR #21611, or a different Wilson weight) change the numbers below; the paper fixes none of them.

## 1. The one-loop number

The coefficient `C` in the shift of `1/α`, for one strand of unit charge, computed as the second derivative at zero momentum of the vacuum polarisation on an `N⁴` momentum grid (`computations/probes/spin_half_loop_bound/polarisation.py`, float64, comparison only). The normalisation reproduces the heat-kernel `C` of the spinless note to about five digits at `q = 1.2, 1.3, 1.5, 2`, and at `q₀` the spinless value at `N = 96` is `0.100864` against `0.100854`. Gauge invariance `K(0) = 0` holds to grid accuracy in every run.

| q | spinless C | spin 1/2 C | ratio | grid |
|---|---|---|---|---|
| 2 | 0.01611 | 0.06858 | 4.26 | 24 (32 agrees) |
| 1.5 | 0.03553 | 0.13968 | 3.93 | 48 (32 agrees) |
| 1.3 | 0.05490 | 0.2206 | 4.02 | 48 |
| 1.2 | 0.07251 | 0.30198 | 4.16 | 64 (48: 0.30166) |
| q₀ (comparison only) | 0.10085 | 0.4426 | 4.39 | 96 (48: 0.4329, 64: 0.4408) |

The ratio near 4 is the expected one: a Dirac strand has four times the logarithm of a complex scalar. At `q₀`, with `α ≈ 1/136.8`, the one-loop shift is 0.443 on a bare value of 136.8, about 0.32 percent, against 0.10 percent for one spinless strand. Since `αC ≈ 0.0032`, a ceiling of the spinless form, if it held, would allow all higher orders together at most `C·αC/(1 − αC) ≈ 1.4·10⁻³`; that is not proved for spin 1/2.

## 2. The sizes ceiling fails at q₀ on A₄*

`one_loop_ceiling` (PR #21611) bounds the response by the sum of the sizes of the loops. For spin 1/2 a walk's size is `|tr ∏ P|`. Two facts, the first proved:

- **Corner factor (Lean, `SpinorLoopCeiling.lean`).** `P_e P_{e'} P_e = ((1 + e·e')/2) P_e` and `P_e P_{−e} = 0`. So a step in direction `e'` after `e` multiplies the norm by `√((1 + e·e')/2)`: 1 straight on, `√(3/8)` at `e·e' = −1/4`, `√(5/8)` at `+1/4`, 0 back. The row sum `1 + 4√(3/8) + 4√(5/8) = 6.6118` (`cornerRowSum_bounds`) bounds the growth of the walk sizes, and it is above 5, the rate at which the gap closes (`five_lt_cornerRowSum`).
- **It is reached (sampled).** `corner_walks.py`: over 2·10⁵ random non-backtracking walks the sum of `‖∏P‖` grows at rate 6.610–6.611 up to length 40. For closed walks `|tr|/‖∏P‖` tends to 0.85, the mean of `|tr U|/2` for a Haar-random SU(2) element `U` (`8/(3π) = 0.849`), and the signed mean tends to 0. The spin turns at random; the sizes do not cancel.

So with walks counted one by one the sizes sum is finite only for `δ_f > 6.61`, that is `m_s > 1.29`, `q ≥ 2.66`. At `q₀` (`δ_f = 5.17`) it diverges. The hypercubic ceiling `X₁` of PR #21611 avoids this by grouping paths through a gauge centred at a point, and is about 10¹² at `q₀`; the same step on A₄* was not written out. Grouping walks with equal phase before taking sizes is the open route to a useful number.

## 3. A lower side

- **Known on hypercubic lattices.** D. Brydges, J. Fröhlich, E. Seiler, *Ann. Phys.* 121 (1979) 227, Theorem 2.3: for Wilson fermions (weight one) coupled to a lattice gauge field, `|Z(g)| ≤ Z(1)` by reflection positivity. In the language of PR #21611 the cost of a background is at least zero, so the response is at least zero, in every order and every volume. This is the lower side the spinless proof gave by positive currents.
- **Not shown on A₄*.** Reflection positivity needs a reflection of the lattice whose plane the hops cross in matching pairs. A₄* has reflections (its point group contains the Weyl group of A₄), but whether the projector hop is reflection positive across one of them was not checked. Open.
- **Continuum.** M. P. Fry (hep-th/9611055; arXiv:1108.4345) reviews the same question for QED: the fermion determinant is bounded by its free value in two and three dimensions (paramagnetism), the spin-0 analogue goes the other way (Kato's inequality), and no such bound is known in four dimensions after renormalisation. The lattice statement above does not need renormalisation, which is why it can hold.

PR #21611 also reports that on 80 small hypercubic lattices the averaged response stays between 0 and one loop; on a ring some single field exceeds one loop.

## What this does and does not give

- A computed one-loop spin-1/2 number on the same lattice and gap as the spinless one. It is a first-order value, not a bound on the rest.
- A proof that the sizes ceiling, counted walk by walk, cannot give a finite bound at `q₀` on A₄*.
- A lower side for spin 1/2 from the literature on hypercubic lattices only.
- The upper side `dressed_ceiling` of PR #21622, `P ≤ Σ w_i β_i² ⟨cos ℓ_i⟩ ≤ X`, needs no sign of the weights and so applies to spin 1/2 as it is; whether its right side is near one loop for spin 1/2 is the open question.
- Not: a ceiling for spin 1/2 near one loop, on any lattice. PR #21618 gives the exact error after `n` orders; a bound on it uniform in the volume is still open there.

## Files

- `folio/quantum-observable-universe/lean/QOU/Transcendental/StandardModel/SpinorLoopCeiling.lean`: `projector_sandwich`, `projector_backtrack`, `cornerRowSum_bounds`, `five_lt_cornerRowSum`. Checked lean-direct (`-DautoImplicit=false`), standard axioms only; the full build was not run.
- `computations/probes/spin_half_loop_bound/polarisation.py`, `corner_walks.py`.
