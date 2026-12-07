# Preregistration addendum: the one-density + octahedral Conditional row (written before any run)

Owner card 2026-12-07 06:46:55Z ("Both, as Conditional rows", card in thread "Resolve the three-radii units issue"): production stays on the q₀² Coulomb; the octahedral term gets its own Conditional row on the one-density base, beside `binding_one_density`.

Row definition (fixed now, no parameter): the V5 one-density row of `one_density_probe.py` (production strong part from the mass table, site-sum Coulomb, shell term at c_fcc), plus the octahedral term OV-any of PR 12741: every complete octahedron of the FCC complex carries b·ρ_q1⁴ times the sixth root of its six vertex caps (3 ports). OV-any is isospin-blind, so it does not depend on which sites are labelled protons (the PR 12725 artefact). Edges stay on the production share (not TF), so the row isolates the octahedral term on the existing one-density row.

Scored as the existing row: mean and median |ΔB|/B over the same 2542 nuclides, signed mean by band, plus weighted error.

Prediction (written now): mean drops from the V5 row's 16.2 % to between 4 % and 8 % (PR 12741 found 5.0 % mean with TF edges and production shell; production edges bind less than TF, by about 10 to 40 MeV in heavy nuclei, and the fcc shell differs).
