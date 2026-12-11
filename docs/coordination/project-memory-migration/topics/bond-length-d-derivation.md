---
name: bond-length-d-derivation
description: 2026-12-05 d=3/2 lambda_pi consistent not derived; d*=1.4746 from cell+strand-pair range; PR 12063
---
- Issue 12062, PR 12063, bean qou-mbfv, branch claude/project-thread-pn4q88; probe computations/probes/bond_length_d_derivation/, audit docs/audits/2026-12-05-bond-length-d-not-derived.md.
- Fold with a=lambda/2 reproducing ruled c(3)=q0^2 gives d*=1.4746 lambda (-1.7% vs 3/2, data free); q0^4=1.518 near coincidence (selection hazard). Family d=1+1/k closes only k=2.
- Bond hbar-omega NOT data-free: needs bond stiffness + mass premise (absolute mass excised). A=3 localisation (PR 12055) stays open. Next: derive strand-pair bond stiffness at d.
- Follow-ups merged: PR 12069 (Morse-like repulsive partner, k'=4 needs c=10.04, k'=3 needs 2.99; unit eps = U-1; m_N/m_pi input, hbar-omega ~ ratio^-1/2) and PR 12091 (network conductance: no k'=4 candidate; K6 c=3 for k'=3 at chance level, 168 trials). Bean qou-mbfv stays open; missing: c, eps, m_p/m_e.
- Deuteron-backward thread (PR 12097) FYI 2026-12-05: triplet-only g=279.52 MeV ~ hbar c/a (0.14%) but fails singlet and N-14; passing reading needs g~495-512 MeV + K~1.7 MeV, no unit matches (54 trials); zero-range r_np 3.05 fm vs d 2.12 fm. Consistent with eps being U-1.
