# Three selected choices, cut down (2027-01-01)

Lean: [`QOU/Audit/SelectedChoiceCuts.lean`](../../folio/quantum-observable-universe/lean/QOU/Audit/SelectedChoiceCuts.lean)
(commutative ring throughout, a domain for one cancellation; axioms `propext`, `Quot.sound`).
No table label changes here (owner card, see the rulings row of this date). No measured value enters a
proof, and no alternative is chosen by its miss.

## Literature

Jackson q-integral and its cell weights: F. H. Jackson, *On q-definite integrals*, Quart. J. Pure Appl.
Math. 41 (1910) 193–203; G. Gasper and M. Rahman, *Basic Hypergeometric Series*, 2nd ed., CUP (2004), §1.11.
Sachs dipole radius and Cottingham self-energy: as cited in `NPTwoSectorPathwayA.lean`
(Cottingham 1963; Walker-Loud, Carlson and Miller 2012; Gasser, Leutwyler and Rusetsky 2020).

## 1. Free-neutron sinh normaliser: cut to one premise

Before: one of four bar-odd normalisers {s − 1/s, ln q, sinh τ, 2 tanh(τ/2)} (and q − 1, 1 − 1/q), with
s − 1/s scored (`WeylBalancedFiniteQDilogScale`, where `Gq_sinh` is a free variable; bean qou-c8oh).

Read the normaliser as the weight of one cell of a Jackson sum on the grid p = s⁻². The cell
[p^(k+1), p^k] has width t^(2k+1)(s − t) with t = s⁻¹ (`cell_width`). Sampled at p^(k+m/2), its weight is
s^(m−1)(s − s⁻¹) (`cellWeight`). m = 0 and m = 2 give 1 − 1/q and q − 1; m = 1 gives s − 1/s
(`cellWeight_one`). ln q, sinh τ and 2 tanh(τ/2) are not cell weights of any grid sum. If s has infinite
order, the weight is odd under s ↦ s⁻¹ exactly when m = 1 (`cellWeight_barOdd_iff`).

Remaining premise: the normaliser is a Jackson cell weight sampled at a grid point. Given that premise and
bar-oddness, s − 1/s is forced.

Open follow-up (owner question, 2027-01-01): whether the grid factor is the one-letter Koszul Euler
characteristic (Koszul duality H_S(t) H_Λ(−t) = 1 gives 1 − p; Gorenstein symmetry of Λ fixes the shift
p^(1/2) and the sign (−1)^k). Still to check: whether s enters as a letter weight (dual strand, W0) or as
q^(1/2) under the bar involution (mirror, N32).

## 2. Two-nucleon start value: rules fix it, and they drop the Selected cell

Grid: `computations/probes/w4_colour_reconn_stokes_aomega/w4_colour_reconn_stokes_aomega_probe.witness.json`.
At A = 2 the chain and all-pairs bonds coincide (one pair), so the grid is 2 diagonals × 2 distinct bonds ×
charts. Two rules stated without data:

- the owner's γγ ruling fixes the bond to V³ (`V3_chain_gg_bond`);
- every trace-pipeline row uses the E₀ chart (E_osc = E₀/ħ_q, `EnergyChartRatio.eOsc_div_eZero`).

Rule-fixed deuteron: 0.142 keV (G1 diagonal) or 0.081 keV (G2 diagonal). The diagonal is independent of the
other premises: these two models differ only there. The Selected 2.265 MeV cell (G2, Fierz bonds, E_osc)
breaks both rules.

## 3. n–p split, Pathway A1: the two choices are one

In `NPTwoSectorPathwayA.lean`, Λ_D enters only through the dipole radius Λ_D² r² = 12 and the Reeb anchor
q Λ_D = m_p. Write Λ_D = c m_p. The Foldy–Darwin denominator D = 8 m_p² r² satisfies D c² = 96
(`denom_mul_ratio_sq`). Then A1 (D = 96 q²) is c q = 1 (`denom_A1`), and A2 (D = 128) is 4c² = 3
(`denom_A2`). So choosing A1 over A2 is the choice of c. B1/B2 and A3 are removed by the file's own sign
and double-counting arguments, not by closeness. The B1/B2 argument uses the fact that the free neutron
decays, a qualitative observation. The radius equation holds for every unit Λ_D (`dipole_satisfiable`),
and no other hypothesis of the package mentions Λ_D, so the anchor is independent. Nothing in the corpus
derives c = 1/q.

## 4. The sinh normaliser's letter weight (follow-up, same day)

The balanced one-letter Koszul factor of a letter of weight t² is t⁻¹ − t. Its sign flip under the dual
letter (W0) holds for every t, and the weights 1/q and 1/q² give different normalisers (`two_weights_differ`),
so the axioms alone leave the weight free. For a letter of V, in the letter basis of the braiding r·c_q, the
cap compatible with the crossing and the cup from the snake identity give the pivotal map −diag(q⁻¹, q)
(`pivotal`), whose trace is main's loop value −(q + q⁻¹). W2 in degree two, (−c)·s = 1, moves the sign to
the cap: the time-weighted pivotal map is diag(q⁻¹, q) (`w2_pivotal`). So the size q^(±1) and the sign are
derived, and one named premise remains (owner card 2027-01-01): the Jackson grid weight is the pivotal
weight of a letter of V. This does not give the muon's assumption 4, which needs both letters at 1/q.
