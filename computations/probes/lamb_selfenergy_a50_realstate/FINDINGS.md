# Findings so far: real-state route to the α(Zα)⁵ self-energy term

Status 2026-12-26: **in progress.** Stage 1 is done at 40 digits. Stage 2 is
partly done: the real-state discontinuities are verified, and the subtraction data
are still open. The target `139/32 − 2 ln 2` is **not yet reached** by real states.

## Stage 1 (committed, mpmath, 40 digits): P1 held

`stage1_selfenergy_realstate.py`: the one-loop self-energy, with its discontinuity
taken only from the real on-shell e+γ two-body state, matches the textbook form to
6·10⁻⁴² at p² = 0.9, 0, −3, −100 (photon mass 10⁻³ m). Witness:
`stage1_selfenergy_realstate.witness.json`.

Update 2026-12-28: stage 1 now encloses both integrals rigorously (`acb.integral`, Arb balls, 50 digits), with
the dispersion integral mapped exactly to [0, 1], so nothing is cut off. At each of the four points the
difference of the two sides is proved to be below 3·10⁻⁴¹. The values are unchanged.

## Stage 2 harness (scratch, float64, limited by that arithmetic; not committed)

The scripts for this section run in float64 and stay out of `computations/` under
the no-float64 rule. The figures below are therefore good to about 3 to 6 digits and
are evidence about the setup, not results.

1. **The normalisation in the preregistration addendum holds.** Conventional loop
   integrals for the four radiative insertions (self-energy, two vertices, spanning
   photon; Feynman gauge; on-shell mass and charge renormalisation; photon mass λ)
   give R(k)/α against k² L(k)/π (L from hep-ph/9610443 eq. 3):

   | k | λ | R/α | k²L/π |
   |---|---|---|---|
   | 0.2 | 10⁻³ | −0.03435 | −0.03483 |
   | 0.5 | 10⁻³ | −0.12755 | −0.12805 |
   | 0.5 | 10⁻⁴ | −0.12826 | −0.12805 |
   | 2.0 | 10⁻³ | −0.46810 | −0.46859 |

   The four parts are each about ±1 to ±2 and depend on ln λ; their sum is stable to
   about 0.2 % as λ goes from 10⁻³ to 10⁻⁴. The gaps are consistent with O(λ) and
   quadrature error. So P3 is the right target, with no constant fitted.

2. **The real-state discontinuities are correct.** For the vertex insertion and the
   spanning-photon insertion, the discontinuity in s = p² (fixed q² = −k²) was taken
   only from the on-shell e+γ state (Cutkosky, two-body phase space, the leftover
   electron propagators off shell). A twice-subtracted dispersion over it reproduces
   the conventional value at s = 1 − k², k = 0.5:

   | insertion | conventional | real-state dispersion + subtraction | relative gap |
   |---|---|---|---|
   | vertex | −23.682997 | −23.682974 | 1·10⁻⁶ |
   | spanning photon | 262.0252 | 261.9836 | 1.6·10⁻⁴ (cut-off tail) |

3. **Each of these insertions needs two subtractions, and that is the open point.**
   The real-state discontinuities grow like s ln s (vertex) and s (spanning) at large
   s, so a dispersion in s needs two subtraction constants per insertion at each q².
   In the check above those constants came from conventional loop integrals, which is
   **not** a real-state input. This is the per-insertion form of the gap noted at the
   whole-amplitude level (the subtraction function, as for T₁(0,Q²) in the a_e and
   proton-polarisability sum rules).

## Stage 2b (2026-12-27): the dispersion in the photon virtuality x = k²

Addendum 2 of the preregistration moved the dispersion variable from the energy s to
x = k² = −q² at ν = 0. There R has one cut, on x < 0, made of two real
two-particle states: e+γ for 0 < t < 4 and e⁺e⁻ pairs for t ≥ 4 (t = −x, m = 1).

**P2b-i holds** (committed, `stage2b_virtuality_dispersion.py`, mpmath 30 digits).
With the literature R used only as a check object, the once-subtracted
dispersion R(x) = (x/π)∫ Im R/(t(t+x)) dt with R(0) = 0 reproduces R to
1.0·10⁻¹⁴ (x = 0.25) and 2.8·10⁻¹⁴ (x = 2). No second subtraction is needed.

