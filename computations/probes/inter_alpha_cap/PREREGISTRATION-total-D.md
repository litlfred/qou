# Preregistration part 2: capped edges in the full binding D(n alpha) (written after the cap_probe edge-count result, before any energy is computed)

Known before writing (cap_probe, bond units): K0 (production cap on edges) gives alpha-defect D = -0.27, -0.32, -0.47, -0.77 bond units for 8Be, 12C, 16O, 20Ne against uncapped +6, +14, +24, +33; the cap makes the edge term nearly alpha-additive. Production S0 applies the cap to cells but NOT to edges (edge share 1/2, uncapped), so the capped-edge variant is a different rule, not production. Scope (a), nothing wired.

Rule E-cap: edges at share 1 with the production cap (cap_edges=True in he4_probe.total), cells capped as production, corpus Coulomb, production shell term. 4He then equals the share-1 value (cap inert).

Predictions (stated now). P6: D_total(E-cap) = B(n alpha) - n B(4He) is within 5 MeV of AME D (-0.09, 7.27, 14.44, 19.17) at 8Be and 12C and ends within 10 MeV at 16O, 20Ne (the 16O shell +11 MeV piece, PR 12390 P3, is not removed). P7: the 4He residual -6.3 % (1.78 MeV, share 1) is unchanged and carried through the subtraction as n x 1.78. P8: B of the nuclei themselves is within 10 % at 8Be, 12C and not worse than S0 at 16O, 20Ne.
Bar: "mechanism" only if |D_model - D_AME| < 5 MeV at 16O and 20Ne with 8Be, 12C not worsened by more than 2 MeV relative to S0 (the thread bar), no parameter fitted. Otherwise negative.
