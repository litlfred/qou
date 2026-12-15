---
# qou-cd2y
$schema: bean/1.0.0
title: 'GAP: beta-stability-line probe is degenerate either way — isobar-flat ruled binding, E_EM alone flips all pairs to β⁺; q0-stamp gate held red'
status: todo
type: task
priority: normal
created_at: 2026-11-28T22:20:58Z
updated_at: 2026-12-15T11:57:51Z
parent: qou-myts
---

**Found 2026-11-28 by the precision-gates drain (branch `claude/precision-gates-green-20261128*`).** Gate: `scripts/precision-gates.sh`, the q0-anchor stamp check on `computations/probes/beta_stability_line_probe.witness.json` (stem declared `physical_proton` in `computations/q0_anchor_manifest.json`, #10181). The gate stays RED on purpose: regenerating the witness flips its physics result, and the new result rests on a non-canonical input (see qou-fiiz). The committed (unstamped) witness was NOT replaced.

## What the probe computes

Sign agreement of the model Q_β(Z,A→Z+1) with AME β⁻ Q-values over 2240 isobar pairs, using `m_ruled_em_MeV` (falling back to `m_ruled_MeV`) from `computations/mass-table-comprehensive.witness.json`.

## Diagnosis (no math or model changed)

- **Committed witness (pre-E_EM):** Q_model ≡ 0.3254 MeV (= the ruled-base Q_β cell, m_n − m_p − m_e style constant) for every pair. `B_ruled` (`binding_ruled_tz_even`, `mass_table_comprehensive.py` ~l.521) is **isobar-flat**: it does not depend on Z at fixed A (only A=5 differs). So every pair reads β⁻; 1009/1009 β⁻ agreement is trivial, the correlation with Q_exp is 0.0026, and there is no stability line.
- **Regenerated (with E_EM wired, `mass_table_comprehensive.py` ~l.733–743):** Q = 0.3254 − ε(A)·Z, ranging −0.944 … −22.6 MeV. Every pair reads β⁺; correlation 0.406.
- The sign is physically right (Coulomb raises the proton-richer daughter) and E_EM is subtracted exactly once from the T_z-even binding: **not a sign error, not a double count.** The change is real but one-sided, because no Z-dependent attractive term opposes Coulomb: there is no wired symmetry (asymmetry) energy. `B_twist_MeV` is absent from the table; the G2 T(T+1) term is exactly 0 on γγ words (qou-o8lo); the multiplicity term is unwired. Symmetry-energy derivation is tracked in qou-qve5 / qou-y2np, the q-integer assignment in qou-nxvg.
- Both readings are degenerate, single-signed results. Neither is a valid stability-line test.

## Done when

`beta_stability_line_probe` on main is regenerated through `WitnessBuilder.save()` with a q0Anchor stamp and gives a **two-sided** result (both β⁻ and β⁺ predicted, a stability valley in Z(A)), and that witness is committed so the q0-stamp gate is green — **after** either (a) a derived Z-dependent symmetry/asymmetry term is wired into `mass_table_comprehensive.py`, or (b) the owner rules on whether the conditional E_EM may stand alone in the table. Until then the gate stays red; do not hand-edit or regenerate-and-commit the witness.

## 2026-12-15 — reconciled (milestone drain round 2, qou-sfms, batch decay-mass-errors)
Checked against origin/main: not completed and not superseded. Where this bean's last progress came from a batch PR closed unmerged (2026-11-20 triage, #8531, or the 2026-11-29 reset), its Lean files and probes are not on main (checked by path). Stays todo. Grouped under drain theme T3-binding-decay-residuals (theme cards in /mnt/project-files/milestone-drain-2026-12-15/batch-decay-mass-errors-cards/).


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Precision/witness-hygiene group: card "Drain the mechanical precision beans now as non-math PRs?" posted in the thread (rec. A; ep6t, fiiz, cd2y stay owner-gated).
