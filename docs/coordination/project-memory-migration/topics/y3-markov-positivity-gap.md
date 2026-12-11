---
name: y3-markov-positivity-gap
description: 2026-12-03 Q_β ε y₃ thread: positive Markov traces give τ(J)=1 or ≤ y_D; needed 0.889/0.880 excluded; PR #11134
metadata:
  type: project
  modified: 2026-12-03T22:28:01.413Z
---
- y₃ means τ(J) = y₃ − y₁₁₁ (QBetaChiralityReduction). Needed 0.889 (order-zero E₀) / 0.880 (tower).
- PR #11134, branch claude/project-thread-ig5dw9: Lean QOU/Confinement/QBetaChiralityMarkovGap.lean (sorry-free): (q²+1)τ(J)=2qz+1−q²; positive Markov ⇒ τ(J)=1 or ≤ y_D=0.5054. Needed value in the gap; hitting z≈0.998 has y₁₁₁<0; retired Form A (z=1) also y₁₁₁<0.
- Fibre-dim family z_N=q^N/[N]: N=1 +12.5%, N=2 −43%, decreasing. Fermi reading: <F>=1.034 vs gap 1.759, enters rate not Q.
- Routes left: non-Markov functionals (label B cJ/2=0.892, label C T³ E/F), or move the 1.76 factor to E₀/Δ. Decision card posted in thread cmsg_011bkBLBMGfXd4kzKFRJBWKuNircB2NVK71SvLVfhQWV7P.
- GitHub issue creation was denied by auto mode; bean qou-8t9i appended. See [[nine-strand-qbeta-amplitude]].
- 22:40Z user chose route "move gap to E₀/Δ" then said "try all options". PR #11145 (same branch): route 1 negative (8 scales, γγ elements); route 2 Lean QBetaIsospinHalfBlind: isospin-½ block gives τ(Δ_S)=0; route 3 cJ/2 lead only; route 4 Fermi ±3.4 %. Prereg /mnt/project-files/y3-routes/. Force-push is denied in this env: merge instead.
- 23:20Z PR #11150 (same branch): label B as decay channel NOT derived (weak vertex gives 0.716, −19.45 %; C-lep n↔p round trips −19 % to −43 %; only an unasserted class LabelBDecayChannel). 9-strand blind expectation with corpus coupler V0³V3²V4: y_eff = 0.506132 (−43.08 %), Markov value back; Lean QBetaNineStrandBlindExpectation. Next routes undecided: weak-vertex Markov trace, other coupler, or park y₃.
- 23:35Z couplers K1-K4 (audit §7): electron −27.6 %, nuc11 +50/+68 %, V +130 %, photon free φ. Card for next route posted (cmsg_..V3JAhW).
- weak-vertex W1–W5 (PR 11154 audit §8): +39.7 %, 1/y_D (+122 %), −60.8 %, −48.9 %. All routes tried so far miss; PR 11150 merged, 11154 open.
