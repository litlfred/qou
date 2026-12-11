# Preregistration: where the 16O and 20Ne alpha-multiple excess comes from (issue to be opened with the PR)

Committed before any per-term number was computed. Known before writing: D(n alpha) = B(n alpha) - n B(4He) at the two baselines (S0 production; LE = uncapped z_D^(n_t/n_e) edge share + Pauli ladder, eps_F production), from PR 12308: LE gives 5.74 / 15.44 / 41.14 / 44.18 against AME -0.09 / 7.27 / 14.44 / 19.17 MeV. 4He is under-bound by 28.7 % under S0 (known from PR 12225). Scope (a). Nothing wired. mpmath, `set_compute_dps`, corpus `coulomb_energy_mev`, proton pin.

Exact identity tested: D_model - D_AME = err(n alpha) - n * err(4He), err = B_model - B_AME.

## Predictions (stated before the run)
- P1 (carrier). n * |err(4He)| is at least 50 % of the excess D_model - D_AME at both 16O and 20Ne, at both baselines. If it is, the 20+ MeV excess is mostly the A = 4 under-binding seen through the subtraction, not inter-alpha over-binding.
- P2 (strong terms). Of the strong-term differences D_t = X(n alpha) - n X(4He), the cell terms (triangle, tetrahedron, hinge) together exceed the edge term at 16O and 20Ne under S0, because cell counts per alpha grow faster than edge counts.
- P3 (shell). Zeroing the shell term changes D(16O) and D(20Ne) by less than 3 MeV.
- P4 (Coulomb). The multiplier on the Coulomb difference D_C needed to remove the excess alone exceeds 1.5 at 16O and 20Ne (outside the +4 to +7 % cluster-shape range of PR 11214), so Coulomb and symmetry placement of the four alphas cannot carry it.
- P5 (cluster structure). The model complexes for A = 16 and 20 do not contain k vertex-disjoint tetrahedra (max disjoint tets < k), so the model nucleus is not an alpha packing; inter-alpha contacts cannot be counted from it without an assumed partition.

## Bars
- Verdict "explained" for the thread only if one stated mechanism brings |D_model - D_AME| below 5 MeV at 16O and 20Ne with 8Be and 12C not worsened by more than 2 MeV, with no parameter fitted to AME. Otherwise negative (scope a).
- Hafstad-Teller reading checked from AME only (diagnostic, not a model): D_AME / (contacts of the tetrahedral packing 1, 3, 6, 8) per contact.