**P2b-ii holds in scratch arithmetic** (float64 with exact sympy traces; scripts kept
outside `computations/` at `/mnt/project-files/lamb-realstate-scratch/`, h6, h13, h14).
The cut was computed from real states only, by Cutkosky cuts of the two vertex
insertions, the spanning photon and the external self-energy, with no literature
formula. Agreement with Im R of the literature, by range of t:

| range of t | real states | agreement | limited by |
|---|---|---|---|
| 10⁻³ to 4 | e+γ only | 10⁻¹² to 10⁻¹⁴ | float64 |
| 10⁻⁷ to 10⁻³ | e+γ only | 10⁻⁸ to 10⁻¹² | photon mass λ (error ~ λ/t; λ → 0 converges) |
| 4 to 100 | e+γ and e⁺e⁻ | 10⁻⁸ to 10⁻¹¹ | finite-difference derivative of the pair cut |
| 100 to 300 | e+γ and e⁺e⁻ | 10⁻⁷ to 3·10⁻⁶ | angular quadrature |
| just above 4 (t − 4 = 10⁻⁸) | e⁺e⁻ threshold, Im ≈ −2/√(t−4) | 2·10⁻⁷ | as above |

Below the pair threshold the real e+γ states alone give the whole cut. Above it every
pair cut uses the same two-body phase-space normalisation as the e+γ cut,
Im = π β ⟨N/D_rest⟩ with β = 2|r|/√t. The spanning photon has the propagator of
the electron line p₀ − l twice; its pair cut is the derivative ∂/∂M² of the single
pair cut with that line at mass M, taken at M = 1, with weight 1, because
1/((p₀−l)² − 1)² = ∂/∂M² [1/((p₀−l)² − M²)] at M² = 1 and the numerator does not
depend on M.

**Correction (same day).** A first scratch version wrote the pair phase space as
π|r|/√t, half of π β, and then restored the missing factor 2 by checking against the
literature cut at t = 6, 20, 50. With the phase space written as above, no factor is
taken from the literature: the agreement in the table is from real states and
Cutkosky alone (re-checked at t = 0.5, 4.0001, 6, 20, 50: 7·10⁻¹⁵, 3·10⁻⁷, 5·10⁻¹¹,
2·10⁻⁹, 2·10⁻⁹).

## Stage 3 in scratch arithmetic (P3, P4 at the arithmetic's limit, not at the preregistered 20 digits)

Feeding only the real-state cut into the stage 2b dispersion:

| k | R/α from real states | k²L/π (literature) | relative gap |
|---|---|---|---|
| 0.1 | −0.0115779209 | −0.0115778292 | 7.9·10⁻⁶ |
| 0.5 | −0.1280472203 | −0.1280450413 | 1.7·10⁻⁵ |
| 1.01 | −0.2823342276 | −0.2823265107 | 2.7·10⁻⁵ |
| 2 | −0.4686144650 | −0.4685936869 | 4.4·10⁻⁵ |
| 10 | −0.8065476299 | −0.8064163244 | 1.6·10⁻⁴ |

The gap grows with k because the large-t tail beyond t = 300 is taken as its limit
1/3; it is the quadrature, not the physics.

Final integral, the same pipeline run twice (h12):

| input cut | low-k constant (−5/9 = −0.555556) | A₅₀/π |
|---|---|---|
| literature Im R | −0.5555844 | 2.9574231 |
| real states only | −0.5555844 | 2.9574235 |
| target 139/32 − 2 ln 2 | | 2.9574556 |

The real-state input and the literature input agree to 1.3·10⁻⁷, and both sit
1.1·10⁻⁵ from the target; that shared gap is the quadrature (it is the same with
the literature cut).

## Stages 2b-ii, 3 and 4 at 40 digits (committed, `stage3_realstate_cut.py`, mpmath, photon mass exactly 0)

The scratch results above are superseded by this run. Witness:
`stage3_realstate_cut.witness.json` (4814 evaluations of the real-state cut, ~2 h).

**P2b-ii holds.** The cut from real e+γ and e⁺e⁻ states matches the literature cut at
t = 10⁻⁶ … 10⁴ to 4·10⁻¹⁹ … 10⁻²⁸ (the literature check object itself carries a
10⁻²⁵ imaginary offset and 30 digits).

