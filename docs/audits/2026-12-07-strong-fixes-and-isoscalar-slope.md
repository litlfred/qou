# Three conjecture-audit fixes to the strong count, and the heavy isoscalar slope

**Date:** 2026-12-07 · **Scope:** (a) comparison probe; production unchanged, nothing wired, nothing decided for production · Owner card 17:49:28Z, "Both, fixes first" · **Preregistration:** `computations/probes/strong_fixes_isoscalar/PREREGISTRATION.md` (commit ee45ff07bd, before any number; β addendum 25b635ac26, before any β number) · **Probe:** `slot1_variants.py`, `collect.py` (raw counts), `score.py` (arms), `beta_step.py`; outputs `score.out.txt`, `beta_step.out.txt`, `binding-by-arm.json`, witness `strong-fixes-isoscalar.witness.json`. AME2020 is the comparison side only.

## Result in one paragraph
**F1** (quantum trace in the like/p–n ratio) is the big one: 0.7881 → 0.9356, and the median |ΔB|/B falls from 7.31 % to 3.65 %. **F2** (one word order) moves the ratio by −0.7 % and the median by +0.13 points; it passes. **F3** (edges under the port cap P1, bulk share 1/4) is consistent with P1 but removes about 2 MeV per nucleon. The median rises to 29.4 %, so F3 fails the score bar. On top of F1 + F2, the heavy band is still short by 0.33 MeV per nucleon and 2.1 MeV per α step. Second-neighbour pairs at the one-density Yukawa ratio y₂ remove the shortfall: K1 takes all of them and K2 only the octahedron diagonals, i.e. pairs that share a Delaunay cell. Both pass the preregistered bar, and K2 reaches a 0.90 % median. **The good numbers rest on edge share 1/2, which is the budget-6 reading that F3 calls inconsistent with P1.** Once F3 is applied, nothing tested here closes the gap. Read the K2 pass as a lead with that tension attached, not as a result.

## Literature (first)
* **Weizsäcker / Bethe–Weizsäcker:** the volume term a_V ≈ 15.8 MeV per nucleon is isoscalar. An α step keeps N − Z fixed, so in a smooth mass formula it reads the isoscalar A-slope (about 4·a_V less the surface and Coulomb steps), not the isovector slope. This is the frame for the "per α step" shortfall below.
* **FCC nuclear models (Cook–Dallacasa; N. D. Cook, *Models of the Atomic Nucleus*).** In the FCC lattice model the binding is a count of nearest-neighbour bonds times an effective bond energy, with Coulomb summed over the proton sites. Because the bond energy is effective, second-neighbour terms are not separated out there. The library holds Cook 2011 (`library/cook2011`, arXiv 1101.4251) and Cook 2013 (`library/cook2013-quantum-nucleodynamics`) only as reference entries, with no extracted results. Nothing from them enters here, and this summary is from general knowledge, not re-read.
* **Lattice EFT** (Lähde and Meißner 2019; `arxiv-1906.12122v2` in the library; Elhatisari et al., PRL 117 (2016) 132501; Lu et al. 2019, "Essential elements for nuclear binding"). The α–α interaction, and with it the binding of α-like and heavier nuclei, depends strongly on the range and locality of the short-range interaction (a local versus non-local smearing switches between a nuclear liquid and an α-particle gas), while light nuclei depend on it much less. Qualitatively that is the K1/K2 pattern here. In lattice EFT the range parameters are fitted, and **no held paper gives a cell-local cut-off for an FCC strand network**. Nothing ingested.

## Part 1: the three fixes

### What each fix is, and where production uses it
* `w_like_over_pn` is computed in `computations/tetrahedral_3d_simplicial_binding.py` (`_k2_slot1_balls`). It is used as `b_like = b_pair · w_like_ratio` in `strong_contact_budget_mev`, in `evaluate`, and in every probe row built on `edge_link_closure` / `strong_ground_state_*`.
* `b1_k2_markov` (word w_k2_appended = nucleon₁·nucleon₂·bridge) sets b_pair. The ratio uses w_p2_chain = nucleon₁·bridge·nucleon₂.
* The edge share 1/2 is the bulk value in `strong_contact_budget_mev` and the bulk endpoint of the TF share in the probe row.

