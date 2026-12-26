---
# qou-v8t7
$schema: bean/1.0.0
title: 'ATTACK PLAN: prove Delta_lambda covariance kernel Cov(f,Sc2)<=0'
status: todo
type: feature
priority: high
tags:
    - reorg-2026-10-04
created_at: 2026-07-25T03:29:34Z
updated_at: 2026-12-26T12:00:00Z
parent: b9cj
---

## Target
Prove `cov(k)=Σ_{λ⊢k}(f^λ)³(Σ_□c²−C(k,2)) ≤ 0` ⇔ `Cov_Planch(f^λ,Σc²)≤0`. Sole open input of the
Δ_λ growth chain (Lean-proved modulo this). Verified k≤40; NOT proved.

## Framework RESOLVED (2026-07-25 scaling probe): SECOND-ORDER / fluctuation scale
Tilt shift E_3[ω₃] ≈ const·σ(ω₃) (~15%), and Var_P(ln f)=O(1) (≈0.25, BOUNDED). ⇒ log-dimension has
O(1) fluctuations, β=2→3 tilt is a fixed NON-Gaussian reweighting (⇒ transfer ratio ~0.65≠1). Home =
Ivanov-Olshanski/Śniady second-order asymptotics + mixed cumulants κ_{m+1}(ln f;…;ω₃). Large-deviation
/ limit-shape is the WRONG scale (leading n² shape is β-independent for β≥2; sign is in the fluctuation
correction).

## Sufficient legs (verified k≤14, unproved): [A2] Cov(ln f,ω₃)≤0  AND  [A3] |R|=|g(1)−g'(0)|<|g'(0)|,
g(θ)=E_{2+θ}[ω₃], g(1)=kernel, g'(0)=Cov(ln f,ω₃). ~9 local certificates already eliminated.

## Resources: 7 papers in library/ (pdfminer-readable — cffi installed): Fulman 0305423, Ivanov-
Olshanski 0304010, Dołęga-Féray 1402.4615, Śniady 0411647, Biane 0006111, Dołęga-Śniady 1704.02352,
Okounkov-Olshanski 9608020. lean-lsp available (A4). arXiv-search MCP network-blocked in sandbox.

## Children: A1 exact-eval · A2 log-cov sign · A3 remainder bound · A4 Lean scaffold · A5 Śniady genus.
## Session order: A2+A3 (the two legs) first; A4 in parallel (achievable now); A1/A5 as deep bets.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-15 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## 2026-11-22: applicability review (owner instruction 21:27Z; session_01Qmmkt8qREoAzcE1YKVx5nz)
Verdict: RESCOPE. The target is x631 and still applies. The plan's child A5 (Sniady genus expansion) was eliminated as route #11 on 2026-07-25 (docs/audits/2026-07-25-covariance-kernel-A5-genus-eliminated-A4-lean.md; qou-t5m1 scrapped), and the recursion route was eliminated at scope (a) on 2026-11-22 (note on qou-x631). Corrected plan: legs A2 (qou-ogrk) and A3 (qou-4wl1) only, plus A1/DPP (qou-g0n2). Left todo.

## 2026-11-27: square-law inverse + large-tilt obstruction (PR #9757, session_01VQDpPgJRT1LXn57NpaDLVw)
- NEW exact form: cov(n)<=0 iff [3-cycle]Q^{-1}<=0, Q=(1/n!)sum_x x^2 (Q acts on V^lambda by 1/f^lambda; Frobenius-Schur indicator 1). Checked in the class algebra n=3..7 with zero shared code. phi(s)=[sigma]Q^{-s}: phi(1)=kernel, phi'(0)=A2.
- ELIMINATED (structural, Lean decide): "[sigma](e-Q)^m<=0 for all m", i.e. any tilt-uniform or increasing-psi(f) argument. Large-tilt sign = omega_3 at the max-dim shape: +3 at n=18, +1 at n=26; Cov(omega_3,f^s)>0 for s>362.94 at n=18. Lean: HeckeTemperleyLieb/YoungDiagramKernelLargeTilt.lean, not_forall_tiltedSum_nonpos.
- A proof must use s=1 or a bounded s-window. Audit: docs/audits/2026-11-27-covariance-kernel-square-law-inverse.md.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Δ_λ / Plancherel and hook combinatorics (card G3, park).

