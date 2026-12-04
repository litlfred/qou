# Named choices N1–N29: closure candidates and dependencies (2026-12-04)

Owner, 2026-12-04: "look at N1-N29... can we close things? can we make dependencies between them (and then collapse/group rows?)" and "condense N1-29 table". The register (`intro-named-choices.md`) is now one condensed, grouped table. Rows N13 and N16–N25 are being narrowed in the sibling thread "Narrow the mass tower's unknowns"; this note covers N1–N12, N15, N26–N29.

## Dependency graph (groups)

Orientation (N29) → Lepton words (N5) → Quark and hadron words (N9, N10 via N29; N9, N10 via N8).
Neutral words (N1 → N2 → N3) → Quark and hadron words (N3 → N4, N9, N10; N1 → N11).
Within quarks: N9, N10 → N4 → N11; N9, N10 → N26.
Gravity: N27 → N28. States/electroweak and mass tower take no input from other groups.

New edge recorded: N9, N10 rest on N8, because `def:up-quark` and `def:down-quark` write the quark as the neutrino unknot localised in a colour tube ($\mathfrak u = \nu|^{\uparrow}_{\mathcal B_3,+}$).

## Closures (owner card "All three", 2026-12-04 15:51Z: all three applied)

1. **Retire N27 as derived from N28.** `prop:qou-canonical-action` already contains the summand $\int_A \mathrm{tr}_A(q\cdot R_\int)$. N28 identifies that summand with the Palatini four-form. Then "the gravity term is the Palatini four-form" (N27) is a consequence, not a separate input, and the trace-reversal $-\tfrac12$ is derived given N28 alone. The arrow in the register should reverse: N27 derived from N28.
2. **Merge N9 and N10 into one choice.** With rank two derived from unitarity (`prop:transcription-fibre-rank-two`), the fibre $V$ has exactly two weights $T_3 = \pm\tfrac12$. The single choice "a quark is an unknot strand carrying a weight of $V$, with positive crossings" gives both flavours; up and down are the names of the two weights.
3. **Merge N5, N6, N7 into one ladder rule.** The charged lepton of generation $g$ is the $T(2,2g)$ class: Hopf ($g=1$, representative $\sigma_0\sigma_1\sigma_0$, positive by N29), $T(2,4)$, $T(2,6)$. Linking number = generation. One rule replaces three rows; it is still a choice.

## Checked and not closable

- **N8 from N26.** Applying the component principle to a single constituent gives the unknot, but the same extension makes the electron one-component, against N5 (Hopf, two components). N8 stays a choice.
- **N3 vs N26.** For three constituents, "fewest crossings, non-split" selects the three-chain (4 crossings), not the Borromean rings (6). N3 carries the Brunnian/neutrality content; they are grouped but not merged.
- **N2.** The photon weights are derived from it; neutrality term by term is still the input.
