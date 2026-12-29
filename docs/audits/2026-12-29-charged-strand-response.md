# Can a charged strand supply the constant 2/(3π) in 1/α? (2026-12-29)

Issue #18438. Follows [what can shift 1/α](2026-12-26-what-can-shift-alpha.md). Lean, no `sorry`:
[`PhotonLinkPhase.lean`](../../folio/quantum-observable-universe/lean/QOU/Electromagnetism/PhotonLinkPhase.lean) (any commutative ring) and
[`StrandVacuumResponse.lean`](../../folio/quantum-observable-universe/lean/QOU/Electromagnetism/StrandVacuumResponse.lean) (any linearly ordered commutative ring).
No measured value enters a proof. The paper, the photon's definition and q₀ are unchanged.

## Answer

**Not with the matter field the project has.** The response of one spinless strand of N64 to a slowly varying photon field can be calculated. It strictly falls as `q > 1` grows, so no fixed set
of charges makes it `2/(3π)`, or any other constant, for all `q`.

This is conditional on N64 and on the added photon field (premise 1 of the earlier note).

## Rules fixed before the calculation

1. *The phase* passes if, for every `q`, the crossings keep their relations, separate charge phases on the strands are made up for, and link phase 1 gives back the present photon.
2. *The response* passes if it is finite, the same in every direction, and contains no number except `q`.
3. *The constant* passes only if the given matter makes the response equal to `2/(3π)` as an identity in `q`. Being near it at one value of `q` is not a pass, and no set of charges is chosen to fit.

Rules 1 and 2 pass. Rule 3 fails.

## 1. The photon has a charge phase

When the proton hops between two neighbouring strands in a crossing, multiply its amplitude by a unit `u`, or by `u⁻¹` on the way back. One proton among neutrons on three strands:

| Statement | Lean |
|---|---|
| the Hecke relation and the braid relation hold for all link phases | `link_quadratic₀`, `link_quadratic₁`, `link_braid` |
| separate phases on the strands are made up for by the link phases | `local_phase` |
| with link phases 1 it is the present photon | `photon_one` |
| one photon with link phases is the present photon seen with other phases on the strands | `dress_photon` |

The weights of the photon alone cannot do this (`PhotonLocalPhase.no_local_phase`).

*Why the last row matters:* the phases of a single photon can be moved into the states, so its trace and spectrum do not see them. Three strands in a row contain no closed loop. A response needs closed loops, in line with
`HolonomyInTraces.square_trace_four`, where the trace first sees the field when a walk goes round a square. The lattice of N64 has such loops.

## 2. The response of one strand

One strand of unit charge hops on `A₄*` with the rest term of N64, `M = 2(q + q⁻¹ − 2)`. By the Landau–Peierls formula and the S₅ symmetry of the lattice (by hand),

    δ(1/α) = (4π√5/3) J(q),    J = average over the Brillouin zone of cos θ₁ cos θ₂ / (E + M)²,
    E = Σᵢ 2(1 − cos θᵢ),  Σᵢ θᵢ = 0  over the five links.

Write `x = 1/(10 + M)`. Expanding in `x` gives `J = ¼ Σₙ (n+1) aₙ xⁿ⁺²`, where `aₙ` counts closed walks that start along links 1 and 2 and go on for `n` steps
(`a = 0, 0, 8, 12, 384, 1080, 20640, …`). The series converges because `x < 1/10` for `q > 1`.

| q | 1.02 | 1.05 | 1.1 | 1.2 | 1.5 | 2 | 3 |
|---|---|---|---|---|---|---|---|
| δ(1/α) per unit charge squared | 0.18799 | 0.14059 | 0.10554 | 0.07251 | 0.03553 | 0.01611 | 0.00541 |

As `q → 1` it grows like `−ln(M)/(12π)`, the usual running of the coupling with a charged spinless particle.

*Checks, numerical:* on a triangular lattice in two dimensions the second-order formula agrees with exact spectra in a magnetic field; the gap is 8.7, 2.6 and 1.2 percent at flux 1/12, 1/24 and 1/36 and shrinks like the square of the
flux. The integral agrees with a direct grid to eight digits at `q = 2`. The first 17 terms of the walk series give 98.9 percent of it at `q = 3`, from below. The numbers come from throwaway scripts that are not in the repository.

## 3. It is not a constant

| Statement | Lean |
|---|---|
| for `1 < q < q'`, the weight `x` is strictly smaller at `q'` | `hop_weight_lt` |
| all counts are whole numbers ≥ 0, and `a₂ > 0` | `loops_two_pos` |
| the partial sums at the larger `x` are ahead by at least a fixed positive amount | `partial_gap` |
| so the full sum strictly falls as `q` grows | `response_strictAnti` |
| no fixed positive amount of charge gives equal values at two such `q` | `response_not_constant` |

*Why:* every closed walk counts with a positive sign, and a larger `q` makes the strand heavier, so every walk weighs less.

## What this means

* A charge phase alone is no reason to change the photon's definition. It repairs the local symmetry and does not give the constant.
* If the strands are charged and the added photon field is kept, this term is present and depends on `q`. The formula for `1/α` does not contain such a term. This is a tension in the formula, not a correction to adopt.
* The constant term stays a conjecture without a mechanism, so the formula for `1/α` still cannot confirm `q` independently of the mass laws.
* At a single `q` a suitable sum of squared charges would reproduce `2/(3π)`. The project does not fix the matter content, so choosing one for that purpose would be a fit.

## Limits

* One spinless field, as in N64. For matter with spin the finite part differs and was not calculated.
* Second order in the field, at long wavelength. A response beyond second order, averaged over a fluctuating photon field, is not covered.
* By hand, not in Lean: the Landau–Peierls formula, the use of the symmetry, and the step from the integral to the walk series.

## Literature

The second-order response of a band to a field goes back to L. Landau, Z. Phys. 64 (1930) 629, and R. Peierls, Z. Phys. 80 (1933) 763. The running caused by a charged spinless particle is textbook material. These are cited from memory and were
not read again. One web search found one-loop vacuum polarization on ordinary lattices (for example [arXiv hep-lat/9610001](https://arxiv.org/abs/hep-lat/9610001), listed but not read) and nothing for `A₄*`. One search is not a survey, and nothing here is claimed as new.
