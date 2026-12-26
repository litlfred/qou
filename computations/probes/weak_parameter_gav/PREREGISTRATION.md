# Preregistration 1 — which weak braid parameter do g_A^(0) and |V_ud| already use? (N30 open item)

Refs the N30 weak-parameter question (docs/audits/2026-12-05-colour-flavour-spectral-labels.md, literature-and-gaps-table). Scope (a), nothing wired. Committed before the probe runs.

## Literature / corpus (comparison only)
Lusztig, Hecke algebras with unequal parameters (2003): two-parameter weights; corpus uploads review T4: the two mixed pair channels of a Deligne product W (x) V with parameters (a, b) have equal weight iff a^2 = b^2 (equal at 1:1, separated by x^8 at 1:3). Colour sigma has eigenvalues {q, -q^-1} with q = t^3 (LabelledMassTrace.lean:20). Corpus weak rows: g_A^(0) = (5/3)[3]_q/[2]_q^2 and |V_ud|^2 = [2]_q^2/([2]_q^2 + 4h^2), h = q - q^-1 (weak-axial-cabibbo-cayley.md), both evaluated at q = q0 = t^3. So the corpus weak rows already evaluate the weak sector at the colour parameter; by T4 the two mixed channels then coincide.

## Question
Is that choice forced by the weak rows themselves, or would the cube root t (weak parameter b = t, which separates the channels) do as well? If the weak rows only work at b = q, then N30's weak parameter is the colour parameter and the colour-symmetric / weak-antisymmetric mixed channels are degenerate in the labelled mass.

## Trials (3 weak parameters x 2 observables, q0 = 1.1099785827513808, t = q0^(1/3))
- W1 b = q0 (as in the corpus), W2 b = t, W3 b = t^2.
- For each: g_A^(0)(b) vs lattice 1.2630 (FLAG-based value used in ACCURACY, comparison) and |V_ud|(b) vs 0.97373 (PDG), relative error. Pass: g_A within 2 % and |V_ud| within 1 %.
Prediction: W1 passes (known, -0.67 %, +0.55 %); W2 and W3 fail both. The result then says the weak rows already fix b = q0 = t^3 and the T4 degeneracy applies, which is a consistency fact about the corpus, not a derivation of the weak parameter (the parameter was read off the rows, so this is not independent evidence for it).
Disclosure: the observables' functional forms and the comparison values come from the corpus rows; no fit.
