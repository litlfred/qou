---
# qou-dku0
$schema: bean/1.0.0
title: 4₁ Habiro-tail residue↔tail bounding probe
<<<<<<< HEAD
status: scrapped
=======
status: todo
>>>>>>> 719e0927ce3 (beans: qou-frv1 drain verdicts (2szo done, qsns scrapped, fl4t done, mo1n answered, thmb settled, d8as re-scoped))
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-18T17:24:43Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-frv1
---

## Round 73 Progress (`litlfred/qou#8257`)
- **Lean module**: `folio/quantum-observable-universe/lean/QOU/QBeta/HabiroCyclotomicRecurrenceAndHopfCSBrick.lean` (`figure_eight_habiro_tail_geometric_majorant_identity`)
- **Summary**: Proved exact 3-term geometric telescoping identity `(1 - r) * (t0 + r * t0 + r^2 * t0) + r^3 * t0 = t0` and strict positivity `0 < r^3 * t0` of the cubic Habiro tail remainder for `0 < r` and `0 < t0`.
- **80-dps Probe & Witness**: `computations/probes/habiro_cyclotomic_recurrence_and_hopf_cs_brick_probe.py` -> `computations/probes/habiro-cyclotomic-recurrence-and-hopf-cs-brick.witness.json` (`scriptCommitSha: aee44290d86add18624df3d3bce0a730246dc422`, PR head `eb8e68feba9367aa951532accb9ea1ab3a723c3a`)
- **PR**: https://github.com/litlfred/qou/pulls (`status: in-progress` pending merge)

## 2026-11-22 — wave-2 drain (thread "Work the volume conjecture beans")

No change. The latest note above points at batch PR #8257, which is still open and unmerged; its theorems are short algebraic identities with the bean's quantities as free variables, and they do not bear on this bean's question. Treat this bean's state as what the earlier text says.

## 2026-11-22 — applicability review (owner instruction, thread "Work the volume conjecture beans")

**Verdict: APPLIES.** Formal mathematics (volume conjecture, Lean hyperbolic/AJ infrastructure, Mathlib gaps). Checked its premises against owner-rulings.md on main: it uses none of the retired ones (σ₀σ₁ photon, trefoil electron, convention C, z = 1 Q_β base, census selection, absolute mass, muon pin A, substrate-q₀ derivation, virtual photons, SM quark charges). Today's rulings (strand colour states, b = −qX on colour singlets with flavour trace values unchanged, convention D on the baryon sector, photon kept with fixed constant 1) do not reach knot-complement geometry. Its batch-PR notes (Nov 16–18 Round PRs) are all still open and unmerged as of 2026-11-22.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.
<<<<<<< HEAD

## 2027-01-01T17:50:00Z — drain verdict (thread "5₂ Kashaev: algebraic route and horn split", epic qou-frv1 drain; main 0745b2f493e)
**Superseded.** The bean bounded the 4₁ Habiro tail as a step toward the 4₁ volume conjecture. That conjecture is proved sorry-free on main by the positivity squeeze (`QOU/Transcendental/BraidKnotOctonion/FigureEightVolume`, `tendsto_log_kashaev_vol`), which needs no tail bound. The Round 73 identity was a free-variable telescoping identity. Nothing open remains on the volume-conjecture path. Reopen only if a Habiro-tail estimate is wanted for its own sake.
=======
>>>>>>> 719e0927ce3 (beans: qou-frv1 drain verdicts (2szo done, qsns scrapped, fl4t done, mo1n answered, thmb settled, d8as re-scoped))
