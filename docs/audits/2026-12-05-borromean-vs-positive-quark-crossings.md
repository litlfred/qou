# Borromean proton vs positive quark crossings: the two routes (2026-12-05)

Owner card 2026-12-04 (answered 2026-12-05 08:37Z): *"Research both first"* on "Borromean proton vs positive quark crossings: which gives way?". Milestone qou-nt00, epic qou-nt04. Nothing in the corpus is changed by this note.

## The tension

- `def:categorical-proton` writes $\mathcal B_3 = (\sigma_0\sigma_1^{-1})^3$ and, in the same sentence, says all three strands are matter strands with positive crossings. The word has three negative crossings.
- N9 and `def:antiparticle` (owner two-marker ruling, 2026-12-03): positive crossings mark matter; reversing every crossing is the antiparticle map.

## Facts (exact, checked)

1. **No positive braid closes to the Borromean rings.** In a positive braid each crossing between components $i, j$ adds $+\tfrac12$ to $\mathrm{lk}(i,j)$. Pairwise $\mathrm{lk} = 0$ then forces no crossing between distinct components: the closure is split. (Thread "Test the EM and mass conjectures", Dec 4.)
2. **The Borromean word is its own antiparticle.** $(\sigma_0^{-1}\sigma_1)^3$ is conjugate to $(\sigma_0\sigma_1^{-1})^3$ (conjugate by $\Delta$, then rotate), so every Markov trace agrees; checked in $H_3$ at $z = q^3/(q^2+1)$. Under `def:antiparticle`, proton word = antiproton word.
3. **Charge as half-writhe already fails on both sides.** `def:coulomb-charge`, $Q = \tfrac12(n_+ - n_-)$, gives $Q = 0$ on the Borromean word ($p$ has $+1$) and $Q = \tfrac32$ on $\sigma_0\sigma_1\sigma_0$ ($e^-$ has $-1$). So the electric charge has to come from the strand weights on either route.
4. **Shortest positive pure 3-braids** (one strand per constituent, non-split; probe below): length 4, $\sigma_0^2\sigma_1^2$, the 3-chain, lk $(1,1,0)$; length 6, lk $(1,1,1)$, the full twist $\Delta^2 = (\sigma_0\sigma_1)^3$, closure $T(3,3)$. $\Delta^2$ is central in $B_3$, so it is colour-symmetric on the nose. Nothing positive and non-split has pairwise lk $(0,0,0)$.

## Route A: the antiparticle flips the strand weights, not the crossings

- N9 drops "positive crossings". Antiparticle = weight duality $V \to V^*$, $T_3 \mapsto -T_3$, word unchanged. Crossing reversal stays as a separate involution: time reversal, as N29 already reads it (positive crossing = forward time).
- Proton stays $\mathcal B_3(u,u,d)$; antiproton is $\mathcal B_3(\bar u,\bar u,\bar d)$, distinct by weights. No Borromean number moves (355 corpus files mention Borromean; none change).
- Positron = $\sigma_0\sigma_1\sigma_0$ with dual weights; the negative Hopf word $\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$ becomes the time-reversed electron. `def:positron-knot`, `def:antiparticle` and the Feynman–Stueckelberg remark are rewritten.
- Meson: $\pi^\pm$ are $\sigma_0^{2}$ with weights $(u,\bar d)$, $(d,\bar u)$; $\sigma_0^{-2}$ is the mirror (time-reversed) pion, not $\pi^-$. `def:categorical-meson` changes its sign reading.
- Matches fact 3: charge is a weight quantity (Gell-Mann–Nishijima form), and C and the crossing involution become separate, as C and T are.
- Revisits the 2026-12-03 two-marker ruling: the two markers become (weight: flavour and charge conjugation) and (crossing sign: time orientation).
- Checked compatible with the n–p sign result (PR #11677): its β⁻ argument uses that $e^-$ and the β⁻ vertex are positive words, a word fact that Route A keeps.

## Route B: keep positive quark crossings; the proton is not Borromean

- N3 is replaced: the baryon is the shortest colour-symmetric positive pure 3-braid, $\Delta^2 = T(3,3)$, pairwise lk 1, which breaks pairwise neutrality (the content of N2/N3).
- `thm:borromean-word-minimal` stays true but no longer describes the proton.
- Every Borromean-derived number moves: $\mathrm{tr}$ of the new word differs ($F = 6 + \tfrac{19}{2}h^2 + \tfrac94 h^3 + \dots$ vs $F_{\mathrm{Bor}} = 6 - 9h + \tfrac{19}{2}h^2 - \dots$; thread "Test the EM and mass conjectures"). The proton Borromean assembly is the $q_0$ calibration (owner card, Dec 4), so $q_0$ moves and with it every scored row. That is a master-parameter change.
- Antiproton $\Delta^{-2}$; $T(3,3)$ is chiral, so the antiparticle map keeps working.

## Comparison

| | Route A (weights) | Route B (positive $T(3,3)$) |
|---|---|---|
| Changes | N9 wording; antiparticle, positron, meson sign reading | N3; proton/neutron words; $q_0$ and every number |
| Borromean results | all kept | all re-derived |
| Proton ≠ antiproton | by weights | by crossings |
| Charge | from weights (needed anyway) | from weights (needed anyway) |
| Named-choice count | unchanged | unchanged |

Recommendation: Route A. It is the smaller change, it is forced on the charge side anyway (fact 3), and it separates charge conjugation from time reversal.

## Probe

`computations/probes/named-choices/positive_pure_three_braids.py` (SnapPy; exact linking numbers).

## Decision and what is left (2026-12-05 08:41Z)

Owner card: *"Route A: weights flip"*. Applied in this PR: antiparticle, positron, antiparticle-crossing-reversal (item 1 and the antiproton line), meson sign reading, up/down quark, proton, knot–particle dictionary, hadron proton example, Borromean quark conjecture, TM knot pairs, N9 in the register, owner-rulings row.

Downstream sites that still write the positron as the mirror word $\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$ or the antiparticle as crossing reversal, each needing a derivation check rather than a text swap (bean qou-nt10):
`appendix-knot-periodic-table/particle-nf-table.md`, `mass-theory/breit-wheeler-vertex.md`, `predicted-spectra/chirality-trefoil-electron-positron.md`, `predicted-spectra/beta-decay-skein-properties.md`, `predicted-spectra/knot-operator-selection-proof.md` (positron demand profile), `predicted-spectra/fundamental-particles-intro.md`, `predicted-spectra/lepton-number-categorical-properties.md`, `predicted-spectra/parity-violation-skein-interpretation.md`, `nuclear-interactions/two-photon-pair-production.md`, `observations/cp-violation-*.md`.
