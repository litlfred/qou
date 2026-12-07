# Preregistration addendum: edge rules on the one-density Coulomb base (written before any run)

Lead from thread "Resolve the three-radii units issue" (PR 12687, audit `2026-12-07-one-density-three-radii.md`): when Coulomb reads the one nuclear density (site sum, V5), production binding goes 6.1 → 16.2 % mean, and the whole change is the Coulomb term; production's 6.1 % leans on an undersized Coulomb. Scope (a), diagnostic, nothing wired.

Test: replace `coulomb_energy_mev` by `coulomb_site_sum` (from `computations/probes/one_density_three_radii/one_density_probe.py`) and keep the production shell term (the Coulomb-only diagnostic of that audit), for the edge rules S0, L1, TB, TF, TF-M, TB-M. Scores as PR 12667 (mean, weighted, bands, signed mean, residual projection).

No pass bar (diagnostic ranking only). Predictions (written now): (i) S0 lands near 16 % mean, reproducing the audit's V5 Coulomb-only number. (ii) The ranking reverses: rules that over-bind on the production base (TB, TB-M) score best on the one-density base, because the stronger Coulomb removes about 0.4·E_C. (iii) No rule reaches the production-base TF weighted 2.12 %; the best is above 4 % weighted, so the edge rules cannot absorb the Coulomb change, and the strong deficit on the one-density base is larger than any edge-class rule supplies.
