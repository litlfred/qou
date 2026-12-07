# Preregistration addendum: the one-density + octahedral row with TF edges (written before any run)

Owner card 2026-12-07 07:13:23Z ("Add TF as a second row", on "Switch the one-density + octahedral row's edges to the TF rule?"): keep the production-edge row (`binding_one_density_octahedral`, PREREGISTRATION-row.md) and add a sibling Conditional row whose edges follow the TF rule.

Row definition (fixed now, no parameter): identical to PREREGISTRATION-row.md except the strong edge part. Each edge's share is the TF rule of `edge_link_closure_probe.py`, s = z_D^(1−φ)·(1/2)^φ, where φ is the closed-dihedral fraction of the edge's link. Built as the mass-table strong part plus strong(TF) − strong(S0), where S0 (share 1/2) reproduces the mass-table strong part (checked to 1e-6 MeV on ¹⁶O, ⁵⁶Fe, ²⁰⁸Pb). Then the octahedral term OV-any (b·ρ⁴ times the sixth root of the vertex caps), the site-sum Coulomb and the shell term at c_fcc, exactly as in the production-edge row. Conditional on EdgeShareLogAffineInClosure (QOU/Nuclear/EdgeLinkClosureShare.lean), OctahedralCellTerm, and the one-density classes. No instance of any of them; production is unchanged.

Scored as the sibling row: mean, median and weighted |ΔB|/B over the same 2542 nuclides, signed mean by band.

Prediction (written now): mean between 3 % and 6 %, below the production-edge row's 7.90 %. TF binds more than the production share, by about 5 to 56 MeV from ¹⁶O to ²⁰⁸Pb, and the production-edge row underbinds every band from A ≥ 21 (−4.8 %, −7.3 %, −7.6 %). The light band (+3.4 %) should get worse.
