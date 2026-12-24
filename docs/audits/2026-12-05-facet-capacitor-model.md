# Facet as capacitor: one capacitance, transfer and attraction (issue 12162)

**Date:** 2026-12-05 · Preregistrations [`PREREGISTRATION.md`](../../computations/probes/facet_capacitor/PREREGISTRATION.md) and [`PREREGISTRATION_FORCE.md`](../../computations/probes/facet_capacitor/PREREGISTRATION_FORCE.md) (both committed before the run) · probe `facet_capacitor_probe.py`, output `probe.out.txt` · mpmath 50 dps, 0 fitted parameters, no empirical input · Scope (a)/(b). Nothing wired; no Lean class, so nothing may be wired from this.

## Literature first (named from memory, not re-verified online this session)
Discrete exterior calculus (Hirani 2003; Desbrun–Kanso–Tong 2005): in DEC electromagnetics the facet (2-form) star is the *ratio* dual-edge length / face area, weighted by the inverse material constant (checked in arXiv 1704.05145 §2.1 Eq. 41–42, where it carries μ⁻¹), and the edge (1-form) star is dual-face area / edge length times ε (same paper, Eq. 40/42). So the facet capacitance C = εA/ℓ is the **inverse** of the DEC facet star ℓ/A with ε⁻¹, not the star itself; this audit's earlier wording ('Hodge star on facets = area/dual-edge length') had it inverted and is corrected here. Bossavit (Whitney forms). Smythe (wedge capacitor C = εL ln(r₂/r₁)/θ). Nathanson 1967 (electrostatic pull-in at gap/3). Klein–Randić 1993 (effective resistance). The model is therefore the standard DEC electrostatics on the tet–oct honeycomb, nothing new in the mathematics.

## Results
| id | claim | outcome |
|---|---|---|
| G1 | tet–oct facet C = εa/√2, tet–tet mirror facet C = 3εa/(2√2), ratio exactly 2/3 | held (b) |
| G2/D2 | gap δ cancels in capacitance ratios; for the folded regular tetrahedron (θ = arccos 1/3) the wedge capacitance is C_w = (εa/θ)[ln(θh/δ) − 1 + δ/θh], checked against quadrature to 12 digits | held; **the fold fixes area and angle but not the gap**: C_w(10⁻³⁵)/C_w(10⁻²⁰) = 1.77 |
| D1 | one formula: at fixed potential |F| = U/g with U = CV²/2 (attractive; the battery does the other half of the work, so the sign is that of the co-energy, not of −dU/dg as the preregistration wrote), at fixed charge F = Q²/2εA independent of g and U = Fg linear (string-tension-like) | held (b) |
| E1 | capacitor energy is even under reversal of the transfer | held (b) |
| S1 | clamped potential gives share 1 for every number t of facets on an edge, clamped charge gives 1/t; R4 = min(1, 2/t) has the same shape as the production port cap min(1, 3/deg) (clamped below saturation, charge-limited above) | reading only |
| S2 | a linear three-capacitor network predicts the cycle-closing edge carries 2/3 of the lone-edge transfer; the Stokes walk gives 0.99322 (σ), 0.97628 (σ⁻¹) | network model **fails**, as predicted |
| S3 | share(σ⁻¹) = share(σ) − h exactly (difference of PR 12113 shares minus h = 6·10⁻¹³ at the 12 digits quoted) | held; it is the Hecke relation σ − σ⁻¹ = h |
| S4 | post hoc: closure-deficit ratio 3.4976 vs (z_D/(z_D−h))³ = 3.4976 | 1 hit in 4 trials (chance about 1), not a rule |
| T1 | real-q Tait weight −q^s[2] = −2.232 < 0 | restated: a positive capacitance needs q = i or another identification |
| D3 | classical: with a restoring spring (the corpus q₀² reading) and fixed V, pull-in at x = g₀/3 with U_elec/U_spring = 4 | recovered; not compared with corpus numbers |

