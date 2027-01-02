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
2. **The cell weight**, the geometric mean of the caps of the corners. No joint placement of pairs gives it.
   The minimum and the product are the two rules that fit a joint placement. One row scores the minimum instead.

`conj:three-strand-port-cap` becomes `def:three-strand-port-cap`. The old text is in the Recycle Bin at
`fsh-guts/retired-blocks/port-cap-2027-01-02/`.

## Where the calculations use them

| Calculation | Code | Edges | Cells |
|---|---|---|---|
| Mass table, production | `tetrahedral_3d_simplicial_binding._strong_pieces_at` | share 1/2, no cap | geometric mean of the caps |
| Casimir column `B_3d_cas` | same file, `evaluate` | geometric mean of the caps | geometric mean of the caps |
| Smallest-cap row | `probes/strong_deficit_port_cap/min_rule_probe.py` | minimum | minimum |
| State-keyed lattice, 2,548 nuclides | `nuclear/state_keyed_tl46_fcc_2548_binding_probe.py` | half-twist share | geometric mean of the caps |
| Derivation D4, 20 nuclides or fewer | `binding_block_multiplicative.fcc_simplicial_complex` | half-twist share | geometric mean of the caps |
| Canted isovector | `nuclear/canted_isovector_rmf_2548_binding_collapse_probe._eval_closed_td_fcc_95dps` | half-twist share | geometric mean of the caps |

## Rows whose label changes, Conditional to Selected

1. State-keyed rest masses, 2,548 nuclides. It said "0 selected parameters".
2. State-keyed binding, 2,548 nuclides. It said "selected = none".
3. Derivation D4, state-keyed projectors.
4. SU(4) Casimir column of the beta-decay table.

Rows 1 to 3 also rest on two choices that were already counted: the half-twist edge share and the nuclear length 3/2.
They would be Selected without the port cap. Row 4 also rests on the electron unit.

The smallest-cap row named "bond share 1/2 at every contact", which it does not use; it now names the cap and the minimum.

Count: 56 choices before, 59 after (the cap, the geometric mean, the minimum). Selected rows: 192 before, 196 after.

## Not checked

Whether the rows built on the mass table for A >= 16 should also name the shell skewness and the two smoothing
parameters. The page says in words that they rest on them, and the lists of choices on those rows do not.
Whether `U = m_e / f` (N21), used by rows 1 to 3, is a choice.
