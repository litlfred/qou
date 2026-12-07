---
name: classical-vs-quantum-scale-audit
description: 2026-12-06 audit of vestigial classical constants; bar-symmetry screening rule; PR 12417, issue 12415
---
- PR 12417, issue 12415, probe computations/probes/classical_vs_quantum_unit_audit/, audit docs/audits/2026-12-06-classical-vs-quantum-scale-factor-audit.md. Scope (a), nothing wired.
- Rule: bar-symmetric swaps ([n]_q/n, g=4->[2]^2, 1/2->1/[2]) move numbers 0.5-3 %; effects >10 % are bar-asymmetric framing factors. z_D = q^2/[2]_q, so edge-share +22.5 % is the q^2.
- 3/5 ball -> [3]/[5] worsens mirror Coulomb 2.8 %; Jackson variant +10 % is a selection hazard.
- Not located: "Pew", "lattice r=h/2 vs 0.73", "D+ - D- = h*1". Wigner/CG sympy in 16 probes and (2j+1) in 40 py / 20 lean files not classified individually.
- Follow-up from another thread (PR 12423, unverified by me): Jackson ball moment = q^-2 [3]/[5] (bare framing q^-2); twist-derived spin-orbit coupling must be bar-odd (tanh(lambda/2), (q-1/q)/4), so 1/2 and 1/[2] are even/classical Casimir half; theta_J/(theta_l theta_s)=q^(4 l.s).
