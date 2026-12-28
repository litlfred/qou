---
# qou-b5s2
title: First Borel singularity of 5_2, and the further singularities of 4_1, in Lean
status: in-progress
type: task
priority: normal
created_at: 2026-12-28T05:34:55Z
updated_at: 2026-12-28T06:53:39Z
parent: qou-rtxm
---

Follow-on to qou-3jgd (PR #21151). Done: figureEight_borel_singularity, the first singularity of 4_1 with Stokes constant 3. Open: (1) the further singularities of 4_1 and their constants (coefficients of S^+-(q), GGM Conjecture 10); (2) the same theorem for 5_2. Reusable: Complex.CauchyHeine.exists_borel_singularity, Complex.HalfStrip.eq_broken, Complex.CuspGrowth.norm_le_of_axes. Known in the literature: Fantini-Wheeler arXiv 2410.20973 (summability). Not claimed.



## 2026-12-28 05:36Z claimed
Claimed by 'Clear stalled milestone items, part 1' (session_01Qmmkt7PMZNBmBucEeLrTrE).

Claimed 2026-12-28 by thread 'Clear stalled milestone items, part 1' (session_01Qmmkt7PMZNBmBucEeLrTrE), branch claude/five-two-borel-2026-12-28. Order: first the further singularities of 4_1. Exact relation on Im tau > 0, with E = exp(-V/(2 pi tau)) and qt = e(-1/tau): J0(sqrt(-tau)) = i (alpha(qt) J0 + beta(qt) J_{-1})(sqrt tau), beta = 2 g0 W0 = 1 - 8q - 9q^2 + 18q^3 + 46q^4 ..., alpha - beta = 9q + 3q^2 - 39q^3 - 69q^4 .... Both series agree with the entries of S_+ printed in Fantini-Wheeler arXiv 2410.20973 (quotient 9, 75, 642, ...).

2026-12-28: the 4_1 part is proved in Lean and written for the paper on branch claude/five-two-borel-2026-12-28 (issue #21209; decision card posted). Theorem figureEight_borel_singularities: the Borel transform is a sum of translates of one function on the slit plane; singular points V/pi, 2 pi i n, V/pi + 2 pi i n; integer constants = coefficients of 1 - 1/S11 and -S21/S11.

Plan for 5_2. State integral J(b;zeta) = int phi_b(w)^3 e^{-2 pi i (w^2 - (b+1/b) w)} e^{2 pi i zeta w} dw. Saddles: (1-X)^3 = X^2, exponents E = -2.82812 + 3.55561 i, +2.82812 + 3.55561 i, and -12.04602 i or an equivalent value mod 4 pi^2 and 2 pi z for the real root (principal values, numerical only). For real b one saddle on the line of integration dominates (the one with real part -2.82812). Differences from 4_1 to handle: (1) triple poles in the residue series, so E_2 enters; (2) third-order q-difference equation, 3x3 Casoratian (QCalculus has det W = 2); (3) the integral is not real for real b, so the lower sectors are not conjugates of the upper ones; (4) the first singularity comes from the real root and lies off the real axis, so the density on that ray is the Borel sum of a second series, which needs its own sectors. First step: numerical check of the linear relations on the imaginary axis against S^+(q) of prop:fivetwo-stokes-unimodular, then the residue series.

2026-12-28 numerical result for the knot 5_2 (exploratory double-precision check, not a proof; https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE). Put phi_b(w) = (qt*xt;qt)/(x;q), x=e^{2 pi i b w}, xt=e^{2 pi i w/b}, q=e^{2 pi i b^2}, qt=e^{-2 pi i/b^2}, Q=b+1/b, Im b^2>0, J(b;z) = (1/i) int phi_b(w)^3 e^{-2 pi i (w^2-Qw)+2 pi i z w} dw on a contour crossing the axis in 0<Re w<Q and going up at angle pi/2+a, down at -(pi/2+a), a=(pi/2-arg b)/2. Mirror integral J*(c) = conj J(conj c) = (1/i) int phi_c(Q-w)^{-3} e^{2 pi i (w^2-Qw)} dw. Then to about 1e-10 (three independent triples of b agree): i J*(i/b) = c_{-1}(qt) J(b;-1/b) + c_0(qt) J(b;0) + c_1(qt) J(b;1/b), where the fitted series have integer coefficients through order 5: c_1 = 1-12q+3q^2+74q^3+90q^4+33q^5 = S+_{11}, c_{-1} = 3-15q-8q^2+51q^3+90q^4+125q^5 = -S+_{31}, c_0 = -3+24q+15q^2-103q^3-204q^4-261q^5 = S+_{21}-3 S+_{11}, with S+ the matrix of prop:fivetwo-stokes-unimodular. So the first column of S+ is exactly the connection between the 5_2 integral and its mirror. Also checked to 1e-13: J(b;-2/b)-3J(b;-1/b)+2J(b;0)-J(b;1/b)=0. Next: write the exact Borel statement from this relation, then the residue series in Lean (triple poles).

Plan for the 5_2 connection theorem in Lean (branch to be made: claude/five-two-connection-2026-12-28). (1) Integral J(b;z) for 0<Re w<Q/2, extension in z. (2) Residue series for Im b>0 with triple poles, by the method already used for 4_1 in GaroufalidisWheelerStateTheorem: integral and series satisfy the same two commuting difference equations in z (shifts 1/b and b), their difference decays along z+k(1/b-b), so it is 0. Only the residue at w=0 is needed (second derivative Cauchy formula). (3) Same for the mirror integral. (4) Eliminate with the quadratic relation of prop:fivetwo-stokes-unimodular (already in Lean over a ring). Result: i J*(i/b) = first column of S+ applied to J(b;-1/b), J(b;0), J(b;1/b). (5) Then asymptotics and the Borel statement as for 4_1; there the three saddles give three vertical towers of possible singular points.
