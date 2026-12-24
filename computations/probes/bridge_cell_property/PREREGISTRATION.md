# Preregistration: bridge share from a cell property (written before any run of bridge_cell_property_probe.py)

Thread "Derive bridge share rule from cells". Scope (a), probe only, nothing wired. mpmath at `set_compute_dps`, corpus `coulomb_energy_mev`, production shell term, proton pin, base share 1/2 = z_D(q=1).

## Literature first
Held library (grep of `library/*/sections` for alpha cluster, cluster model, orthogonality condition, Pauli blocking): no nuclear cluster-model paper is held (hits are unrelated graph-Laplacian and topology texts). Brink 1966 / Saito orthogonality-condition model (Pauli blocking between alphas reduces their overlap attraction) is therefore named from memory, not verified. Corpus: facet capacitor (`2026-12-05-facet-capacitor-model.md`), Markov step per cell (PR 12242), lone edge z_D (PR 12185), PRs 12306/12308/12288/12297 (all negative), 4He thread PR 12335 (1/2 hides 6.352 of 12.704 MeV at 4He), 16O/20Ne thread PR 12347 (err(n alpha) - n err(4He) identity; 4He under-binding is 80-106 % of the 16O/20Ne excess).

## Cell properties (per edge e=(u,v))
t_e = tetrahedra containing e; t_w = tetrahedra containing vertex w. Property P: an edge with t_e = 0 whose BOTH endpoints are in exactly one tetrahedron (t_u = t_v = 1) joins two isolated cells (an alpha-type bridge); a surface edge of a heavy nucleus has t_w >> 1.

## Candidates (each one trial; shares multiply z_D = q^3/(q^2+1), 0.6127 at the proton pin)
- S0 production 1/2.   - L: t_e = 0 -> z_D (PR 12306 baseline).
- L1: t_e <= 1 -> z_D, else 1/2 (lone edge and in-one-cell edge both one Markov step).
- R4b: t_e = 0 and t_u = t_v = 1 -> z_D^2 (a step in each of the two faced cells, 0.375); other t_e = 0 -> z_D; t_e >= 1 -> 1/2.
- R4: R4b plus t_e = 1 -> z_D (in-one-cell edges one step).
Each equals 1/2 in the bulk (t_e >= 2). Not tuned to the counts: the exponents 1 and 2 are the number of cells faced.

## Bar (all must hold; the added 4He rule of the coordinator threads included)
B1 bulk share 1/2 (by construction, check on A=208 median edge). B2 separation: bridges (t_e=0, t_u=t_v=1) get a share < 1/2 while surface edges (t_e=0, other) get > 1/2; report counts per class. B3 scored with 4He and alpha multiples together: |err(4He)| <= 28.7 % (no worse than S0) AND D = B(n alpha) - n B(4He) within max(3 MeV, 25 %) of AME for 8Be, 12C, 16O, 20Ne; also report err(n alpha) itself and err(n alpha) - n err(4He) (identity). B4 2548-nucleus weighted error <= 4.56 %. Supported only if B1-B4 all hold.

## Predictions (written now)
(i) Class counts: in the evaluator complex at A=8..20 several bridges have t_w >= 2 (overlapping tetrahedra, PR 12297: no perfect packing), so R4b's class may be nearly empty and R4b ~ L. (ii) R4b leaves 8Be near L's +6.1 MeV (fails B3 at 8Be). (iii) L1/R4 raise 4He (err about -20 %) and raise the table error vs L at heavy A little (t_e = 1 edges are rare in bulk). (iv) 16O and 20Ne stay > 10 MeV over AME: a bridge share cannot fix them because the flat fit is negative (PR 12308). Expected verdict: negative on B3.