| quantity (q₀, Arb balls) | value |
|---|---|
| b1 on the appended word (production b_pair) | 0.00205536822 |
| b1 on the chain word | 0.00208758750 |
| ratio, indicator weights, chain word (production) | 0.788097 |
| **F1** ratio, Markov weights [j+1]_q, chain | 0.935581 |
| **F2** ratio, indicator weights, appended | 0.782466 |
| **F1 + F2** ratio, Markov weights, appended | 0.934654 |

**F2's single order is the appended K₂ word**, used for both the scale and the ratio. The 3D count's edge is a K₂ pair, and the commit that introduced both words (aa59767a3b) names the appended one "K_2 whole-nucleus word". It names the interleaved one as the legacy 1D chain proxy's word. This choice was fixed in the preregistration before any score. Moving both onto the chain word instead raises b_pair by 1.6 %. That scores better (diagnostic rows below), and it is **not** the preregistered choice.

**F3 primary:** each edge carries the same port cap as the cells, c_e = geometric mean of min(1, 3/deg). This was production's capped edge rule before R-b. The probe checks that every degree-12/degree-12 edge gets exactly 1/4. The secondary F3b keeps the TF interpolation and replaces its bulk endpoint 1/2 by 1/4.

### Scores (2,542 nuclides; base B0 = the ladder row: `p_pref`, TF edges, octahedra, site-sum Coulomb, shell, minus the Pauli ladder)
Columns: mean and median |ΔB|/B, then the signed mean by band (%), then the heavy shortfall per nucleon (AME − B)/A in MeV, then the α-step shortfall Δ_α = ΔB_AME − ΔB_pred over (Z,N) → (Z+2,N+2) by band (MeV, 2,369 pairs).

| arm | mean | median | A ≤ 16 | 17–56 | 57–150 | ≥ 151 | short/A ≥ 151 | Δ_α 17–56 | Δ_α 57–150 | Δ_α ≥ 151 |
|---|---|---|---|---|---|---|---|---|---|---|
| B0 without ladder (reference) | 4.68 | 4.14 | +14.8 | +1.7 | −3.5 | −4.2 | 0.33 | 4.61 | 3.71 | 4.41 |
| **B0** (ladder row) | 7.21 | 7.31 | −7.9 | −2.3 | −6.3 | −8.2 | 0.64 | 3.73 | 2.89 | 3.26 |
| B0 + F1 | 3.92 | 3.65 | −3.8 | +1.1 | −2.8 | −4.1 | 0.32 | 2.63 | 1.77 | 2.11 |
| B0 + F2 | 7.34 | 7.44 | −8.0 | −2.4 | −6.5 | −8.3 | 0.65 | 3.77 | 2.93 | 3.31 |
| B0 + F3 | 28.35 | 29.40 | −5.4 | −16.1 | −27.2 | −33.9 | 2.66 | 11.11 | 11.72 | 13.13 |
| **B0 + F1 + F2 (C\*)** | 3.94 | 3.67 | −3.8 | +1.1 | −2.9 | −4.2 | 0.33 | 2.64 | 1.78 | 2.12 |
| B0 + F1 + F3 | 26.09 | 27.05 | −1.2 | −13.5 | −24.9 | −31.4 | 2.46 | 10.43 | 11.06 | 12.51 |
| B0 + F2 + F3 | 28.44 | 29.49 | −5.6 | −16.2 | −27.3 | −34.0 | 2.66 | 11.14 | 11.74 | 13.15 |
| B0 + F1 + F2 + F3 (all three) | 26.11 | 27.07 | −1.2 | −13.5 | −24.9 | −31.4 | 2.46 | 10.43 | 11.06 | 12.51 |
| *diag:* B0 + F3b | 28.19 | 29.05 | −19.7 | −18.3 | −26.8 | −33.1 | 2.59 | 10.89 | 11.37 | 12.56 |
| *diag:* B0 + F1 + F2 + F3b | 25.79 | 26.61 | −16.5 | −15.9 | −24.5 | −30.5 | 2.39 | 10.18 | 10.71 | 11.90 |
| *diag:* both on chain word | 5.27 | 5.20 | −6.0 | −0.4 | −4.3 | −5.9 | 0.46 | 3.01 | 2.11 | 2.42 |
| *diag:* F1 + both on chain word | 2.31 | 1.64 | −1.9 | +3.0 | −0.7 | −1.8 | 0.14 | 1.89 | 0.97 | 1.26 |

