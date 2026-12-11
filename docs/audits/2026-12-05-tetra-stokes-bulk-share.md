# Why a bulk edge share is z_D, and what the walk cannot say about light nuclei (2026-12-05)

Issue 12112. Preregistration committed first: `computations/probes/tetra_stokes_bulk_share/PREREGISTRATION.md`. No new compute; uses the exact s(t) values of `computations/probes/tetra_stokes_edge_t/probe.out.txt`. No Coulomb column or AME value is used here; downstream comparisons must label corpus `coulomb_energy_mev` versus lattice `coul`.

## Derivation (scope b for the lone edge)
In the ordered product, an edge is a one-crossing letter. The Ocneanu trace at z_D has the Markov property tr_M(x sigma_n) = z_D tr_M(x) for x in H_n, so a lone edge carries exactly z_D = q^3/(q^2+1) = 0.6126880371 (and z_D - (q - 1/q) for the inverse letter). This answers "why share = Markov weight": it is the trace's own normalisation of one appended crossing, not a fitted or contact-count quantity. It does not use the number of contacts at all.

## What other cells do (scope a, t <= 2 only)
Closing loops perturb this by 0.2% to 1.0% for the positive letter (window 0.6064 to 0.6127) and about 1% to 4% for the inverse letter. The walk never exceeds z_D for the positive letter.

## Against the preregistered predictions
* P1 held: C1 (z_D) is the upper end of the walk window; C2 (5/8 = 0.625) is 2.0% above z_D and outside the window, so the walk does not support 5/8 as a bulk identity. C3 and C4 depend on counts the walk does not fix and are not tested.
* P2 held: no letter or position tested gives a share above z_D, so the walk produces no 0.98 share for 2H. Whatever makes light-nucleus edges carry more than z_D is not in the ruled-trace ratio. The production port cap (`2026-12-05-port-cap-is-the-valence-budget.md`) is the only corpus mechanism giving shares near 1 for few-body nuclei, and it is a valence budget, not a trace weight.

## Limits
t is at most 2 (t = 4 not exact-feasible here), one letter family, one closing word, a trace ratio and not a binding energy. The bulk limit t to infinity is not computed; "bulk = z_D" here means "the t = 0 value, to which the t = 1, 2 values are within 1%".