**P3 holds at the preregistered precision.** L(k) from the real-state cut alone, by the
once-subtracted x-dispersion:

| k | L, real states | L, literature | relative gap |
|---|---|---|---|
| 0.1 | −3.637282316995544708538783 | −3.637282316995544708539355 | 1.6·10⁻²² |
| 0.5 | −1.609061444701221924045509 | −1.609061444701221924046048 | 3.4·10⁻²² |
| 1.5 | −0.5464869002836273948432353 | −0.5464869002836273948436023 | 6.7·10⁻²² |
| 2 | −0.3680326210965064511135355 | −0.3680326210965064511138222 | 7.8·10⁻²² |
| 10 | −0.02533431600515054883242671 | −0.02533431600515054883242663 | 2.9·10⁻²⁴ |

(k = 1 is replaced by 1.5 because the literature formula has a removable 0/0 there.)

**P4 holds.** From the real-state cut alone:

- low-k constant c₀ = −0.5555555555555555555549821, against −5/9 (gap 5.7·10⁻²²);
- A₅₀/π = 2.957455638880109381166266, against 139/32 − 2 ln 2 = 2.957455638880109381165536
  (relative gap 2.5·10⁻²²).

Two constants were read off the real-state cut itself, not taken from anywhere else:
- at small t, g − (2/3)t/(1+t) = a₂t² + …, with a₂ = 0.43333333333333333333 (13/30 to the digits shown);
- at large t, g = 1/3 − 0.6833333333333333/t + O(ln t/t²), i.e. 1/3 − (41/60)/t.
They are used only to close the integrals below t = 10⁻⁴⁰ and above t = 10⁸.

Note on the first full run: it gave a relative gap of 2·10⁻²¹. That came from forming
g − (2/3)t/(1+t) at the base 40 digits, where the two terms cancel at small t. The
difference is now formed at the working precision the cancellation needs.

## Where this leaves the falsifiers

- **F1 is not triggered.** The virtuality cut consists of real e+γ and e⁺e⁻ states only, and
  the single charge condition R(0) = 0 fixes the rest.
- **F2 is not triggered.** P3 holds to better than 10⁻²¹ at all five test k.
- **F3 is not triggered.** P4 holds to 2.5·10⁻²².

**What this establishes, and what it does not.** It is a numerical identity at 21 digits,
not a proof. Premises R-a…R-e are assumed, not derived: on-shell real states, Cutkosky
cuts, the Coulomb-gauge skeleton integral of the review, and analyticity of R in x off
the negative axis. The skeleton integral and its low-k subtraction come from the
literature (EGS review eq. 66–67); the real-state route replaces only the electron
factor L(k) inside it.

## Historical: stage 2a status before the change of variable


- F1 (a contribution not fixed by real states) is **not yet triggered and not yet
  cleared.** The subtraction constants are analytic functions of q² at fixed s below
  threshold. Their own discontinuities in q² come from real e⁺e⁻ pair states at
  timelike q² ≥ 4m². If a q²-dispersion over those pair states fixes them with only
  on-shell conditions as further input, the route closes (stage 2b). If it needs its
  own unfixed constants, F1 holds and this becomes a scope-(a) negative: real states
  alone, in this form, do not give the term.
- F2, F3: not yet tested.

## Next steps

1. Done (stage3_realstate_cut.py).
2. P4 holds at that precision, state the result in Lean as a conditional theorem
   on premises R-a…R-e (ask the owner before the math PR).

## Stage 5 (2026-12-29): the moment of the literature cut is exact

`stage5_exact_moment.py`: the cut of the literature electron factor has a closed form with no
logarithms (arctangents and square roots only), and its moment is exactly
K = π(95 + 192 ln 2)/768. Derivation: docs/audits/2026-12-29-lamb-real-state-moment-exact.md.
All checks pass; the 50-digit quadrature agrees to 1.9e-28.

So the conjecture now rests on one pointwise statement: the real-state cut equals that closed form
for every t > 0 (stage 3: 1e-19 to 1e-28 at 4814 points). Next step: evaluate the two-body
phase-space integrals of stage 3 in closed form.