## Answers to the owner's questions
1. **Transfer and binding are two sides of one quantity: yes, classically.** Conductance of the facet ∝ C; binding energy and force follow from the same C by the single relation |F|·g = CV²/2. Where Q is conserved the attraction is a constant force, so the binding energy grows linearly with the gap, a confining-string shape.
2. **The folded geometry does not fix the gap.** It fixes the area, the dihedral angle and the logarithmic prefactor; δ enters as ln(1/δ). So transfer and binding cannot both be predicted without an extra scale, and any value of δ chosen to reproduce a corpus number is a fit.
3. **Forward-only is not forced by a capacitor contact term (b).** The energy is even under transfer reversal. An odd term needs an orientation-carrying element (the Reeb/holonomy part), not the capacitance.
4. **Edge share.** The Markov walk behaves as a clamped potential (a lone edge carries exactly z_D whatever else is bonded, PR 12113 P1/P2), so a capacitor network at clamped V gives share 1 per facet, no 1/t. The t-dependence of R4 appears only where charge is limited, which is the port budget of PR 12113. This is a reading of why R3/R4 differ, not a derivation of the ½ (that is z_D(q=1), PR 12136).
5. **Stokes operator insertion.** The visible effect of inserting σ⁻¹ for σ is an additive shift by h of the share (S3), not a multiplicative change of C or R. A linear capacitor network cannot mimic the 0.7–2.4 % closure effect (S2).

## Not done
ILP forward-only cost (needs PR 12145 code); the bond-length chain (PRs 12131/12152) and the q₀² spring comparison; a value for δ; Coulomb. Next if wanted: preregister the charge-limited ensemble on the actual port-capped lattice and test whether it reproduces R4's 2/t.

## Addendum (follow-ups from the coordinator; preregistration [`PREREGISTRATION_SCALE_FORWARD.md`](../../computations/probes/facet_capacitor/PREREGISTRATION_SCALE_FORWARD.md), committed first)

