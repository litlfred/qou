---
# qou-1881
$schema: bean/1.0.0
title: 'Harmonic part of the Bring wire field: the 8 handle fluxes (Aharonov–Bohm)'
status: completed
type: task
priority: normal
created_at: 2026-11-29T17:29:31Z
updated_at: 2026-12-19T02:06:49Z
parent: qou-tpzf
---

Ampère d₁B = I and Gauss d₀ᵀB = 0 fix B only up to the 8-dim harmonic space H¹ (DiscreteAmpere.ampere_gauss_unique_mod_harmonic). Give an exact rational harmonic basis on the Bring map, show each harmonic field has zero circulation around every face but nonzero periods on the 8 homology cycles, and prove that the Biot–Savart field d₁ᵀGI has zero periods (it is the minimum-energy solution, ampere_energy_min). Also record the enclosed-current table for a single wire with uniform return (dual-distance balls: 23/24, 3/4, 1/3, 1/24, 0), which is Ampère's integral form.
## Done when
Lean: harmonic basis, period matrix of d₁ᵀGI is zero, and the table, 0 sorry.

## 2026-11-29 progress (PR #10424)
Harmonic projector P (trace 8, diag 2/15, rank-8 certificate), closed and co-closed, and P d₁ᵀ = 0 (wire fields have no harmonic part). The enclosed-current table is just Ampère's integral form (follows from the generic lemma), so not formalised separately. Open: period matrix on an explicit homology basis.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Bring graph theory (card G1).

## 2026-12-19 — completed (thread "Drain work items on epics")
PR #15379 (merge 3fa8048f39): handle_cycles_harmonic_basis_and_period_pairing (8 harmonic cochains, nonsingular period pairing), harmonic_period_homology_invariant_and_ampere_jump, biotSavart_wire_zero_handle_periods (periods of d₁ᵀGI are zero), ampere_dual_distance_ball_enclosed_current_table. Done-when (basis, zero period matrix, table, 0 sorry) met.
