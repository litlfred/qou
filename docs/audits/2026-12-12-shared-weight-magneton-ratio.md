# Shared weight for g_A, V_ud and mu_p/mu_n: the flavour-magneton route (ACCURACY §5.1 row 5)

Thread "Derive shared weight for g_A, V_ud, moments"; owner pick 2026-12-12: magneton ratio, then docs row.

## Literature first
- Dashen–Jenkins–Manohar, hep-ph/9405431: spin-flavour relations hold to 1/N_c^2, about 11% at N_c = 3. The 5.22% G gap between the magnetic and axial rows is inside that band, so the literature does not require one exact G.
- Brodsky–Schlumpf hep-ph/9402214 and Gresnigt–Gillard arXiv:1703.08499 (already cited in the weak-couplings audit): the constituent-model ratio is exact only for equal u and d magnetons.
- Corpus: `NucleonTwoSectorState.lean` (PR #12975) proves any two-sector spin-up state gives both channels one G; `magneton_ratio_closes_iff` names the second weight.

## Setup (comparison inputs, none enters a proof)
Constituent moments with flavour magnetons mu_u, mu_d on a state with sector weights P_a = 1 - P_b. The ratio r = mu_p/mu_n is met iff rho = mu_d/mu_u = (2P_a + rP_a - rP_b)/(P_a - P_b + 2rP_a). Since mu_f = e_f/(2 m_f), rho = (e_d/e_u)(m_u/m_d) = -(1/2)(m_u/m_d) when charges are the quantised 2/3 and -1/3.

## Measurement (python3, q0 = 1.1099785827513808, comparison values CODATA 2022 r = -1.4598980; g_A in {1.2630 FLAG, 1.2754 PDG})
| state weight P_b | rho needed | m_u/m_d needed |
|---|---|---|
| 1/3 (classical 5/3) | -0.52486 | 1.0497 |
| 1/[3]_q0 (model G) | -0.52071 | 1.0414 |
| matched to g_A FLAG | -0.52241 | 1.0448 |
| matched to g_A PDG | -0.51885 | 1.0377 |

## Result (scope (a), not a structural exclusion)
Closing mu_p/mu_n with flavour-diagonal magnetons on any state in the g_A-compatible band needs m_u/m_d between 1.038 and 1.050, that is the up quark heavier than the down. The corpus ordering is the opposite (neutron heavier than proton, Delta m_np > 0), so a magneton ratio built from constituent masses does not supply the second weight with the right sign. The quantised charges leave no q-deformation of e_d/e_u to absorb it. This does not exclude an anomalous or exchange-current contribution to the quark moments (the kappa route, left free in earlier tests), and no Lean class is added: there is no candidate to formalise, and a Conditional row needs one.

## Not done
No derived mu_d/mu_u exists in the corpus; the magneton is still underived. Closing it needs a derivation of the constituent magneton itself.

## Addendum: the kappa (exchange-current) backup, read from PR #11004
The route was already run (preregistration I, `computations/probes/magnetic_moment_definition/`, 50-digit probe, 6/6 checks). Results, quoted not re-run here:
- The second-order BCH term (kappa = 1/2 of one crossing) gives Re<E_L> = -26.1 at q0, about 297 times off the shift of 0.08805 that closing mu_p/mu_n needs, and it is nonzero at q = 1 (-26.32), where classical SU(6) has none. Scope (a) negative.
- The all-orders conjugation shift of the vector current by one chiral crossing, branch-free, is 0.11739 (the same as kappa = 1 times <E>). It overshoots the needed 0.08805 by 33% and leaves mu_p/mu_n at -0.43%. The axial row is untouched only by premise (the vector current is conserved, the axial is not); that premise is not a theorem here.
- The needed kappa is 0.750093 and is not derived; the g_A tolerance makes 3/4 non-special.
So the backup yields one Reading (kappa = 1, premise: only the vector current is conjugated), not a derivation of the missing weight. A Conditional row would need a Lean class stating that premise; none exists, and I have not added one without your call.

## Addendum 2: the second weight is the isoscalar spin sum (preregistered reduction, owner "go" 2026-12-12)
Write the constituent moment as mu ∝ (S/6) + (1/2) G tau_3 with S = <sum sigma_z> and G the axial element (charge Q = 1/6 + tau_3/2). At S = 1, G = 5/3 this gives mu_p/mu_n = -3/2. Solving for the measured ratio -1.459898 (comparison only): S = 0.935 (G = 5/3), 0.941 (G from FLAG g_A), 0.946 (model G = 3 - 4/[3]), 0.950 (G from PDG g_A). So the second weight is equivalent to an isoscalar spin sum, or isoscalar magneton, 5 to 6.5% below its charge-proportional value.

Lemma (scope (b), proof sketch, not Lean-checked): J_z is primitive in the U_q(sl_2) coproduct, so sum sigma_z = 2 J_z = 1 exactly on every J_z = 1/2 state, for any q-Clebsch-Gordan coefficients. A deformed spin sum inside the quantum-group state cannot supply S < 1.

Literature (from memory, not re-fetched): in the large-N_c expansion the isoscalar and isovector moment operators carry independent coefficients at order 1/N_c^2 (Dashen-Jenkins-Manohar; Jenkins-Manohar), so no relation to g_A is predicted. The corpus has no derived quark magneton, so the isoscalar coefficient is the open object. No Lean class and no row: owner declined the vector-only conjugation class and nothing else is formalisable here.
