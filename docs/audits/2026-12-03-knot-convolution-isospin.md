# Knot convolution operators on the total isospin block (¹⁴C/¹⁴N)

Date: 2026-12-03. Owner (19:36Z): *"look at the knot convolution operators... how do they act?"*
Preregistration first: `computations/probes/knot_convolution_isospin/preregistration.md` (`9c0b26700`).
Probe, output, witness in the same directory. Habiro variable Q = q₀² (proton pin), mpmath 80 dps on
exact integer Laurent polynomials, small-N identities checked in sympy. 0 fitted parameters.

## How they act, and why this matters for the graph question

A knot K is a central element of U_q(sl₂), so on the colour-N block it is one number, the normalised
coloured Jones value J′_N(K) (`QOU.Observations.KnotConvolutionOperator`). Applied to the whole
nucleus (colour N = 2T + 1), its log ℓ_K(T) = ln J′_{2T+1}(K) is a function of total T by centrality,
with no choice of state. The per-edge operators of the ruled chain are central only on each pair, which
is why their sum is not a function of T (PR #10965, #11063). Composition multiplies the scalars, so
logs add under connected sum (`KnotConvolutionLog`).

## Results

ℓ_K(T) / (T(T+1) ln Q):

| K | T=1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|
| twist (framed unknot) | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| 4₁ | 0.880 | 1.226 | 1.834 | 2.402 | 2.796 | 3.062 | 3.247 |
| 3₁ right | −0.904 | 1.160 | 3.391 | 4.361 | 4.865 | 5.161 | 5.351 |
| 3₁ left | −0.562 | −0.497 | −0.429 | −0.369 | −0.319 | −0.279 | −0.246 |

- **The twist is the G2 term.** ℓ = T(T+1) ln Q exactly (to 10⁻⁴⁰). The existing T(T+1) twist of
  #10932 is the convolution operator of the framed unknot.
- **K1 held.** Nontrivial knots are not pure T(T+1): the ratio moves with T.
- **K2 held in shape.** ℓ_{4₁}/ℓ_twist rises to 3.25 at T = 7, toward the top-degree limit 4.
- **K3 failed (preregistered expectation wrong).** Both trefoils are negative at T = 1
  (J′_3(3₁ right) = Q² + Q⁵ − Q⁷ + Q⁸ − Q⁹ − Q¹⁰ + Q¹¹ is below 1 at Q = 1.232). Chirality changes
  the size (−0.90 vs −0.56) and the large-T behaviour, not the sign at T = 1.
- **K4 (the ¹⁴C point, comparison only).** ℓ_K(1)/ℓ_twist(1): 4₁ 0.880, 3₁ right −0.904,
  3₁ left −0.562. #10932: the twist gives 0.65 of what ¹⁴C needs. 4₁ alone would give 0.57; the
  trefoils have the opposite sign to the twist. No knot is adopted, and none is selected by this number.

## What it means

Centrality answers "why is it not on the graph": a T(T+1)-type term needs an operator on the whole
nucleus, and every knot convolution operator is one. What it does not answer is *which* knot acts on
the whole nucleus. That is G5 restated, and it is now a question about one knot rather than about a
state. The twist alone is short (0.65), small knots alone are shorter or of the wrong sign, and
connected sums add (e.g. twist # 4₁ would give 1.88 of the twist). Picking a sum to hit 1.546 would be
a fit; the knot of the nucleus has to come from the word (γγ rule), not from this table.
