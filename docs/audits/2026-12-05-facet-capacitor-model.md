# Facet as capacitor: one capacitance, transfer and attraction (issue 12162)

**Date:** 2026-12-05 · Preregistrations [`PREREGISTRATION.md`](../../computations/probes/facet_capacitor/PREREGISTRATION.md) and [`PREREGISTRATION_FORCE.md`](../../computations/probes/facet_capacitor/PREREGISTRATION_FORCE.md) (both committed before the run) · probe `facet_capacitor_probe.py`, output `probe.out.txt` · mpmath 50 dps, 0 fitted parameters, no empirical input · Scope (a)/(b). Nothing wired; no Lean class, so nothing may be wired from this.

## Literature first (named from memory, not re-verified online this session)
Discrete exterior calculus (Hirani 2003; Desbrun–Kanso–Tong 2005): the Hodge star on facets is area / dual-edge length, i.e. exactly a parallel-plate capacitance C = εA/ℓ between neighbouring cell centres. Bossavit (Whitney forms). Smythe (wedge capacitor C = εL ln(r₂/r₁)/θ). Nathanson 1967 (electrostatic pull-in at gap/3). Klein–Randić 1993 (effective resistance). The model is therefore the standard DEC electrostatics on the tet–oct honeycomb, nothing new in the mathematics.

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
