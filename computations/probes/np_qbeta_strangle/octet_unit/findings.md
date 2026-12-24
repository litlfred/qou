# Octet test of the n − p flavour cell (issue #11257)

Probe `octet_unit_probe.py` (mpmath 70 dps, proton pin, convention-D tower E₀), 15/15 checks; preregistration written first. Lattice and measured values are comparison columns only.

**Result (scope a): the flavour cell fails as a strong unit on the baryon octet**, at ×1 and ×2, in absolute value and in the scale-free ratios. The Σ:N:Ξ = [2]_q:1:1 ratio is Selected, not derived.

## Derived vs chosen
- Derived (Lean, `StrangeStrandOctet.jimbo_submatrix_orderEmbedding`): sl₃ Jimbo braiding on two flavours is the sl₂ braiding.
- Derived (exact computation, corpus `computations/flavour_strange_strand/octet_isospin_probe.py`, not Lean): octet weight spaces carry the sl₂ nucleon matrices; tr V³ is equal within each pair and across N, Σ, Ξ, so a plain trace splits nothing.
- Selected: [2]_q:1:1 needs two unforced choices, the linear Cartan difference K_lo − K_hi and the weight q^{H₁} rather than q^{2ρ} (q^{2ρ} gives 1.470:1:0.535).
- The cell 2E₀ ln q₀ = 0.882197 MeV is logarithmic and gives flip counts 2:1:1 exactly, not [2]_q (they differ by 0.55 %).
- ×2 two-body: counting identity Derived (`TwoBodyIsovectorCount.sum_pairs_lt`); the two-body reading is a Reading. All octet baryons have 3 strands, so ×2 cannot change any ratio.

## Scale-free ratios (independent of E₀ and the count)
| reading | Σ/N | Ξ/N |
|---|---:|---:|
| A cell per flip (log Cartan) | 2 | 1 |
| B linear Cartan, [2]_q | 2.01090 | 1 |
| C q^{2ρ} | 1.47044 | 0.53470 |
| D charge-weighted Jucys–Murphy | 1.84987 | 0.84987 |
| lattice QCDSF 2016 (Dashen) | 2.584(264) | 1.590(166) |
| BMW 2015 (Σ scheme) | 3.206 | — |

Ξ/N decides it: A and B are 3.56σ low. Coleman–Glashow holds for lattice and measured totals and for readings A and D, so Ξ/N is the one free number. All four readings fail the preregistered rule.

## Absolute values (×2)
Σ⁻−Σ⁺ 3.53 MeV vs 8.08 (BMW, all strong) / 9.07(47) (QCDSF 2016); Ξ⁻−Ξ⁰ 1.76 vs 5.58(31). Cells needed per flip (QCDSF 2016): N 3.98, Σ 5.14, Ξ 6.33, so no single per-flip unit fits.

## Narrow scope (b)
1. No uniform pair-count multiplier repairs a ratio (factor n − 1 is the same for all octet baryons; Lean `sum_pairs_lt`).
2. Any functional f(K)·tr(w) with the isospin Cartan q^{H₁} gives Ξ/N = 1 exactly (exact computation, not Lean). Lattice 1.59(17) is 3.6σ away.

What is missing: an operator that sees which strand carries s (a positive α₂ in the lattice sign convention; reading D has +0.056, lattice needs −0.14 in the probe's convention).

## Sign
Corpus (2026-11-21 strange-strand audit): the Cartan term makes the I₃-low member lighter; literature makes n, Σ⁻, Ξ⁻ heavier. Mass-sign convention not established independently; reported, not tested.
