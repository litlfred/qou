# The port cap and the cell weight are choices of the model (2027-01-02)

Bean qou-6ldx. Rule applied: the owner's rule of 2027-01-01 (a choice becomes a definition, and every accuracy row
that rests on a choice is Selected and names it). No computed number changes.

## Literature

- Joint distributions with given marginals: the Fréchet–Hoeffding bounds (W. Hoeffding 1940, M. Fréchet 1951), already
  used on the page. The geometric mean of two unequal marginals lies above the upper bound.
- In the paper: `NeutralBondBudget` (budget three from neutral bonds), `PortBudgetReading` (six bonds with neutral
  nucleons), `PortCapRestated.occupancy_eq_cap3Strand_iff_equal` (the even split is the equal-occupancy case),
  `ThreeStrandPortCapDerivation.geomean_not_joint`, `PortCapEdgeMin` (the minimum is attained).

## Two choices

1. **The cap** min(1, 3/d). It needs each bond to be neutral on its own, every port used, and an even split.
   Each of these can fail while the rest of the model is unchanged (`six_bonds_with_neutral_nucleons`,
   `not_saturated_of_odd`, `pointShare_not_uniform`).
2. **The cell weight**, the geometric mean of the caps of the corners. No joint placement of pairs gives it
   when the caps of the corners differ; when they are equal, as in the bulk, it is their common value.
   The minimum and the product are the two rules that fit a joint placement. One row scores the minimum instead.

`conj:three-strand-port-cap` becomes `def:three-strand-port-cap`. The old text is in the Recycle Bin at
`fsh-guts/retired-blocks/port-cap-2027-01-02/`.

## Where the calculations use them

| Calculation | Code | Edges | Cells |
|---|---|---|---|
| Mass table, production | `tetrahedral_3d_simplicial_binding._strong_pieces_at` | share 1/2, no cap | geometric mean of the caps |
| Casimir column `B_3d_cas` | same file, `evaluate` | geometric mean of the caps | geometric mean of the caps |
| Smallest-cap row | `probes/strong_deficit_port_cap/min_rule_probe.py` | minimum | minimum |
| State-keyed lattice, 2,548 nuclides | `nuclear/state_keyed_tl46_fcc_2548_binding_probe.py` | half-twist share, 1 when both ends have at most three bonds | geometric mean of the caps |
| Derivation D4, 20 nuclides or fewer | `binding_block_multiplicative.fcc_simplicial_complex` | half-twist share | geometric mean of the caps |
| Canted isovector and every row with imported Strutinsky smoothing | `nuclear/canted_isovector_rmf_2548_binding_collapse_probe._eval_closed_td_fcc_95dps` and its variants | half-twist share | geometric mean of the caps |
| Mean-field rows (magic numbers, superheavy, resonances, Boguta-Bodmer, hypernuclei) | bulk energy per nucleon in `rmf_magic_numbers_n43_probe.py`, `superheavy_magic_and_charge_radii_probe.py`, `giant_resonances_and_dipole_polarizability_probe.py`, `boguta_bodmer_unified_rmf_probe.py` (the two hypernuclear probes read it) | half-twist share | cap 1/4 at twelve bonds, all corners equal |
| Sylvester-blob | `probes/annular_blob_coulomb_and_sylvester_qvalue_probe.precompute_sublattice_invariants` | geometric mean of the caps | geometric mean of the caps |
| Pion-Compton beta row, lithium-6 fusion row | `evaluate` of the first file | geometric mean of the caps | geometric mean of the caps |
| Fujita-Miyazawa row | helium-4 from `evaluate` (all caps 1) | bridges between clusters weighted by 3/4 | not used with unequal corners |

## Rows whose label changes, Conditional to Selected (12)

1. State-keyed rest masses, 2,548 nuclides. It said "0 selected parameters".
2. State-keyed binding, 2,548 nuclides. It said "selected = none".
3. Derivation D4, state-keyed projectors.
4. SU(4) Casimir column of the beta-decay table.
5. Mean-field magic numbers.
6. Superheavy island of stability.
7. Giant resonances and dipole polarizabilities.
8. Boguta-Bodmer equation of state and neutron stars.
9. Lambda hypernuclei.
10. Double-Lambda and Xi hypernuclei.
11. Nuclear charge radii. It does not use the cap; it uses the nuclear length 3/2, the surface ratio and the charge
    width, all already counted.
12. Fujita-Miyazawa reaction energies.

Rows 1 to 3 and 5 to 10 also rest on the half-twist edge share and the nuclear length 3/2, both already counted, so they
would be Selected without the port cap. Rows 4 and 12 also rest on the electron unit.

The smallest-cap row named "bond share 1/2 at every contact", which it does not use; it now names the cap and the minimum.

Count: 56 choices before, 59 after (the cap, the geometric mean, the minimum). Selected rows: 192 before, 204 after.

## Not changed, and open

- Several nuclear rows labelled External formula (quadrupole deformations, scissors mode, rotational bands, alpha decay and others) use the same bulk energy or lattice. They keep their label,
  because it already says that the value is not derived here.
- Rows built on the mass table for A >= 16 rest on the shell skewness and the two smoothing parameters. The page says so in
  words; the lists of choices on those rows do not.
- Whether `U = m_e / f` (N21), used by rows 1 to 3 and 5 to 10, is a choice.
