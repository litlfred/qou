# Preregistration: proof route for the k=2 stabilisation weight (general n, general N)
Date 2026-12-12, written before the proof is attempted. Follows PREREGISTRATION.md and the exact-rational check (PR 13768).

Claim to prove, division-free and ring-first, over a Markov trace tower `OcneanuTrace.MarkovTrace` with `BraidedTower` (quadratic h = q - qi, q qi = 1), generators a = g m, b = g(m+1), c = g(m+2), cable block C = b a c b, S_a = a + qi, S_c = c + qi (so S_a a = q S_a), y in H(m+1), Z = y S_a:
  (+)  tr(Z C S_c) = z^2 q^2 (q+qi) tr(Z)
  (-)  tr(Z C^{-1} S_c) = zinv^2 q^-2 (q+qi) tr(Z)  with C^{-1} = b^-1 c^-1 a^-1 b^-1, written with qi = q^-1.
No hypothesis on z (general N): both are polynomial in z, zinv. Dividing by [2]^2 and the projector weight tau_2 gives z_2^{+-}.

Route (hand derivation, checked against the exact-rational probe at 28 runs): expand S_c = c + qi; tr(Z C) = z^2 tr(Z a^2) (cyclicity, Markov at levels m+2 then m+1, braid relation aba = bab); tr(Z C c) = z^2 tr(Z a^3) (c b c = b c b, then the same two Markov steps); then Z a^k = q^k Z and h = q - qi give z^2 (q^3 + h + qi) tr Z = z^2 q^2 (q+qi) tr Z. Negative: same with g^-1 = g - h.
Falsified if a step needs an extra hypothesis (e.g. membership of y in a smaller level); then report which.
Lean: `QOU/MassTheory/MTower/CableStabilisationWeight.lean`, lean-direct, no sorry, no native_decide, no measured values. A Conditional row only if a compiled class exists; none is added by this proof (it is an unconditional theorem about any Markov trace tower).
Literature: Wenzl 1987/1988 (Hecke traces and projectors), Aiston-Morton (idempotents, coloured Jones), Turaev/Kassel-Turaev ch. 4 (cabling, Markov traces).
