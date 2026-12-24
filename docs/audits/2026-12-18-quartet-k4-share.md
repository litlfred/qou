# Quartet weight W4: not a port share, so a cell term (bean qou-h1e0)

Date 2026-12-18. Owner tap 15:45Z on the card "W4 plus a corpus Coulomb law brings the mean error to about 2 %. What next?":
"Derive W4 in Lean, then wire". Lean: `folio/quantum-observable-universe/lean/QOU/Nuclear/QuartetK4Share.lean`
(Mathlib only, no `sorry`, no axiom). Probe: `computations/probes/quartet_count_shape/` (W4 preregistered in 67daac2207,
NOT blind, disclosed there).

## Literature
- Wigner, Phys. Rev. 51 (1937) 106: SU(4) supermultiplets; the quartet count n_q = min(⌊Z/2⌋, ⌊N/2⌋).
- Wefelmeier, Z. Phys. 107 (1937) 332; Hafstad and Teller, Phys. Rev. 54 (1938) 681: alpha-particle model, binding as
  alpha bonds plus extra bonds. Their alpha internal energy is the per-quartet cell this file names.
- Brink, Proc. Int. School of Physics "Enrico Fermi" XXXVI (1966) 247 (alpha-cluster model); Freer et al., Rev. Mod. Phys. 90 (2018) 035004: alpha clustering survives
  in light N = Z nuclei and dissolves in heavy ones.
- Helm, Phys. Rev. 104 (1956) 1466; Myers, Nucl. Phys. A 204 (1973) 465: folded-density Coulomb radius (law H).

## Question
Reading W4 (the 6 bonds of a complete quartet take the K₄ share 1, every other contact ½) brought the mean error from
6.107 % to 2.58 % (law H) and 2.09 % (law L2). Can W4 be derived from the port budget production already uses?

## Result: no. W4 is energy beyond the bond network.
1. `total_end_share_le` (double counting): with each nucleon's end occupancies summing to at most 3 (P1 + P2), the
   total end occupancy, which is the total bond share under `BondEnergyCountsBothEnds`, is at most 3A.
2. `bulk_production_saturates`, `w4_breaks_bulk_budget`: a bulk nucleon (degree 12) already spends its 3 ports at
   production's ¼ per end. W4's quartet ends at ½ give 3·½ + 9·¼ = 15/4 > 3.
3. `reallocation_gain_le`, `bulk_production_energy`, `quartet_reallocation_lt_w4`: moving ports among a bulk nucleon's
   bonds gains at most (1 − w)·b (8 unlike and 4 like contacts at N = Z). A quartet gains at most 4(1 − w)·b, and
   2(w₄ − 4(1 − w)b) = 2(5w − 2)b > 0 whenever 5w > 2. At production's w = 0.788, 4(1 − w)b = 1.93 MeV against
   w₄ = 6.35 MeV (numbers for orientation only; the theorem is symbolic).

So W4 is stated as `QuartetCellTerm` (class, no instance): each complete quartet carries a cell energy of half its six
bonds' pair energy, 2w₄ = (4 + 2w)·b. This agrees with the 2026-12-11 finding (PR 13472) that the bond network leaves ⁴He
short by a cell term. Not derived: why the cell is exactly half the bond energy.

## Diagnostic: the global budget (structural count, not scored)
`quartet_port_budget_count.py` counts production's contacts E(A) and checks the global budget 6A − E − 6n_q ≥ 0.
It holds for 2540 of 2542 nuclides; it fails only at (Z, N) = (80, 92) and (80, 94), by 2 and 1. So W4's total fits in
the ports that surface nucleons leave unused. That needs ports moved from the surface into the bulk, which the per-nucleon
premise P1 + P2 forbids, so it is reported and not used.

## Wiring (owner tap 15:45Z)
Two Conditional rows beside production in ACCURACY §3.2c, read from `quartet-weight-rows.witness.json`:
- `binding_quartet_cell_law_h`: production + n_q·w₄, Coulomb at law H (`CoulombRadiusLawH`). Mean 2.58 %.
- `binding_quartet_cell_law_l2`: production + n_q·w₄, Coulomb at law L2 (`CoulombRadiusLawL2`). Mean 2.09 %.

Production is unchanged (cell c = q₀², share ½). Moving either law or the quartet cell into production changes the
Coulomb cell and the binding model, and is not done here.

## Open
- Why the quartet cell is half its bond energy (candidate route: ⁴He at the K₄ cap versus the bulk ½, as a cell in the
  TV/TL complex).
- The light band A ≤ 20 overbinds by about 6 % signed with the cell; clusters there are not complete-quartet saturated.
- H versus L2.
