---
name: boost-factor-tiering-gap-uses
description: 2026-12-06 boost identity and tiering tested on beta/binding gaps; negative; PR 12509, issue 12508
---
- Thread "Use boost factor and tiering to close gaps". Audit docs/audits/2026-12-06-boost-factor-and-tiering-gap-uses.md, probe computations/probes/boost_tiering_gap_uses/.
- Negative on all five uses: rapidity rescaling of one-sided vertex hits at decoy rate; edge-share exponent sqrt2 is a 3.2e-4 near-match (q* 1e5 pin sigmas off); shell 1/2 not supplied (quadratic part 9.9% of premise); no ladder match.
- Exact identity (algebra): o=tanh(ln q), (1+o)/(1-o)=q^2, z_D=q(1+o)/2 (Doppler). No Lean added.
- Probe not run through precision-gates (container lacks substrate); q0 from final-attempt witness.
