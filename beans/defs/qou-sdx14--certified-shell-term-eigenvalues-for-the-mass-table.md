---
# qou-sdx14
$schema: bean/1.0.0
title: 'Certified shell-term eigenvalues so the mass table can drop fixed precision'
status: completed
type: task
priority: low
tags:
    - nonexact-compute
    - strangler
created_at: 2026-12-11T20:30:00Z
updated_at: 2026-12-11T20:40:00Z
parent: qou-sdx0
---

Follow-up of qou-sdx10 (PR #13593). `deuteron_from_scratch_ledger` and `binding_canonical` now run on certified Arb balls, and χ, τ_M, `tr_m_atom_zn`, Li₂^q, the deuteron tower and the Borromean legacy keys all take a ball q.

`mass_table_comprehensive` cannot follow yet. Every row adds `nuclear_shell_term.ShellTerm.delta_b`, which is float64 on purpose: a numpy `eigvalsh` of a ~200×200 tridiagonal well, per the owner card of 2026-12-04 (see the module docstring). A ball table with a float64 shell term would overstate what it certifies.

To close this:
- Certified lowest eigenvalues of the tridiagonal wells, for example by an Arb Sturm-count bisection, or a Krawczyk step on a float64 seed.
- Native code or batching is needed for speed: 17 l × 2 calls × 14,972 nuclides.
- The question of whether the shell term itself should change precision is the owner's (the 2026-12-04 card). It needs his tap before anything is wired.

Until then the mass table keeps its two `mp.dps` settings (nonexact baseline "precision": 2).

## Outcome (2026-12-11, closed via the card "Record the budget, close the bean")

Measured on 16O, 40Ca, 90Zr and 208Pb:
- float64 rounding of the levels: about 1e-11 MeV on dB_shell (eigvalsh vs a tridiagonal solver);
- the 1/12 fm grid: a one-signed O(h^2) bias of +0.013 to +0.023 MeV against h -> 0 (halving ratios 3.92-4.00; Richardson estimates agree to <= 7e-5 MeV);
- the model's own error: several MeV.

Certified eigenvalues would remove only the 1e-11 part, so none are built. The budget is in the `nuclear_shell_term` docstring. The mass table keeps its fixed precision. A Richardson h -> 0 shell term would move production rows by 0.01-0.03 MeV, so it needs the owner's own tap and is not wired.
