# Preregistration: the size of the V(2)³ isospin gap (issue #14487)

Written 2026-12-15, before any run. Owner card 2026-12-14 23:53Z: "Adopt spin reading, then derive size";
binding need not hold at q = 1. No fitting; exact arithmetic over ℚ(q) (sympy / Fraction); the proton pin q₀
enters only as its rational cut at the end. Measured values are comparisons only and enter no argument.

## Setting

PR #11188 (`computations/probes/pshell_exchange_sign/`): in a full-antisymmetric 0p shell under the spin reading,
¹⁴N E(T=1) − E(T=0) = E₀ · Δw, with Δw = w₁₀ − w₀₁, w_T = −ln r_T the channel trace ratios of V(2)³
(`edge_isospin_channels`), E₀ = 4.2275 MeV (ruled 2026-09-05). Value 0.018985 MeV; comparison 2.313 MeV (122×).

## Questions, in this order

- **S1 (exact Δw).** Give r₀(q), r₁(q) as elements of ℚ(q) (exact Markov traces of the edge word), the leading
  term of Δw in h = q − 1 (or ħ_q), and a rigorous upper bound on Δw on (1, q₀]. Prediction: Δw = c·h³ + O(h⁴)
  with c rational and Δw(q₀) = 0.0044909…; P(S1 changes the 122× by more than 2×) < 5 %.
- **S2 (spatial strength).** The probe sets the 0p contact L = 0 pair weight to 1 by convention. Derive the
  two-body radial factor of a contact pair in a 0p shell as a ratio to the s-wave pair it is normalised against
  (Talmi-integral ratios, exact rationals for oscillator orbitals; no length scale needed for a ratio). Report the
  multiplier it puts on the ¹⁴N gap. Prediction: a rational factor of order 1 (between 1/4 and 4).
- **S3 (no-go form).** From S1 and S2 state, exactly, the energy unit E_req a V(2)³ spin-reading gap would need to
  reach the comparison, and list which corpus-derived units (E₀, E₀-tower 2.656·E₀) fall short. A derived unit
  is not chosen here; picking one by the gap would be selection against the target.

## Checks (pass/fail, recorded before the run)

1. r₀, r₁ evaluated from the ℚ(q) forms at q₀ agree with the witness to 40 digits.
2. Δw has no h⁰, h¹, h² term (exact).
3. The S1 bound holds at every rational q in a 40-point grid of (1, q₀] and is proved symbolically.
4. S2 factor is an exact rational, reproduced by two independent constructions (CG sum and Talmi).
5. No float, numpy or `math` in the probe (grep).

Lean: a ring-first lemma for S1's leading coefficient (clearing denominators), no measured value. Nothing is
wired; any content change goes to the owner on a card first.
