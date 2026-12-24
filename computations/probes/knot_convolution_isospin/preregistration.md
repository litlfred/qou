# Preregistration: knot convolution operators on the total isospin block (¹⁴C/¹⁴N)

Date: 2026-12-03, written before computing. Owner question (thread "Derive the 14C isospin term",
19:36Z): *"look at the knot convolution operators... how do they act?"* Follows PR #11063.

## Setting

A knot K gives a central element of U_q(sl₂); on the colour-N block it acts by the normalised
coloured Jones value c_N(K) = J′_N(K) (`QOU.Observations.KnotConvolutionOperator`). Applied to the
whole nucleus (total isospin T, colour N = 2T + 1) its log ℓ_K(T) = ln J′_{2T+1}(K) is a function of T
by centrality, so it is a candidate isobar term with no state choice. J′_1(K) = 1 for every K, so
ℓ_K(0) = 0 and the ¹⁴C/¹⁴N difference is ℓ_K(1) = ln J′_3(K).

Habiro variable Q = q₀² (corpus convention, `habiroJ41_two`), proton pin, mpmath 50 dps on exact
integer Laurent polynomials. Knots:

- **twist** (framed unknot, one turn): c_N = Q^{(N²−1)/4}, so ℓ = T(T+1) ln Q, the G2 twist of #10932.
- **4₁**: Habiro sum `habiroJ41` (amphichiral).
- **3₁ right / left**: Habiro J′_N = Σ_n Q^n (Q^{1−N};Q)_n (Q^{1+N};Q)_n and its mirror Q ↦ Q⁻¹.
  Check: J′_2(right) = Q + Q³ − Q⁴.

## Expectations (stated now)

- **K1.** ℓ_K(T) is not exactly a·T(T+1) for 4₁ or 3₁: a linear-in-T part remains. The ratio
  ℓ_K(T)/(T(T+1) ln Q) is not constant in T (report it, T = 1..7).
- **K2.** At large T, ℓ_{4₁}(T)/ℓ_twist(T) → 4 (top Q-degree N(N−1) vs (N²−1)/4).
- **K3 (chirality).** ℓ_{3₁ right}(1) and ℓ_{3₁ left}(1) have opposite signs: the mirror image
  reverses the sign of the isobar term. 4₁ (amphichiral) has one value.
- **K4.** Report ℓ_K(1)/ℓ_twist(1) for each knot. #10932 says the twist gives 0.65 of what ¹⁴C needs
  (needs ×1.546). That number is a comparison only: no knot is selected by it, and a knot landing
  near 1.546 would not be adopted on that ground.
