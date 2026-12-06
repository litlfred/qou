# Bridge contacts, part 2: a grouping rule for the alphas, and the Hecke relation on parallel contacts (issue 12284)

Date 2026-12-06. Follows [`2026-12-06-bridge-contact-singlet-reduction.md`](2026-12-06-bridge-contact-singlet-reduction.md) (PR 12288). Preregistrations `PREREGISTRATION_PACKING.md` and `PREREGISTRATION_HECKE.md` in `computations/probes/bridge_singlet_reduction/`, each committed before its run. Probes `packing_probe.py`, `hecke_probe.py`, outputs `*.out.txt`, witnesses `bridge-singlet-packing` and `bridge-hecke-collapse`. mpmath, `set_compute_dps`, corpus `coulomb_energy_mev`, production shell term, proton pin. Scope (a). Nothing wired, no Conditional row.

## Literature first (named from memory, not re-verified online)
Jones 1987 and Kassel (Hecke quotient of the braid group, Markov trace); Ocneanu trace weights; Wigner 1937 supermultiplet; Brink 1966 cluster model. Corpus: `2026-11-28-ka-b4-pauli-wigner-saturation-synthesis.md` (m disjoint K4 quartets at A = 4m, Lean `AlphaQuartetPauliWignerSaturation.lean`), `2026-12-05-bond-cluster-expansion-minimum.md`, Y-Delta work PR 12264.

## 1. Is there a corpus rule for which sites form an alpha? No.
The corpus states the NUMBER of disjoint (2p,2n) K4 quartets at A = 4m and the structure of one; it gives no rule placing FCC sites into quartets. The evaluator fills sites radially or by layer and labels no quartet. So the grouping rule below is stated here, not taken from the corpus: a maximum set of vertex-disjoint tetrahedra of the evaluator complex (all maximum sets evaluated; the lexicographically first for the table, and a greedy first-fit above A = 24).
Measured: no perfect packing exists. Maximum disjoint tetrahedra are 1, 1, 2, 3 at 8Be, 12C, 16O, 20Ne (n_t = 2, 4, 7, 12), against 2, 3, 4, 5 alphas. So the evaluator's complex cannot hold n alphas as disjoint tetrahedra; the 8Be tetrahedra overlap, and the quartet picture is not realised by the geometry.

## 2. Retest of the 3/8 factor on the packing (G)
D = B(n alpha) - n B(4He), MeV; ranges are over all maximum packings.

| | 8Be | 12C | 16O | 20Ne | table weighted error |
|---|---|---|---|---|---|
| AME | -0.09 | 7.27 | 14.44 | 19.17 | |
| S0 | 4.39 | 12.88 | 37.03 | 40.72 | 4.56 % |
| G | -0.86 | 2.25 to 4.94 | 16.36 to 16.70 | 15.44 to 16.18 | 28.74 % |

Predictions scored: 8Be equals the earlier B3, -0.86 (right); no perfect packing (right); tie spread non-zero (right, up to 2.7 MeV at 12C); table about 28 % (right, 28.74). Primary: passes at 8Be and 16O; 12C passes only for the best packing (2.25 is 5.0 off, 4.94 is 2.3 off); 20Ne passes only for the best packing (15.44 is 3.7 off, 16.18 is 3.0 off). So the primary is packing-dependent and fails as a rule. Secondary fails (28.74 against 4.56). Negative (scope a).

## 3. Braid relations beyond SU(4) (owner direction)
Hecke (sigma - q)(sigma + 1/q) = 0 gives sigma^k = a_k sigma + b_k, a_1 = 1, a_2 = h, a_{k+1} = h a_k + a_{k-1}, h = q - 1/q = 0.209. Reading: k parallel bridge contacts between two blocks (quartet or loose node) carry a_k contacts, the 1-part being the smoothed L0 term. H uses a_k alone, GH multiplies by 3/8 on edges leaving a quartet.

| | 8Be | 12C | 16O | 20Ne | table weighted error |
|---|---|---|---|---|---|
| S0 | 4.39 | 12.88 | 37.03 | 40.72 | 4.56 % |
| H | -3.13 | -2.36 to 3.33 | 15.95 to 16.43 | 10.77 to 12.90 | 28.20 % |
| GH | -3.67 | -3.47 to 1.36 | 8.58 to 8.74 | 4.19 to 5.73 | 37.62 % |

Predictions scored: 8Be overshoots below AME (right: -3.13, equal to the A0 zero-bridge -3.10); 12C..20Ne fall by more than the 3/8 rule (right); table above 4.56 % for both (right). Both fail the primary (8Be 3.0 and 3.6 MeV off) and the secondary. Yang-Baxter and far commutation are not tested as bridge rules. Yang-Baxter (R-III) relates three mutually adjacent crossings, a triangle; the triangle thread (PR 12293) gives only a local scalar for a mixed-handed Tait star (star = W x triangle, W = -q/z_D) and none for an equal-handed star, and no per-contact share for a loose node on a quartet, so Yang-Baxter is untested and not claimed to be carried by the face terms or by PR 12264. Far commutation is the additivity S0 assumes; not shown to be inert.

## 4. What it means
Across three symmetry-derived reductions (SU(4) singlet 3/8, packing, Hecke collapse) the bridge cut reproduces the 8Be sign and 12C, never 16O and 20Ne together, and always breaks the table (6 to 38 % against 4.56). The table is the discriminating test: bulk edges with share 1/2 already average the quartet structure (a nucleon has 3 of 12 neighbours in its quartet; alignment counts 3/12 and 6/12 in `2026-12-05-nucleon-su4-alignment-counts.md`), so a reduction on edges leaving a quartet double counts there. The honest reading is that a bridge-specific reduction must reduce to the production share in the bulk; none of the three does, and none is derived to. Open: a rule in which the share is a function of the block structure that equals 1/2 in the bulk and falls only for few-cluster complexes (the smooth transition of binding-gaps §6.1).

Verification: `python3 -I` on `packing_probe.py` and `hecke_probe.py` exit 0; `scripts/nonexact-compute-audit.py --check` run on the merged tree (see PR).