## 2026-12-19 19:00Z — claimed (thread "Finish Δm_np and β-decay readout PRs", session https://claude.ai/code/session_0151ZZJx171GJbSGxQdtUrzy)
Coordinator assignment; backup qou-085a. Coordinating with the zero-fit thread (holds qou-r91v on the same kernel). Plan: read the 2026-11-27 square-law audit and legs A2 (qou-ogrk) / A3 (qou-4wl1) / A1 DPP (qou-g0n2), then preregister one bounded-s attack before any compute.
19:20Z corpus check before any new attack: the Descartes/Laguerre zero-counting idea for M_α is already covered (docs/audits/2026-07-26-covariance-kernel-A2-nu-sign-structure.md: ν_v has 5–9 sign changes; the partial-sum Laguerre form needs first-order dominance, stronger than the concave order that fails at n = 13 per qou-ogrk). I have no fresh mechanism for the kernel. Owner card posted (thread above), recommending the h315 finite-n bound on ρ_P and V_D/V_A (40.5× headroom, docs/audits/2026-09-04-covariance-kernel-M1-k5r5-ratio-route-is-the-target.md). Literature pointers for an explicit finite-n rate: Fulman, Stein's method and Plancherel measure (arXiv math/0305423); Fulman, inductive Berry–Esseen for character ratios (math/0503227); Fulman, martingales and character ratios (math/0402409). These give rates for the transposition character ratio; whether they extend to the 3-cycle ratio with Σλ_i² is not checked.

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. Next: an explicit finite-n rate for the 3-cycle character ratio under Plancherel measure; the Fulman papers above are the starting point.



## 2026-12-24 02:12Z claimed
Claimed by 'Derive electric charge from braid writhe', after its second reading of slck.



## 2026-12-24 02:13Z next step corrected (electric charge thread read it; claim released)
The finite-n Fulman route is blocked by docs/audits/2026-08-28-covariance-kernel-M1-fulman-stein-finite-n.md: those theorems bound a distribution's distance from the normal law, not the sign of a covariance. The live target is the explicit finite-n bound on rho_P and V_D/V_A (2026-09-04 audit, qou-k5r5). That proves only M_1 > 0, not the full inequality. 16 routes are recorded as failed, and no new one was found. Next step: qou-k5r5.

## 2026-12-26 — literature pass for the h315 ratio route (thread "Finish Δm_np and β-decay readout PRs")
Target restated: a rigorous C ≤ 2.66812 in |m − m_∞| ≤ C n^{-1/2}, for n ≥ 79 (n ≤ 78 is certified exhaustively), with m = ρ_P − √(V_D/V_A). The ratio route needs about 0.0659 of that budget (docs/audits/2026-09-04-covariance-kernel-M1-k5r5-ratio-route-is-the-target.md).
Checked, none of them gives an explicit finite-n constant for Var(Σ|c|) or for the ratio V_D/V_A:
- Fulman, arXiv math/0305423 (Stein, exchangeable pair): proves an error term for the character ratio on transpositions, which is Σc / C(n,2). Σc is a polynomial statistic. Σ|c| is not.
- Fulman, arXiv math/0503227 (inductive Berry–Esseen): rate n^{-1/2} for the same character ratio. It bounds a distribution distance, not a variance remainder for a kinked linear statistic.
- Tolmachov, arXiv 1202.1806: precise asymptotics of the variance of descents on a growing interval. Asymptotic only, no finite-n constant. Not held in library/.
Why polynomial-function theory does not close it: Plancherel expectations of polynomial functions on diagrams (Kerov–Olshanski) are exact polynomials in n. |c| is not one, and its kink is the edge term qou-tvok has to handle.
Status: the conjecture is OPEN. The bean goes back to todo: no next step can be done this session. No new mechanism. The next real step is still qou-tvok's explicit edge-term constant.
