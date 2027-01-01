---
# qou-asae
$schema: bean/1.0.0
title: Prove or refute conj:binding-scale-catalan
status: completed
type: task
priority: normal
created_at: 2026-12-07T23:45:00Z
updated_at: 2026-12-27T12:55:18Z
parent: b9cj
---

Tracking bean for the conjecture block folio/quantum-observable-universe/mass-theory/binding-scale-catalan.ts (Binding energy scale $\\alpha = m_e \\times 8G$), required by result-completeness case (b) (skill result-completeness, issue #13032). Done when the block is proved (narrative proof + agreeing Lean), restated, or refuted with a recorded counterexample. Created by thread 'Drain mass-theory proofs, blocks a–h' (parent claim qou-j5wc).

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: mass, binding and molecule conjectures (card G2).



## 2026-12-27 07:21Z claimed
Claimed by 'Derive shell closures and magic numbers': prove, restate or refute it from the postulates.



## 2026-12-27 07:30Z refuted as written; the rest is not derived
1. The block says m_e |Vol_q(B)| = m_e 8G at the physical q. By def:algebraic-quantum-volume, Vol_q(B) is the Markov trace V. Lean (QOU/MassTheory/BorromeanVolumeScale.lean): V ≤ 1 for every real q ≠ 0, and |V| ≤ 4 for 1/2 ≤ q ≤ 2, while 8G > 6.
2. The volume 8G itself is a theorem (borromean_linkVol on main).
3. Nothing makes 8G an energy. The volume conjecture gives a growth rate per colour at roots of unity, so qou-v8ct's unit question stays. cal1_unique already fixes the unit of trace-log energies from the electron.
4. Outside the proofs: ratios of binding energies don't depend on the unit, and the formula misses them (tritium/deuteron 2.34 against 3.81), so no choice of unit repairs it.
Proposal: restate the block as a definition, with the scale as a choice. Wording in docs/audits/2026-12-27-binding-scale-8g.md; it goes on the text-fix owner card. The work is pushed on claude/project-thread-elq49c (no PR).



## 2026-12-27 10:46Z
Batch 1 is approved and open as litlfred/qou#20527, with the merge manager.



## 2026-12-27 12:55Z closed
The Lean is merged in litlfred/qou#20527 (batch 1), and the paper outcome in litlfred/qou#20599: the 8G scale is a choice, not a derivation.
