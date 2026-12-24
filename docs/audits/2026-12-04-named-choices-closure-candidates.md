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

## Resolving the two tensions (owner, 2026-12-04 10:55 ET: "tension means an issue and something to derive/work out")

Probe: `computations/probes/named-choices/constituent_principle_check.py` (SnapPy link tables and a brute-force search over 3-strand braids; exact crossing and linking counts).

**What is wrong.** N26 as worded ("closure components = constituents, fewest crossings") is too weak in two places:

- Two components, |lk| = 3: there are two 6-crossing links, T(2,6) = L6a3 and the hyperbolic L6a2; for |lk| = 4 there are three, for |lk| = 5 eight. So fewest crossings does not pick the tau.
- Three components: fewest crossings picks the 3-chain Hopf # Hopf (4 crossings), not the Borromean rings.

**Candidate fix: the pure-braid constituent principle.** A bound state of n constituents is the closure of a *pure* braid on n strands, one strand per constituent, with prescribed pairwise linking numbers, of shortest length. Then:

| n | linking data | shortest pure braid | closure | replaces |
|---|---|---|---|---|
| 1 | — | empty | unknot | N8 (neutrino) |
| 2 | lk = g | $\sigma^{2g}$ (the only pure 2-braids are $\sigma^{2k}$) | $T(2,2g)$ | N5 ladder, given lepton = two constituents, generation = lk |
| 2 | lk = ±1 | $\sigma^{\pm 2}$ | Hopf | N26 meson |
| 3 | pairwise lk = 0 | $(\sigma_1\sigma_2^{-1})^3$, length 6, unique up to symmetry | Borromean | N3, given pairwise lk = 0 |

**Tensions that remain (something to work out):**

1. *What are the two constituents of a charged lepton, and why is generation the linking number?* The principle makes a charged lepton two strands (one plausibly the neutrino unknot), while the register calls it one particle.
2. *Baryon crossing signs vs N9.* Pairwise lk = 0 forces each pair of quark strands to cross with both signs; the Borromean word $(\sigma_1\sigma_2^{-1})^3$ has three negative crossings. N9 says quark crossings are positive, as for all matter. One of the two statements is wrong, or "positive" must mean something other than the crossing sign in the baryon word.
3. *Why pairwise lk = 0 in a baryon?* Candidate: term-by-term neutrality (N2) read on each pair of strands.
4. *Electron and π⁺ share the Hopf class $\sigma^2$.* They differ only by the strand weights.
