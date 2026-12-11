---
# qou-rjyt
$schema: bean/1.0.0
title: 'GAP-row sentinel scoring: audit other producers for the 0.0-means-no-prediction pattern'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-19T13:31:33Z
updated_at: 2026-11-29T10:31:03Z
parent: qou-5vkl
---

Found in `mass_table_ppb.py` (fixed, commit 863a5aee91): rows with no
prediction were assigned `err_pct = err_ppb = 0.0` instead of `None`,
and the accuracy counters then scored that sentinel. Every one of the
six atoms it reported "within 1 ppb" was a GAP row; the true count of
predictions within 1 ppb is zero. `mean |err|` was diluted 6/16, from
6.7996% down to 4.2497%.

The pattern is generic and cheap to grep for: a float-zero default on a
quantity that is *undefined* rather than zero, feeding a threshold
counter or a mean. Two signatures to look for across `computations/`:

  * `... if <cond> else 0.0` on an error / residual / ppb quantity
  * a summary loop over ALL rows rather than the scored subset
    (`ok = rows` was literally the line here)

Worth a sweep because the same shape also plants raw float64 in the
witness -- which is how this one surfaced. Anything the raw-float64
audit reports as a bare `0.0` in an error column is a candidate.

NOT yet checked: `binding_link_volumes.py`, `magic_A_formula.py`,
`per_atom_rho_deviation.py`, `canonical_mass_table_extended.py`, and the
`sweeps/` producers all carry err_pct-style columns.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-11-29 — checked, closed (Stability drain)
None of the 4 named producers scores a sentinel: binding_link_volumes, magic_A_formula, per_atom_rho_deviation and canonical_mass_table_extended all use None or filter rows first. In sweeps/: low_isotope_binding_sweep.py writes err_pct=0.0 for 1H (no prediction), but its summary excludes it, so stats_by_strategy is unaffected; fixing the row would change a witness, so it is left as is. Latent defect: mass_table_bring_phi_q_h4_sweep.py:189-192 averages over len(out_rows) while summing only finite improvement_factor rows. It is dormant because the committed witness has isotope_rows: []. Filed as a note here, not fixed.