**K1 spring: held, and the answer is negative.** The capacitor's own stiffness is k = −2U/g² at fixed potential (negative, destabilising) and 0 at fixed charge. So the fixed-charge "string" (constant force, linear energy) is **not** a spring, and the facet attraction cannot be the corpus's positive q₀² = 1.2321 spring constant; any positive spring is an external restoring term (then D3's pull-in applies). Whether the corpus q₀² spring and a capacitor restoring term are related is untested.

**K2 gap scale: prediction held, 0 hits in 12 trials (chance about 1).** Wedge log L = ln(θh/δ) − 1 with the corpus-internal candidates: δ/h = ℏ_q gives 1.52, ℏ_q² gives 3.83, ½ gives −0.10. Only the physical hierarchy ℓ_Planck/(1.5 λ_π) (input numbers, empirical, outside any proof; ℓ_P = 1.616·10⁻²⁰ fm, λ_π = ħc/m_πc² = 1.4138 fm) is sub-Planck, giving L = 45.4. No candidate matches q₀², z_D or 2/3 within 3 %. **No corpus object supplies a sub-Planck δ without importing the Planck/pion hierarchy**, which the corpus's C9-Λ audit already records as having no forcing principle. A sub-Planck gap is therefore an input, and the transfer coefficient inherits ln(10²⁰).

**F1 forward-only with an even facet-contact cost (PR 12145 code reused, exhaustive H3–H5, L ≤ 4; probe `contact_forward_only_probe.py`, witnesses `contact-kappa-*.witness.json`; depends on `computations/qbeta/qbeta_ecat_block_cost_vector_probe.py`).** Contact cost κ·Σ 1/sep² over letter pairs on adjacent generators, κ ∈ {0.1, 1, 10, 100}. Main prediction **held**: T-A stays refuted at every κ in the same five cases ((4,2) (4,3) (4,4) (5,3) (5,4)); a capacitor-type contact term does not make forward-only the optimum. **Sub-prediction failed:** the T-S1 exceptions (A⁻ not lower than A⁺) were predicted unchanged but grow from {(5,2)} at κ ≤ 0.1 to {(4,3),(5,2)} at κ = 1 and {(3,3),(4,3),(5,2)} at κ ≥ 10, because contact-free words tie. That is a tie effect of the added term, not a forward preference. This matches the algebraic point (E1): an orientation-even term cannot select an orientation.

## What I could and could not verify
Verified by running: all numbers above and the PR 12145 controls. I fetched arXiv 1704.05145 and 0707.4470 (via a summarising fetch, not the full text): 1704.05145 gives the entries above; 0707.4470 defines the diagonal star as dual-volume / primal-volume but does not write out the ε dependence; 2207.02260 was not read. The dictionary is therefore confirmed up to the inversion noted in Literature first; parallel-plate, wedge-capacitor and pull-in results are textbook and not re-checked online. The bond-length chain (PRs 12131/12152) was read, not recomputed: c_eff(3) = 1.248 at fixed d = 3/2 is their result.

## Addendum 2: interface twist (Stokes cross-read) and where direction comes from
Preregistration [`PREREGISTRATION_INTERFACE.md`](../../computations/probes/facet_capacitor/PREREGISTRATION_INTERFACE.md), committed first; probe `interface_twist_probe.py`.

**I1 held (the model fails): a linear facet-capacitor network does not reproduce the 0.9 % interface-twist drop.** With the twist scaling one facet's capacitance by f = 1.793449 (open path), the closed triangle gives (2f+1)/3 = 1.52897, a **14.75 %** drop against the observed 0.879 % (1.777686/1.793449). So the interface effect is about 17 times smaller than any linear network with equal facets allows; the same conclusion as S2 for the closing letter. The intra-node twist is context independent in the capacitor picture by construction (series factor on a node), matching the constant 1.440435, but that is not a test. Reading: the walk's cycle effect is a ~1 % perturbation of a clamped-potential (Markov) quantity, not network sharing.

**Owner note 21:06Z: "positive real q not 1 gives direction."** This corrects my E1 wording. Evenness of ½Q²/C under Q → −Q only excludes a direction from the *sign of the transferred charge*. The orientation label (σ versus σ⁻¹) enters through the capacitance itself: S3 gives share(σ⁻¹) − share(σ) = −h with h = q − 1/q, which is odd under q → 1/q and vanishes at q = 1 (z_D(1) = ½ for both). So for real q > 1 the facet has an orientation-odd part C_± = C̄ ± h/2 (in the share units of the walk), and E_± = Q²/2C_± differ at first order in ln q (h ≈ 2 ln q). That is the same asymmetry PR 12145 found as T-S1 (backward letters cheaper at z_D, tie exactly under bar-symmetrisation). Consistent, and it means "forward-only" is a statement about the sign of h, not about anything a capacitor adds. Not tested here: a q → 1 scan of the PR 12145 search (their code fixes q = q₀); that would show the A⁺/A⁻ gap closing linearly in h.

## Addendum 3: can epsilon and g be derived? (owner question, 2026-12-05)

Preregistration: `computations/probes/facet_capacitor/PREREGISTRATION_EPS_G.md` (written before the run). Probe and output: `eps_g_probe.py`, `eps_g_probe.out.txt`.

**Literature first.** Parallel-plate capacitance is textbook (C = epsilon A / g). The corpus neither defines a permittivity nor a facet gap; the two Planck lengths it carries (q/(q-1) = 10.09 and sqrt(q)(q-1) = 0.116, from the E0 audit) are both unrelated to a facet gap.

**S1 verified (sympy).** Under (epsilon, g) -> (s epsilon, s g): C and U at fixed V are invariant, the force at fixed V and at fixed Q both scale as 1/s. So transfer depends on epsilon/g only; a force needs one more datum, a unit of potential or charge.

**S2: no derivation, and the free datum is one number.** Fixing a unit charge energy is a premise, not a derivation: P1 (Q^2/2C = E0) gives epsilon a E0 = 0.7071 (tet-oct) / 0.4714 (tet-tet); P2 (Q^2/2C = h E0) gives 3.382 / 2.255. Against 12 corpus candidates (1, q, 1/q, q-1, hbar_q, hbar_q^2, h, 1/2, z_D, q(q-1), 1/(q(q-1)), [2]) there are 4 x 12 = 48 trials and 0 hits within 1 %. The values of P1 are algebraic by construction (1/sqrt2, sqrt2/3), so a match would have been a coincidence.

**S3.** g enters the remark only through ln(1/delta) in the wedge. No corpus length fixes delta; the two Planck lengths were not tried further, since no target exists that would test them.

**Verdict.** epsilon/g and the charge unit are free data, fixable only by a named premise (a unit-charge energy in units of U-1). The remark must say so and may not call them derived. Open item: bean for deriving them; premise candidates P1/P2 stay Readings.

## Addendum 4: g from the circumcentric dual (premise D)

Preregistration `computations/probes/facet_capacitor/PREREGISTRATION_DEC_GAP.md`; probe `dec_gap_probe.py` (sympy, exact).

Literature: in discrete exterior calculus the Hodge star of a facet 2-form is the dual-edge length over the facet area times a material constant (arXiv 1704.05145, section 2.1), so the capacitance is the facet area over the dual edge times that constant.

**G1 holds exactly.** With plate positions at the circumcentres of the two cells (premise D), the gap is a geometric quantity: g(tet-oct) = (sqrt6/4) a (the tetrahedron circumradius), g(tet-tet) = (sqrt6/6) a, and A/g reproduces C = a/sqrt2 and 3a/(2 sqrt2) of Addendum 1, ratio 2/3. So g is NOT a free datum in the dual-edge reading; it is the circumcentre separation. This is derived from the corpus tetrahedral-octahedral geometry plus premise D, and premise D is a modelling choice (a Reading), not a corpus theorem.

**G2/G3 stand.** epsilon (the Hodge material constant) is one remaining datum; the 0/48 result of Addendum 3 is unchanged (no new trials). The hinge cut-off delta of the wedge is not fixed by D.

Consequence: the free data reduce to epsilon (and the charge unit for forces) plus delta at hinges. Bean qou-fcep.

## Addendum 5: q-deformed plate weights against the contact share (negative)

Preregistration `computations/probes/facet_capacitor/PREREGISTRATION_QPLATE.md`; probe `qplate_probe.py`, output `qplate_probe.out.txt`.

Question: does a q-deformation of the geometric ratio C_to/C_tt = 2/3, built only from q-numbers and the Kennelly q-barycentre weights (1 : q^2 : q)/[3]_q, reach the contact-share candidates z_D = 0.6127 or 1/2 (PRs 12136/12151/12159)?

Result: of 10 preregistered expressions, 9 reduce to 2/3 at q = 1 (the tenth was rejected by the constraint). At the proton q0 they lie between 0.643 and 0.701; z_D = 0.6127 and 1/2 are not reached: **0 hits within 1 % in 9 trials** (chance expectation about 0.4). Scope (a): these q-deformations of the plate ratio do not give the contact share; no structural exclusion is claimed. The plate ratio itself stays the exact geometric 2/3 of Addendum 4.

## Addendum 6: what fixes epsilon, the hinge cut-off and the force unit (bean qou-fcep)

Preregistration `computations/probes/facet_capacitor/PREREGISTRATION_SCALES.md` (committed first); probe `scales_probe.py`, output `scales_probe.out.txt` (sympy exact, mpmath 50 dps, no float64). Literature: DEC consistency of the circumcentric star (Hirani 2003; Desbrun–Kanso–Tong 2005) and affine-corrector homogenisation of periodic resistor networks, named from memory, not re-verified online. Scope (a); nothing wired.

**E1 held: epsilon is a unit, not a hidden geometric datum.** On the tet–oct honeycomb with nodes at circumcentres and bonds C = εA/g, the node forces of the affine potential cancel (tet node: four tetrahedral directions, oct node: eight cube diagonals, both sum to 0), so the affine field is the exact Kirchhoff solution and the effective permittivity is ε_eff/ε = **1** exactly (8 facets per FCC site, V = a³/√2). The circumcentric star therefore carries no hidden factor; ε only converts charge to potential. So ε is fixed exactly when a unit of charge (or potential) is named, and by nothing else. This sharpens Addendum 3: the 0/48 result was a search for a number where the structure says there is a convention.

**D1 held (premise W, a Reading): the hinge cut-off is O(a), not sub-Planck.** If the wedge is cut where its opening θr equals the DEC plate gap g (δ = g/θ, θ = arccos 1/3), then δ/a = 0.3317 (g_tt) or 0.4975 (g_to), δ/h = 0.3830 / 0.5744, and the wedge log L = ln(θh/δ) − 1 + δ/θh = 0.479 / 0.229. The 45 of K2 (Planck/pion hierarchy) disappears. Against the 12 corpus candidates: **0 hits in 24 trials** (chance about 0.5). Premise W is a choice, not a corpus theorem; the DEC has no plate-to-plate wedge, so this is the minimal identification, and any other cut-off rule is another premise.

**F1 held, F2 reported (empirical comparison boundary; α, ħc, m_π, 0.9 GeV/fm are inputs, outside any proof).** Force needs a unit of charge Q. With Heaviside–Lorentz Q² = 4παħc and bond d = 3λ̄_π/2 = 2.121 fm, the fixed-charge facet force is F = Q²/2εA = **4.65 MeV/fm**, about 194 times below a 0.9 GeV/fm string tension; F2: matching it needs Q/e ≈ 13.9. So the unit charge of the facet is not the electron charge; it is a separate, named datum.

**What would fix each.** ε: a unit of charge or potential (a premise, same as P1/P2 of Addendum 3). δ: a rule for cutting the wedge (premise W gives O(a) with no free number). Force unit: a unit of charge Q, with Q = e refuted by 194×. Nothing here is Derived. Bond length/energy-unit thread shares ε: the result E1 says it can only be fixed by their energy unit, not by geometry.

## Addendum 7: epsilon is not identifiable from energies (scope-(b) no-go, 2026-12-07, bean qou-fcep)

Preregistration `computations/probes/facet_capacitor/PREREGISTRATION_EPS_NOGO.md` (committed first). Lean `folio/quantum-observable-universe/lean/QOU/Core/FacetCapacitorScale.lean`. Literature: no new source; the scale argument is the standard unit freedom of Gaussian versus SI electrostatics (Jackson, *Classical Electrodynamics*, appendix on units), where the permittivity is fixed only by the choice of charge unit. This addendum turns Addendum 6 E1 into an exact statement.

**Result (exact).** In the model, the stored energy (2 eps A U = Q^2 g) and the fixed-charge force (2 eps A F = Q^2) are both invariant under (eps, Q^2) -> (s eps, s Q^2). Lean proves the rescaling (`FacetCapacitorEnergy.rescale`), non-identifiability for a unit s (`not_identifiable`), and that at fixed eps the energy pins Q^2 g (`energy_pins_ratio`). With g fixed by premise D (Addendum 4) and every corpus binding and transfer identity stated in E0 units, no energy-valued corpus identity can single out eps. **Scope (b)** for "eps fixed by energy-valued corpus identities". Not excluded: a named charge-unit premise (P1/P2 of Addendum 3, "one strand quantum stores E0"), which fixes eps a E0 = 1/sqrt 2 (tet-oct) as a Reading, never Derived. Bar check: no corpus energy identity using the potential V = Q/C without a charge unit was found in this audit's chain. The hinge cut-off delta and the force unit are untouched. Lean not compiled in this container (no olean cache branch, toolchain download blocked); for the Lean lane.
