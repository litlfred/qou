---
# qou-2ef1
$schema: bean/1.0.0
title: Prove cited result modularqholonomicmodules#theorem:1.7 (garoufalidis-wheeler-modular) in Lean
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:17Z
updated_at: 2026-12-24T11:41:00Z
parent: qou-5vkl
---

Cited result `modularqholonomicmodules#theorem:1.7` (garoufalidis-wheeler-modular) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/Transcendental/QCalculus/GaroufalidisWheelerFigureEight.lean`
Declarations: `QOU.QCalculus.GaroufalidisWheelerFigureEight.qPochFin`, `QOU.QCalculus.GaroufalidisWheelerFigureEight.GWTheorem17a`, `QOU.QCalculus.GaroufalidisWheelerFigureEight.GWTheorem17b`, `QOU.QCalculus.GaroufalidisWheelerFigureEight.GWTheorem17`

Statement as extracted (may be garbled by PDF extraction): (a) The monodromy matrix −→ M(t, λ, q) = V −1(t, q)U(t, λ, q) is given by −→ M(t, λ, q) =  −1 −→ M2,1(t, λ, q)  (30) where −→ M2,1(t, λ, q) = θ(qt; q)θ(tλ; q)θ(tλq−1/2; q)θ(tλ2q−1/2; q) θ(tλq1/4; q)

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: modularqholonomicmodules#theorem:1.7` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.


## lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23: read, not started
Part (a) is proved (GWTheorem17a_holds: the monodromy and modular laws for M, V⁻¹U = M). What remains is part (b): the cocycle of V (the Wronskian of g^(0,0), g^(0,1), built from θ, θ'/θ and E₁) is modular on the index-3 subgroup, and the averaged cocycles agree. That needs the modular transformation of θ'/θ and E₁ under STS and TST, a complex-analytic proof over ℂ, not a ring statement. Tagging GWTheorem17a_holds would overclaim, so it is not tagged.

## Claimed 2026-12-23 23:50Z by the thread "Make error bounds exact and symbolic" (session https://claude.ai/code/session_01Qmmkt7aMbtG5aLD7EbsJCr)
Part (b). Order: general lemmas first (transformation of E1 / the divisor Lambert series and of theta'/theta), then the cocycle.

## State 2026-12-24 (thread "Make error bounds exact and symbolic")
Compiled, no `sorry`, axioms propext / Classical.choice / Quot.sound. Not in a PR yet: patch at /mnt/project-files/gw17b/gw17b-wip.patch.
- `isModular_of_S`: Theorem 1.2(c), for any cocycle with Omega_T = 1. Usable for theorem 1.4 too (qou-kbp1).
- `det_V`: det V = -q^-1 t^-2 off the lattice. The paper prints +q^-1; with (209) as printed the sign is minus.
- `GWTheorem17b_of_extension`: 1.7(b) follows if J(z,tau) = g00(z/tau,-1/tau) g01(z,tau) - tau^-1 g01(z/tau,-1/tau) g00(z,tau) extends analytically to C x (C minus (-inf,0]).

Correction to the lane 3 note: the S-transform of the divisor Lambert series (Wigert's log terms) is not needed. The definition asks for extension across the positive real axis, which modular laws of theta and E1 do not give. The paper (5.5) gets it from the state integral of Phi_b^2.

Remaining:
1. Define the state integral on a vertical line in w/sqrt(tau) with `Complex.Faddeev.extension` squared; analytic in (z,tau) on |Re(z/b)| < Re b, then all z by the difference equation.
2. Identify it with J for tau on the imaginary axis (enough, by the identity theorem): both solve (28) and its dual, so only the leading double pole has to be computed; also needs the theta'/theta law under S from `th_S`.
3. Ratchets before a PR: one archimedean theorem per module (3 files now hold about 40), locate the series gA and gB by a rate, state the reduction without Matrix where possible, and remove one r^2 = q square root.

Shared work with qou-kbp1 (thread "Derive the strong binding terms"), agreed 2026-12-24: this bean builds, for several factors, the inversion relation of Complex.Faddeev.extension, its bounds on vertical lines (locally uniform in b) and the joint analyticity of the line integral, in QOU/Transcendental/MathlibExt/FaddeevStateIntegral/, and the parameter version of isModular_of_S. qou-kbp1 does the simple-pole contour shift, the factorisation (139) and the continuation in alpha, beta, z.

## State 2026-12-24 01:05Z (same thread, session https://claude.ai/code/session_01Qmmkt7aMbtG5aLD7EbsJCr)
Item 3 above is done: files restructured, one archimedean theorem per module, in the pull request that follows #18530. New there: `exists_extension_of_S` (1.2(c) with parameters), `wronskian_V`, `Complex.Faddeev.extension_mul_extension` (inversion relation), `Complex.Faddeev.extension_bound` (vertical strips, locally uniform in b), `Complex.analyticAt_integral` (written by the qou-kbp1 thread).

Plan for the state integral (b = sqrt tau, Q = b + 1/b, zeta = z/b):
1. Kernel K = extension(b,w)^2 exp(-pi i (w^2 - Q w)) exp(-+2 pi i zeta w), on Re w = h. By the inversion relation it decays like exp(-(pi Re Q - 2 pi h)|Im w|) at both ends, so the integral converges and is analytic for |Re zeta| < Re Q/2 - h. For 0 < h it has no pole on the line. Moving to -h' with h' < min(Re b, Re 1/b) adds only the double pole at w = 0 (a small circle integral) and widens the strip to more than 2 min(Re b, Re 1/b).
2. That width is enough for the difference equation (28) with step b when |tau| < 3, and with step 1/b when |tau| > 1/3. So it extends to all zeta on each of the two domains, and the two agree by the identity theorem (domains are fibred over a convex set of b and contain zeta = 0).
3. Identification: enough for |tau| = 1, Im tau > 0 (the arc accumulates). There z_k = z + k(1 - tau) keeps Re zeta fixed, and e(-z_k), e(-z_k/tau) both tend to 0. The difference D of the two sides solves both equations, so D = sum E_ij g~_i g_j with E elliptic. Moving the line past w = 0 shows D(z_k)/(leading term) -> 0, which gives E_11 = 0, E_01 + E_10 = 0 and E_00 + E_01(lambda - lambda~) = 0; the shift z -> z + tau changes lambda by 1 and not lambda~, so E = 0.
Only the double pole at w = 0 is ever computed.

## State 2026-12-24 01:50Z: proved (same thread, session https://claude.ai/code/session_01Qmmkt7aMbtG5aLD7EbsJCr)
`QOU.QCalculus.GaroufalidisWheelerFigureEight.gwTheorem17 : GWTheorem17` compiles, no `sorry`, axioms propext / Classical.choice / Quot.sound. Part (b) is `gwTheorem17b`. On a local branch until PR 18605 merges; copy at /mnt/project-files/gw17b/.
Step 3 of the plan was done without elliptic functions: for |b| = 1 near tau = i the difference of the two sides is o(10^-k) along zeta + k(1/b - b), and two commuting three-term recurrences have no such solution (`Complex.LatticeRecursion.block_eq_zero`). The constant terms match by the logarithmic derivative of (qx;q) at x = 1 (`state_pole`) and theta'/theta under S (`thetaPrime_S`).
Reusable: `Complex.StripRecursion.exists_extension` (strip to all zeta by a three-term recurrence), `Complex.integral_vertical_sub_eq_deriv` (line past a double pole), `Complex.Faddeev.lineState_sub`, `stateStrip_step`, `exists_state_extension`.
The proof is over C: the statement is about analytic continuation, so no commutative-ring form applies.

PR: https://github.com/litlfred/qou/pull/18665 (stacked on 18605).

## 2026-12-24 11:41Z — closed post-merge (qou-bstl audit)
Verified landed on `origin/main` (`c02fe860a7a`) via merged PR #18665 (`7e1183b3be1`): `QOU.QCalculus.GaroufalidisWheelerFigureEight.gwTheorem17 : GWTheorem17` and `gwTheorem17b` (`GaroufalidisWheelerStateTheorem.lean` + `GaroufalidisWheelerStateTheorem/GwTheorem17b.lean`, 0 sorry) carry `Cited result: modularqholonomicmodules#theorem:1.7` on `origin/main`.
