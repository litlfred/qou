# Preregistration: splitting a nucleon's bonds by the graph's own weights (bean qou-6ldx)

Written and committed before `probe.py` exists. Owner, 2026-12-27 14:14Z: *"We should not
just be averaging. There are weights for the graph and such."* and *"And also q-strand
counting...."*.

## Question
PRs 20743 and 20770 weighted bond placements uniformly, or by temperature alone. Neither
gave the even split of a nucleon's total among its bonds. What split do the graph's own
weights give, and with q-counted strands?

## Weights (read from production, not chosen)
- Production's edge term in `binding_block_multiplicative.predict_binding` is
  λ_e = s_e · d_kind.
- s_e = 1 for a lone edge, and z·q^(−n_cells/2) otherwise. n_cells is the number of
  tetrahedra and octahedra containing the edge, and z = q³/(q²+1).
- d_kind = F(1) − F(V_kind), with V_pp = V_nn = μ₊ and V_pn = μ₋, and
  canonical_sign=True.
- All of this is evaluated at the proton q₀ and rationalised to 40 significant digits.

## q-strand counting
Strands are counted with symmetric q-integers [k]_q at q₀. There are two readings:
- **Q2:** each occupied bond, which carries one strand pair, counts [2]_q.
- **Qk:** a nucleon carrying k strand pairs counts [k]_q! (the q-count of orderings of
  its pairs; at q = 1 this is k!).

## Variants
Each variant weights a placement by the product of its factors:
- **W:** Π λ_e
- **WQ2:** Π λ_e·[2]_q
- **WQk:** Π λ_e · Π_v [k_v]_q!
- **Q2:** Π [2]_q
- **Qk:** Π_v [k_v]_q!

For each variant the probe reports the per-bond occupation in this weighted mixture, the
mean pairs per nucleon, and the largest per-nucleon spread. It also reports the
additive ground state under W (largest Σ λ_e, at most three bonds per nucleon) and
whether it saturates. Nuclei: ⁸Be, ¹²C, ¹⁶O.

## Predictions
- **G1.** No variant gives the even split (spread 0) in ¹²C or ¹⁶O.
- **G2.** The additive ground state under W saturates in ¹⁶O and does not saturate in ⁸Be
  or ¹²C. This follows PR 20748: production's pn/like ratio is 3.31.
- **G3.** In variant W the mean number of pairs per nucleon is below 2, because most
  λ_e < 1, so the mixture is far from saturation.
- **G4.** Qk puts more weight on full nucleons than Q2 does, giving a higher mean pairs
  per nucleon in every nucleus.

A failed prediction is reported as failed. Scope (a). Nothing wired.
