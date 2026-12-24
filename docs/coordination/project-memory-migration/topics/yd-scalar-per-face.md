---
name: yd-scalar-per-face
description: 2026-12-06 Y-Delta scalar W = -q/z_D (mixed-handed Tait star); equal-handed fails; PR 12293, issue 12292
---
- PR 12293, issue 12292, audit docs/audits/2026-12-06-yd-scalar-and-per-face-factor.md, probe computations/probes/yd_star_triangle/ (scope a, nothing wired).
- Potts/Kauffman: v(s)=-d/q, v(s^-1)=-d*q, Q=d^2. Equal-handed star violates closing condition exactly (residual -(q-1)^2(q+1)^2(q^2+1)^3/q^6); Hecke E(star) proportional to no triangle word. Mixed-handed stars (= R-III in Tait form) close identically; scalar W is one crossing weight, W*z_D = -q exactly.
- Not derived: exponent n_t/n_e (shared edges, star not one Markov step, -1/q and writhe in TL normalisation untested). No prereg file (disclosed).
