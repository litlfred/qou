---
# qou-8kr1
title: Derive light-nucleus fusion resonances from the collision landscape
status: in-progress
type: task
priority: normal
created_at: 2026-11-28T21:18:54Z
updated_at: 2026-12-01T21:05:13Z
parent: qou-v2om
---

Owner 2026-11-28 (thread Derive light-nucleus fusion resonances, not for paper). Branch claude/fusion-resonance-2026-11-28 (commits d5c5227de + audit). Audit docs/audits/2026-11-28-fusion-resonance-bond-landscape.md; Lean ToricConicOpt/FusionResonance.lean sorry-free; probe computations/probes/fusion_resonance/. Results: chain count gives Q=0 for every 2->2 reaction (Lean); T3 cap gives mass-5/8 gaps (Lean), signs 9/12, Spearman 0.55; d+t has no nuclear barrier; 64 keV d+t resonance NOT produced (excited level, not a local min); d+d mirror branches forced equal; Gamow energies from derived Form-B alpha agree to 1e-3 (A*m_p shortcut). Positions in keV need b in MeV (qou-91w7). No PR yet: owner asked to be asked first.

2026-11-28 follow-up (PR #10162, d5ceef82c): trace bond values b_XY=E0*L_XY as height. Q Spearman 0.72, signs 8/10; d+d mirror split 0.773 MeV vs AME 0.764 (from L_pp != L_nn, not Coulomb); 4He 17.35 vs 28.30 MeV; b_nn > b_pp makes 4n K4 outbind 4He and 5He ground state = 4H+p (mass-5 gap lost). Next would need many-body (>=3-row) trace terms in the height.


- **2026-12-01 (`merge-steward`):** Cross-linked to new Physics-Milestone (`qou-0uga`) Umbrella Epic **`qou-ijm3`** (*Quantum Electrical Networks, SU_q(2) Electrodynamics, Network Rerouting & Collisions*): Child A `qou-spgf` (`S14`), Child B `qou-aspu` (`S15`), Child C `qou-h8wz` (`S04`), Child D `qou-94jv` (`#10804`), Child E `qou-bb5h` (`#10153`).
