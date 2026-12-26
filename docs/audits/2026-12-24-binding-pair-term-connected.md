# The binding pair term: disconnected and connected parts (2026-12-24)

Probe: `computations/probes/pair_term_connected/` (preregistered in `PREREGISTRATION.md` before the first run).
Exploration only; no production value changes. Inputs are those of `binding_block_multiplicative.py` after
the interleaved-word change (PR 18632): one block trace per nucleon, one value per bond, E₀ = Q_β.

## Literature

The split is the Ursell (Mayer) cluster expansion of a set function: H. D. Ursell, Proc. Cambridge Philos. Soc. 23
(1927) 685; J. E. Mayer, J. Chem. Phys. 5 (1937) 67. For a set function Φ on subsets of units, the pair term of the
Möbius expansion is Φ({u,v}) − Φ({u}) − Φ({v}) + Φ(∅), with coefficient 1. The paper states the same in
`mtower-markov-moves` part 3.

## What is exact

For any values V_1..V_M and any g, Σ_{u<v} g(V_u V_v) = (M − 1) Σ_u g(V_u) + Σ_{u<v} c_uv with
c_uv = g(V_u V_v) − g(V_u) − g(V_v). The probe checks it on all 16 atoms (residual below 1e-79).

So the production pair term z² Σ_{u<v} g(V_u V_v) is z²(M − 1) Σ g (the disconnected part, which grows like A²) plus
z² Σ c (the connected part).

## Result (MeV; paper's sign −Li_2^q(−|V|); the script's sign gives the same pattern)

| atom | production | disconnected part | connected part | no pair term | AME 2020 |
|---|---|---|---|---|---|
| 4He | 2.24 | 1.95 | −0.63 | 0.93 | 28.30 |
| 16O | 38.29 | 48.80 | −14.84 | 4.33 | 127.62 |
| 40Ca | 241.94 | 329.96 | −99.28 | 11.27 | 342.05 |
| 56Fe | 479.85 | 667.18 | −203.48 | 16.16 | 492.25 |

1. The production values for heavy nuclei come from the disconnected part. Its A² growth is what brings 56Fe near
   AME, and it would overshoot for heavier nuclei.
2. The connected part is negative for every atom (it unbinds).
3. With the disconnected part removed, every reading that grows linearly in A (Möbius pairs of neighbours, z² pairs of
   neighbours, or no pair term) gives 16–54 MeV for 56Fe against 492 MeV. The Möbius pair term over all pairs
   (coefficient 1) is negative and grows like A².

All five preregistered predictions held.

## What this means for the gap list

The pair term is not where the heavy-nucleus binding comes from; once its disconnected part is taken out, the linear
terms are about ten times too small (about 0.3 MeV per bond in the paper's sign, against about 8.8 MeV per nucleon).
The gap is in the bond term itself: the bond letters (gap 4) and the energy scale E₀ (gap 6). Which pair term replaces
the production one is the owner's decision; none of the readings is derived from the mass identity.
