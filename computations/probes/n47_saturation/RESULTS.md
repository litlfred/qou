# N47 saturation probe: results (2026-12-20)

Preregistration: `PREREGISTRATION.md`, commit 69b851545aa, pushed alone before any code. Output: `probe.out.txt`. Scope (a); nothing wired.

| prediction | result |
|---|---|
| S1 unique positive root | holds |
| **S2** 2.5 ≤ x* ≤ 3.5 | **holds**: x* = 2.7254 (d* = 1.363 λ̄_π) |
| S3 bound, e(d*) < 0 | **fails**: e(d*) = +11.79 MeV per nucleon |
| S4 second shell moves x* < 0.2 | holds (0.142) |

Inputs: b_pair = 2.2783 MeV (corpus bond, from m_e and q₀), T(a) = 189.12 MeV (Fermi gas, Cal_π and the corpus nucleon mass), K = 27.671.

## Post-hoc finding (not preregistered; exact, and independent of b_pair)
At the self-consistent stationary point (W(d*) = b_pair), with W₀ held fixed:

- e″(x*) = (6 b/x*²)(1 + x* − x*²), so the point is a minimum **iff x* < φ = (1+√5)/2**;
- e(x*) = 3b(x* − 1), so it is bound **iff x* < 1**.

Here x* = 2.725 > φ, so the stationary point S2 found is a **local maximum (a barrier), not saturation**. In this minimal model (Pauli pressure + nearest-neighbour Yukawa bond normalised at the spacing), a saturating minimum needs d < φa, and a bound one needs d < a. Both the mean reading (d = 3a) and the mode reading (d = 2a) are excluded.

## Reading
S2's "holds" does not support N47: the point near 3a is the top of a barrier. The minimal saturation premise does not fix d at 3a. It would need more attraction than the single pair bond (the production strong energy also counts faces, tetrahedra and hinges) or a different repulsion. That is the next premise to test, and it needs its own preregistration.