(F3b rows with F2 only or F1 only are in `score.out.txt` and lie within 0.3 points of the rows shown.)

### Preregistered checks, Part 1
| check | outcome |
|---|---|
| S-F1: like and p–n weights are [j+1]_q | **pass** (code path; ratio 0.935581, matching the audit's 0.9356) |
| S-F2: b_pair and ratio from one word | **pass** (both appended) |
| S-F3: bulk degree-12 edge share = 1/4 exactly | **pass** (every degree-12 edge cap is 0.25) |
| Q-F1: median not worse by > 1 point | **pass** (−3.66 points) |
| Q-F2 | **pass** (+0.13 points) |
| Q-F3 | **fail** (+22.09 points). Structurally right, much worse on score |
| P1: F1 raises the heavy band by +3 to +8 points | held (+4.04) |
| P2: F2 moves the ratio < 5 % and every band < 2 points | held (−0.71 %; largest band move 0.16) |
| P3: F3 lowers the heavy band by > 15 points and fails Q | held (−25.7 points) |
| Carried set C\* | **F1 + F2** |

### β step (addendum, diagnostic)
Median |δ_pred − δ_AME| for the β⁻ binding step δ = B(Z+1, N−1) − B(Z, N), over all isobaric neighbour pairs in the set:

| arm | median, all | A ≤ 16 | 17–56 | 57–150 | ≥ 151 |
|---|---|---|---|---|---|
| B0 | 2.67 MeV | 3.43 | 2.61 | 2.40 | 2.90 |
| B0 + F1 | 2.59 | 4.05 | 2.48 | 2.34 | 2.85 |
| B0 + F2 | 2.67 | 3.40 | 2.62 | 2.40 | 2.90 |
| B0 + F3 | 2.60 | 3.46 | 2.46 | 2.41 | 2.88 |
| C\* | 2.59 | 4.05 | 2.48 | 2.35 | 2.84 |
| C\* + K1 / + K2 | 2.60 / 2.60 | 4.08 | 2.53 / 2.54 | 2.33 / 2.34 | 2.79 / 2.79 |

P7 (F2 moves the β median by < 0.1 MeV) held: +0.005. The fixes barely touch the β step. The one visible effect is that F1 worsens the light band (3.43 → 4.05 MeV), because a larger like-pair weight changes the p–n versus like balance that one conversion flips.

## Part 2: the heavy isoscalar slope on C\* = B0 + F1 + F2

### How big the shortfall is
On C\* the heavy band (A ≥ 151) is short by **0.33 MeV per nucleon** and **2.1 MeV per α step**. It is 1.8 MeV per α step at 57–150 and 2.6 at 17–56. On B0 it was 0.64 MeV per nucleon and 3.3 per α step (P4, prediction 1.5 to 5: held). The sibling decay thread's ≈ 9 MeV per α step was measured on production's own base: S0 share, no octahedra or TF, no ladder, with site-sum Coulomb swapped in. The octahedra and TF edges of the row already supply most of that. F1 supplies another 1.1 MeV per α step.

Per nucleon in ²⁰⁸Pb (`p_pref`, C\* weights): nearest-neighbour edges 5.42 MeV. F1's gain is 0.32 MeV. All second-neighbour pairs at y₂·½ add 0.44 MeV (2.02 pairs per nucleon). Cell-pair diagonals add 0.35 MeV (1.60 per nucleon; the bulk limit is 3).

### Candidates (y₂ = e^{−3(√2−1)}/√2 = 0.204086, from the row's one-density range; pair weight b or b·w_like as in C\*; share 1/2, the bulk edge share of C\*)
| arm | mean | median | A ≤ 16 | 17–56 | 57–150 | ≥ 151 | short/A ≥ 151 | Δ_α 17–56 | Δ_α 57–150 | Δ_α ≥ 151 |
|---|---|---|---|---|---|---|---|---|---|---|
| C\* | 3.94 | 3.67 | −3.8 | +1.1 | −2.9 | −4.2 | 0.33 | 2.64 | 1.78 | 2.12 |
| C\* + K1 (all second neighbours) | 2.49 | 1.65 | −1.3 | +4.7 | +1.8 | +1.4 | −0.11 | 1.06 | −0.15 | 0.16 |
| **C\* + K2 (cell pairs: octahedron diagonals)** | **1.85** | **0.90** | −1.9 | +3.6 | +0.6 | +0.3 | −0.03 | 1.40 | 0.19 | 0.43 |
| *diag:* all three + K1 | 23.77 | 24.61 | 0.0 | −11.7 | −22.6 | −28.6 | 2.24 | 9.63 | 10.10 | 11.54 |
| *diag:* all three + K2 | 24.30 | 25.14 | −0.2 | −12.3 | −23.2 | −29.2 | 2.28 | 9.81 | 10.27 | 11.67 |

| check (on C\*) | K1 | K2 |
|---|---|---|
| (i) heavy band up ≥ 3 points | pass (+5.6) | pass (+4.5) |
| (ii) light band moves ≤ 3 points | pass (+2.5) | pass (+2.0) |
| (iii) median below C\*'s | pass | pass |
| (iv) heavy Δ_α shortfall at least halved | pass (2.12 → 0.16) | pass (2.12 → 0.43) |
| **bar** | **pass** | **pass** |
| *diag, on all three fixes* | fail (i), (iv) | fail (i), (iv) |

| prediction | outcome |
|---|---|
| P5: K2 heavy within 1 point of K1 | **failed** narrowly (1.11 points apart). Heavy balls are still mostly surface: 1.60 cell pairs per nucleon against 2.02 second-neighbour pairs at ²⁰⁸Pb |
| P6: K1 cuts the heavy Δ_α shortfall by 1.5–3 MeV | held (1.96) |

## What this says, and what is open
1. **F1 is a structural correction with a large effect.** The like/p–n ratio was the one trace in the slot-1 invariant taken with indicator weights. With the Markov trace that every other slot-1 quantity uses, it is 0.936, not 0.788. That alone halves the median error. It is a fix inside a derived quantity, not a new reading. It does raise the light-band β-step error.
2. **F2 is nearly neutral at the chosen order.** The order that would score better (both on the chain word: F1 + chain reaches a 1.64 % median) was not chosen, and should not be chosen for its score. Which word is "the" bond word is a real question for the K₂ derivation. The preregistered reason (the K₂ scale's own word) stands until that derivation names the order.
3. **F3 is the unresolved tension.** P1 (one strand pair per bond) gives an edge budget of 3 at degree 12, so s = 1/4, the same cap the cells already use. Applying it costs about 2 MeV per nucleon and leaves 2.5 MeV per nucleon of heavy shortfall, which no candidate here closes (K1/K2 on all three fixes fail). So **either** the edge share 1/2 has a derivation that does not go through P1, i.e. edges and cells have different port budgets (the conditional class `BondShareIsContactCount` is still un-instanced), **or** a much larger bulk term is missing. The scores favour the first. The owner rule says a derived route outranks a more accurate fitted one, and F3 is the P1-consistent route. **This is the question for the owner, not something to settle by score.**
4. **The cell-pair reading (K2) passes its first preregistered test, with caveats.** It has no parameter, and its cut-off is structural: pairs that share a Delaunay cell, which are nearest neighbours plus the octahedron diagonals. But (a) the reading was named after the earlier NN2 numbers; (b) it uses share 1/2 on the diagonals, inheriting the F3 tension; (c) it overbinds 17–56 by +3.6 %, which is new. On C\* + K2 the remaining errors are light underbinding (−1.9 %), mid-band overbinding (+3.6 %) and a small residual Δ_α of +0.4 MeV.
5. **Not tested here:** a K2 share derived for a diagonal (a diagonal crosses no strand pair of the octahedron's edges, so its share need not equal an edge's). A Lean class for the cell-pair reading. The mid-band overbinding. No Lean was written: no clean exact statement came out of this beyond what the conjecture audit already proves (`bulk_share_of_three_pairs`).

Nothing is wired, and no production number changes. Measured values appear only in the comparison columns.
