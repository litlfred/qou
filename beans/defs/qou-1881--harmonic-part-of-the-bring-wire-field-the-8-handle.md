---
# qou-1881
$schema: bean/1.0.0
title: 'Harmonic part of the Bring wire field: the 8 handle fluxes (Aharonov–Bohm)'
status: todo
type: task
priority: normal
created_at: 2026-11-29T17:29:31Z
updated_at: 2026-11-29T18:33:16Z
parent: qou-tpzf
---

Ampère d₁B = I and Gauss d₀ᵀB = 0 fix B only up to the 8-dim harmonic space H¹ (DiscreteAmpere.ampere_gauss_unique_mod_harmonic). Give an exact rational harmonic basis on the Bring map, show each harmonic field has zero circulation around every face but nonzero periods on the 8 homology cycles, and prove that the Biot–Savart field d₁ᵀGI has zero periods (it is the minimum-energy solution, ampere_energy_min). Also record the enclosed-current table for a single wire with uniform return (dual-distance balls: 23/24, 3/4, 1/3, 1/24, 0), which is Ampère's integral form.
## Done when
Lean: harmonic basis, period matrix of d₁ᵀGI is zero, and the table, 0 sorry.

## 2026-11-29 progress (PR #10424)
Harmonic projector P (trace 8, diag 2/15, rank-8 certificate), closed and co-closed, and P d₁ᵀ = 0 (wire fields have no harmonic part). The enclosed-current table is just Ampère's integral form (follows from the generic lemma), so not formalised separately. Open: period matrix on an explicit homology basis.
