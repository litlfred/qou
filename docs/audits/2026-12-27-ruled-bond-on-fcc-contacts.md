# The ruled nucleon bond on FCC contacts: counts, spin, motion and cell terms (2026-12-27)

**Scope:** this note and the probe folder [`computations/probes/nucleon_bond_on_fcc/`](../../computations/probes/nucleon_bond_on_fcc/README.md). No paper text, Lean, number or scorecard row changes. **Issue:** #20772. Follows [`2026-12-27-bond-moves-proton.md`](2026-12-27-bond-moves-proton.md) and [`2026-12-27-fcc-covering-of-brings-surface.md`](2026-12-27-fcc-covering-of-brings-surface.md).

No measured value enters a run. Measured facts about nuclei are named only for comparison, after the runs.

Status words: **by hand** = short argument here; **computed** = script in the probe folder; **choice** = put in by us, not derived and not ruled.

## Setting

The ruled bond between two nucleons is e = q - σ (ruling of 2026-12-07). At q = 1 it is 1 minus the exchange of the two isospins, twice the projector on isospin 0. Assumed throughout, not derived: the bond lowers the energy, only touching pairs count, one nucleon per FCC site, and no Coulomb energy. For moving nucleons, K is the strength of hopping to a touching site (12K on the diagonal, also next to an occupied site) and V the pull on a bonded pair. K and V stay free; results are functions of V/K.

## Verdict

1. With the ruled bond, neutrons alone never bind, at any number (by hand).
2. The bond saturates: for equal numbers of protons and neutrons in the bulk the sum of e lies between 4 and 6 per nucleon (by hand).
3. Isospin alone on fixed sites does not always favour the lowest isospin, and its odd-even pattern is irregular. This is the known behaviour of the Heisenberg antiferromagnet on a lattice with triangles (computed on all 312 connected contact graphs with 2 to 7 nucleons).
4. A second, weaker pull on isospin 1, spin 0 (**choice**) makes the odd-even pattern regular up to 10 nucleons on fixed sites. It also makes large blocks of neutrons bind.
5. Triangle and tetrahedron terms at today's code strengths (**choice**) bind four nucleons far too strongly against the deuteron, and bind a fifth.
6. So the ruled bond has the right zero on neutrons, and too little binding for four nucleons. A derived strength for something beyond pairs is missing.

## 1. One triangle and one tetrahedron

Let a contact act as R(u) = 1 + u e. For any q, R₁R₂R₁ - R₂R₁R₂ = u(1 + [2]u + u²)(e₁ - e₂) (by hand from e² = [2]e and e₁e₂e₁ = e₁; checked exactly at four q). So a triangle of **equal** contacts does not depend on the order only for u = 0, -q, -1/q, and the last two are the crossing itself. Unequal contacts can be independent of the order.

`tetrahedron_nonabelian_bianchi_stokes` holds for every choice of invertible edge transports, so it fixes neither u nor V.

The sum of e over a tetrahedron is half the sum over its four triangles, so the bond itself has no separate triangle or tetrahedron energy. With isospin alone, a triangle term that treats the three nucleons alike and is even under time reversal is the pair bond counted again (by hand).

## 2. Limits on V/K

| | Ruled bond, spin 1 | plus isospin 1, spin 0 at r = 0.736 | isospin 1 at r = 2/3, any spin |
|---|---|---|---|
| Deuteron binds above | 7.80 | 7.80 | 7.80 |
| Two neutrons bind above | never | 10.60 | 11.70 |
| A large block of neutrons binds above | never | at most 8.15 | at most 3 |

The pair limits are exact on the infinite lattice, from its Green's function at the origin. The block limits are upper bounds by hand: 12K - 2rV per neutron for spins alternating by layer, 12K - 6rV if every contact pulls. The ratio 0.736 comes from today's edge weights ([`2026-12-27-spin-isospin-pair-ratio.md`](2026-12-27-spin-isospin-pair-ratio.md)). The ratio 2/3 is from a separate derivation in the same project, not in this note.

## 3. Four and five moving nucleons (computed, small boxes, not extrapolated)

- **Ruled bond, spin 1.** Whether four bind against two deuterons is not resolved in boxes up to 216 sites at V/K = 8 to 14. At V/K = 20 and above, the largest spin wins, which contradicts a prediction.
- **Second channel at r = 0.736.** Four lie well below two pairs at V/K = 8 and 9. A fifth does not join: E₅ - E₄ at V/K = 9 is +4.81, +2.40, +2.17 K in boxes of 64, 80 and 100 sites.
- **Isospin 1 at r = 2/3, any spin.** The fifth joins: -0.35 and -1.56 K at 64 and 80 sites, V/K = 9.
- **Ruled bond with today's triangle and tetrahedron ratios.** At V/K = 12 four have about 45 times the binding of the deuteron. The fifth joins by 5.3 K at V/K = 8 (64 sites).

## Predictions that failed

Written before the runs; the full list with scores is in the three results files.

- The lowest isospin wins, in the code's order of sites: failed at 6 nucleons.
- Regular odd-even pattern with isospin alone: failed.
- Spin 0 below spin 2 for four nucleons at every V/K: failed from about 20.
- With today's cell strengths a fifth nucleon stays out: failed.
- Undecided: whether four bind with the ruled bond where the deuteron is just bound. Not supported: that three bind at V/K = 8 with the triangle term.

The first version of the five-nucleon program was wrong for r different from 1. Its output is kept in the folder, marked, and is not used.

## Literature

Lieb and Mattis (1962) on the total spin of antiferromagnets on two-coloured graphs; Jones on the Temperley-Lieb solutions of the Yang-Baxter equation; Wigner (1937) on spin-isospin symmetry. Cited from memory, not read here. In the corpus: `prop:spin-isospin-edge-channel-split` and `BaxterisedChain.lean`.

## Open

1. What adds binding for four nucleons and is zero on neutrons, with a derived strength.
2. The values of V and K, and the rule for spin.
3. Larger boxes for four and five nucleons.
