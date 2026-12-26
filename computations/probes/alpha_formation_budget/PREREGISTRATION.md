# Preregistration: where the seven missing powers of ten in α formation go

Bean `qou-o6v0`. Written and committed before the probe exists. **Not blind:** the single-shell result
for ²¹²Po (`alpha_formation_amplitude`, −6.99 dex) was known, and head estimates are disclosed below.

## Question

One shell-model configuration, h9/2² for the protons and g9/2² for the neutrons, gives a formation
probability 10⁷ times too small for ²¹²Po. How much of that is a missing operator, and how much is
missing mixing of configurations?

## Rule (no free parameter, no half-life used)

1. **Norm.** An α placed outside a daughter that fills 5 proton and 6 neutron oscillator shells loses
   the part that the Pauli principle forbids. At 22 quanta the surviving fraction is
   `μ = 22!/(5!² 6!² 4²²)` (Lean: `AlphaNormOperator.weight_alpha`). The old calculation divided by 1.
   Fliessbach's normalised amplitude divides the probability by `μ`.
2. **Pair ceiling.** Take any proton pair and any neutron pair, each with J = 0, inside the open
   oscillator shell, and no proton-neutron correlation. The largest formation probability is
   `P_p · P_n · B²`, with `P = Σ_l (bracket of (nl)² onto relative 0s)²` over the orbits of the shell and
   `B²` the bracket of the two pair centres onto the α.
3. **Closed orbits.** The same with h11/2 (protons) and i13/2 (neutrons) taken out, because ²⁰⁸Pb
   fills them.
4. **Degenerate pairing.** The pair spread over the remaining orbits with weights `(2j+1)/Σ(2j+1)` and
   coherent signs. This is the limit of equal level energies, not a prediction.
5. **Tail.** The oscillator wave at the touching radius against the Wigner limit, as in the old probe.

Everything except the tail is exact rational or algebraic arithmetic.

## Predictions

* B1 (independent check of the Lean theorem): `P_p = C(10,5)/2¹⁰` and `P_n = C(12,6)/2¹²` exactly.
* B2: the old probability is below `μ` and below the pair ceiling.
* B3: the norm is worth 2.07 dex.
* B4: the pair ceiling divided by `μ` lies between 0.1 and 0.25. So without proton-neutron
  correlation the normalised formation probability cannot reach 1 at 22 quanta.
* B5: degenerate pairing recovers more than 2 dex of the configuration-mixing gap.

Head estimates made first: `μ = 0.00856`, ceiling over `μ` = 0.16, tail 1.24 dex.

## What a pass would and would not mean

It would turn one unexplained factor into named parts with sizes. It would not derive `S`: the share of
each orbit needs the level energies, and the tail needs a wave that is not an oscillator wave. The
daughter is held fixed, so its recoil is left out of `μ`.
