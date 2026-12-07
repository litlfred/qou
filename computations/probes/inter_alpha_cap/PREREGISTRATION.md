# Preregistration: can a vertex-saturation cap (Wigner) turn model edges into an alpha-contact count?

Committed before any capped-edge number is computed. Owner go-ahead 2026-12-06 ("A: Wigner-cap derivation"). Scope (a), nothing wired, AME only at the comparison boundary.

## Literature (first)
Wigner 1937 supermultiplet saturation (a nucleon saturates against the 3 partners of its spin-isospin quartet); Hafstad-Teller 1938 (binding of 4n nuclei = alphas + constant energy per alpha-alpha contact; contacts 1, 3, 6 for 8Be, 12C, 16O); Cook and Dallacasa 1987 (FCC lattice nearest-neighbour bonds); Brink / Bloch-Brink-Margenau (inter-alpha force weak because the alpha is an SU(4) singlet). Held: PR 11840 route 1 and its quartet-junction audit (the junction trace gives the cap and the contact incompatible weights, 0.97 vs 0.25 b_pair), PR 12390 (16O/20Ne excess is inter-alpha edge weight; 21 and 30 inter-quartet edges vs 6 and 8 AME contacts), PR 12335 (cap is inert at A=4: all K4 degrees are 3), PR 12394 (junction-word traces carry no stable contact weight). Corpus cap: edge weight = sqrt(min(1,3/deg_u) min(1,3/deg_v)), CAP_PORTS = 3 (`tetrahedral_3d_simplicial_binding.py`).

## Structural point
PR 12390 P5: the model complexes contain at most 1, 1, 2, 3 vertex-disjoint tetrahedra at A = 8, 12, 16, 20 (need 2, 3, 4, 5), so "inter-quartet edge" is not defined inside the model without an assumed partition. This test therefore uses no partition: only the cap rule's own vertex degrees.

## Candidates, fixed now (edge weight w(u,v), bond units, all N=Z, species ignored)
- K0 production: sqrt(min(1,3/d_u) min(1,3/d_v)).
- K1 min-form: min(1, 3/d_u, 3/d_v).
- K2 uncapped: 1.
- K3 hard vertex budget: iterative scaling of K2 weights so that each vertex's incident weights sum to at most 3 (Sinkhorn-type, symmetric, fixed point reported; stop if not reached in 500 sweeps).

## Quantity
E_K(A) = sum of edge weights. Bond-unit alpha defect D_K(n) = E_K(4n) - n E_K(4). Contacts c(8Be, 12C, 16O, 20Ne) = 1, 3, 6, 8 (and 9 for 20Ne reported separately; the count is not settled). Ratio r_K(A) = D_K / c.

## Predictions
P1. For every candidate r_K varies by more than 20 % across the four nuclei (the model complex is not an alpha packing; the cap sees degrees, not alphas).
P2. K2 gives r_K around 3.5 times the AME-implied contact (the production surplus recorded in PR 12390).
P3. No candidate gives r_K flat within 10 % across 8Be to 20Ne.
P4. The 3 ports of the cap equal the 3 partners of a quartet, so K0 and K3 give D_K = 0 for a bulk-saturated tiling only; at these light sizes the cap is inactive (degrees mostly at most 3 to 6) and K0 differs from K2 by under 25 %.

## Bar
Positive only if some candidate gives r_K flat within 10 % across the four nuclei AND r_K times b_pair-per-bond is within 20 % of the AME contact energy (2.4 MeV per contact) with no parameter set from AME, AND a derivation (not the number) says why the cap is the alpha-contact weight. Otherwise negative, scope (a). Any r_K near-miss is reported, not claimed.
