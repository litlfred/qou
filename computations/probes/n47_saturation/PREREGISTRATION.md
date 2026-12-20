# Preregistration: does saturation fix the nuclear spacing d? (N47, 2026-12-20)

Owner, 2026-12-20 12:49Z: "Y" to "preregister a probe of the saturation premise for N47 (does attraction plus a ring-native repulsion have a minimum, and where)". Thread "Close the nuclear named-choice gaps". Scope (a): a comparison probe. Measured values enter only as labelled calibration inputs (Cal_π, nucleon mass), never into a statement or a proof. Nothing is wired and no row changes.

## Why
N47 sets d = (3/2)λ̄_π and a = λ̄_π/2. PR 15928 proved that the one nuclear density does not fix d/a (mean 3, mode 2), and found that the attraction-only site sum has no stationary point (P6). Textbook nuclear physics fixes the spacing by **saturation**: the density at which the energy per nucleon is stationary, with a repulsion balancing the pion-range attraction.

## Literature (read before the run)
- Weizsäcker 1935 and Bethe–Bacher 1936: saturation of the binding energy per nucleon.
- Fermi-gas kinetic energy T/A = (3/5) E_F with spin–isospin degeneracy 4 (Bohr–Mottelson vol. I, §2-1). This Pauli pressure is the repulsion in the minimal model.
- FCC nuclear lattice: Cook–Dallacasa 1987 (cited in the corpus); density ρ = √2/d³ for nearest-neighbour spacing d.
- Yukawa 1935: pair range set by the exchanged mass. The corpus strand pair has range a = λ̄_π/2.

## Model (fixed now)
Bulk symmetric matter on FCC with nearest-neighbour bonds (12 neighbours, so 6 bonds per nucleon). Energy per nucleon:

  e(d) = T(d) − 6 W(d),  T(d) = κ/d²,  κ = (3/5)(ħc)²(3π²/√2)^{2/3} / (2 m_N c²),  W(r) = W₀ (a/r) e^{−r/a}.

Normalisation premise: the production bond energy `b_pair` (computations/nuclear, b_pair = m_e·(1+q₀)/ħ_q³·b1_k2_markov, derived from m_e and q₀) is the bond at the saturated spacing, W(d*) = b_pair. Stationarity e′(d*) = 0 with W′ = −W(1/r + 1/a) then gives, in x = d/a,

  x³ + x² = K,  K = κ/(3 a² b_pair) = T(a)/(3 b_pair).

The cubic has exactly one positive root x*. It is an algebraic function of K, so the result is exact: x* is reported as a rational bracket of width < 10⁻⁶ certified by sign changes of the cubic, with K bracketed the same way.

## Predictions (each can fail)
- S1: x* exists and is unique (one positive root). Certain given K > 0; a check of the set-up.
- **S2 (the test):** 2.5 ≤ x* ≤ 3.5, i.e. saturation with the corpus bond lands near the ruled d = 3a and away from the mode reading d = 2a. If x* < 2.5 or x* > 3.5, saturation with this bond does not support N47's 3/2.
- S3: the saturated state is bound, e(d*) < 0.
- S4 (sensitivity, reported not scored): adding the second FCC shell (6 neighbours at √2 d, 3 more bonds per nucleon with the same W) moves x* by less than 0.2.

## Not tested
A ring-native repulsion other than the Pauli kinetic term (for example an ω-range core), finite nuclei, Coulomb, asymmetry. Whatever S2 gives, no premise is adopted without an owner card.
