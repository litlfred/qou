# Preregistration 3: braid (Hecke) relation on parallel bridge contacts (written before any run)

Issue 12284. Owner direction 2026-12-06: "Not just SU(4) but all the braid relations act". Scope (a), mpmath, `set_compute_dps`, corpus `coulomb_energy_mev`, production shell term, base share 1/2, proton pin q.

## Which braid relations, and what is tested
- Hecke quadratic relation (sigma - q)(sigma + 1/q) = 0, i.e. sigma^2 = h sigma + 1, h = q - 1/q (AGENTS.md §Hecke-skein; corpus). TESTED here.
- Reading: k parallel crossings between the same two blocks are sigma^k in a two-strand block. By the Hecke relation sigma^k = a_k sigma + b_k with a_1 = 1, a_2 = h, a_{k+1} = h a_k + a_{k-1}. The coefficient of sigma is the part that is a contact; the coefficient of 1 is the smoothed (L0) part and carries no contact. So k parallel contacts between two blocks carry a_k contacts' worth, not k.
- Yang-Baxter (sigma_i sigma_{i+1} sigma_i = sigma_{i+1} sigma_i sigma_{i+1}) relates three mutually adjacent crossings, i.e. a triangle; its contact content is already in the face terms of the evaluator and in the Y-Delta work (PR 12264), so it is NOT tested here as a bridge rule. Far commutation (|i-j| > 1) says crossings on disjoint strand pairs do not interact, which is the S0 additivity already assumed. Both are named so the scope is explicit; not shown to be inert.

## Blocks and groups (rule, no energy used)
Blocks: the quartets of a maximum disjoint-tetrahedron packing (PREREGISTRATION_PACKING.md; all maximum packings evaluated for 8Be..20Ne, the lexicographically first for the table), plus every unclustered node as its own block. A contact group = all edges between one unordered pair of distinct blocks; k = its size. Edges inside one quartet are untouched.

## Variants
- H: group total share = (1/2) a_k (equal split over the k edges), no 3/8.
- GH: group total share = (1/2) (3/8 if either block is a quartet) a_k.
Both applied only where the complex has at least one tetrahedron.

## Predictions (written now)
a_2 = h = 0.2 (about), a_3 = h^2 + 1 = 1.04, a_4 = h^3 + 2h = 0.43: a group of two parallel bridges keeps about 10 % per edge. Expect: 8Be overshoots below AME in H and GH (several 8Be bridge groups have k = 2); 12C..20Ne move down by more than the 3/8 rule alone; table weighted error above 4.56 % for both. The expected outcome is failure; a pass would need a_k to be the right collapse for edges that are not literally parallel crossings of one strand pair, which is not argued.
Criteria: as before (primary 8Be within 1.5 MeV, 12C, 16O, 20Ne within max(3 MeV, 25 %), for every maximum packing; secondary weighted error <= 4.56 %).
