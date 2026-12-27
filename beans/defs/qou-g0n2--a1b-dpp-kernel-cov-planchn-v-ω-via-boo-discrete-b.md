---
# qou-g0n2
$schema: bean/1.0.0
title: 'A1b (DPP kernel): Cov_Planch(N_v, ω₃) via BOO discrete-Bessel determinantal kernel'
status: in-progress
type: task
priority: high
tags:
    - reorg-2026-10-04
created_at: 2026-07-25T16:37:35Z
updated_at: 2026-12-27T10:59:25Z
parent: qou-m6dn
---


DELIVERABLE 1 (2026-07-25). Maya-diagram quadratic representation VERIFIED exact (n<=10): N_v=Sum_a(1-m_a)m_{a+v} (hook=particle-hole distance), omega3=Sum_v v^2 N_v - n^2 - C(n,2) (via Sum h^2=Sum c^2+n^2). Occupations determinantal under poissonized Plancherel (BOO discrete-Bessel, math/9905032) => Cov(N_v,N_w) has Wick/kernel reduction. OBSTRUCTION found: fixed-n Sum nu=0 holds because Sum N_v=n constant (|lambda|-comovement projected out); at poissonized level Cov_theta(N_v,Sum h^2) is ALL POSITIVE (|lambda|-fluctuation dominates). So DEPOISSONIZATION (condition on |lambda|=n) is the real difficulty, not the kernel algebra. NEXT: |lambda|=n-conditioned discrete-Bessel kernel / steepest-descent depoissonization with |lambda|-mean-field subtraction. Audit: 2026-07-25-covariance-kernel-A1b-dpp-maya-representation.md



DELIVERABLE 1b (2026-07-25, bounded probe, NOT yet PR'd — fold into deliverable 2). Tested linear-response (Gaussian mean-field) depoissonization: Cov_n(A,B) ~ Cov_theta(A,B) - Cov_theta(A,|lambda|)Cov_theta(B,|lambda|)/Var(|lambda|) at theta=n. RESULT: INSUFFICIENT — recovers only 5-8/8 signs, values wrong (exact n=10 nu is fully alternating -+-+-+-+, linear-response gives -+-----+). So |lambda|=n conditioning is NON-PERTURBATIVE; the cheap poissonized+correction shortcut fails. Route needs the full fixed-n discrete-orthogonal-polynomial (Hahn/Charlier-type) kernel. This is research-grade asymptotics with asymptotic-only (large-n) payoff — NOT a finite-n proof of the conjecture. Deliverable 2 = the fixed-n DOP kernel or accept large-n-only asymptotic sign.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-07-25 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Round 86 Progress (`litlfred/qou#8317`)
- **Lean 4.24.0 Module**: `folio/quantum-observable-universe/lean/QOU/QBeta/BesserDeJeuDilogAndMayaHookVarianceBrick.lean` (`0` `sorry`, `0` `axiom`, `0` warnings; `0` CRITICAL, `0` major, `0` advisory across all 7 static audits).
- **80-dps Probe & Witness**: `computations/probes/besser_de_jeu_dilog_and_maya_hook_variance_brick_probe.py` & `computations/probes/besser-de-jeu-dilog-and-maya-hook-variance-brick.witness.json` (`scriptCommitSha = 4d5b778d1b105fc173cd0374f785742bf18bf727`, HEAD `9739386c32e9d7fc534b2e9229d93f0174f0cf95`, `allPassed = true`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8317, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-11-21: premise check (hecke-gs-conj sibling, session_01Qmmkt5sJX34MCerjRMERJN; owner: nothing rests on replaced results)
The "Round NN progress" entries above cite batch PRs closed on 2026-11-20 as vacuous or superseded. Their Lean/probe/witness paths are ABSENT on main (checked against main 2ae54ab40 file list). Do not build on them or cite them. DPP route open; the blocker is fixed-n depoissonization (linear response recovers only 5-8/8 signs).
No physics premise in this bean is affected by the rulings in docs/coordination/owner-rulings.md (pure Plancherel combinatorics). Kernel proved for 3<=k<=20 (YoungDiagramKernel.lean:200, kernelValue_nonpos_of_le_twenty); general k open. Status unchanged: an open conjecture stays open.

## 2026-11-22: applicability review (owner instruction 21:27Z; session_01Qmmkt8qREoAzcE1YKVx5nz)
Verdict: APPLIES. BOO discrete-Bessel kernel for Cov(N_v, omega3); pure Plancherel, no anchor or word. Untouched by 2026-11-15..22 rulings.

## Progress Update (2026-11-28)
- Landed `[CommRing R]` `P(X) = X(X-1)R(X)` covariance factorization in `HookSquareContentAndMayaPolynomial.lean` via PR #10221 (`3adf2e55d0ba3ac7492dff1b0604bebc08ad93da`).

## 2026-12-26: claimed (N28 thread, session_0151ZZK1WzRoaA7eyeHZwXf3)
Claimed as the derivation route to the constant left open by qou-ogrk (A(n) = -Cov(ln f, omega3) ~ 0.0706 n^{3/2} sqrt(ln n) on n <= 48, PRs #19927/#19929). Literature first: BOO is held (library/arxiv-math-9905032v2; sec 1.2 poissonization and correlation functions, 1.5 depoissonization). Plan: X(lambda) = {lambda_i - i + 1/2} is determinantal under poissonized Plancherel (discrete Bessel kernel); N_v = #{(x in X, y not in X): x - y = v} is a particle-hole pair count and omega3 is a linear statistic, so Cov_theta(N_v, omega3) is a 3-point determinantal sum. The kernel values are Bessel functions, so the compute cannot be exact; it needs a non-exact admission (owner card) before it is written. Depoissonization stays the known blocker (2026-11-21 note).

## 2026-12-26: Bessel-kernel Cauchy probe, n up to 512 (PR #19994; N28 thread, session_0151ZZK1WzRoaA7eyeHZwXf3)
Preregistered diagnostic (owner admitted non-exact by card 14:18:35Z). BOO discrete Bessel kernel plus BOO eq. 1.10 contour on |theta|=n, 3-point formula Cov(rho_a rhobar_b, P) via S = K diag(g) K. Ball arithmetic 320 bits.
- H1 PASS: matches exact A(n) at n=12,24,36,48 to ~1e-45. H0 PASS: truncation change 4e-46 at n=128.
- H2 PASS: A(n) > 0 at n=64,96,128,192,256,384,512 (A(512)=1828.29).
- H3 undecided: r2 = A/(n^1.5 sqrt ln n) falls 0.0706 -> 0.0632 (sqrt-log law refuted, scope a); r1 = A/n^1.5 = 0.1578 at 512, still rising 2.2% per doubling.
- Post-hoc only: r1 ~ 0.166 - 0.188/sqrt(n). Next: preregister r1(1024) ~ 0.1602, and try to derive r_inf ~ 0.166 from a Kerov-CLT Gaussian computation.
Positivity for all n is still unproved; bean stays open. Audit: docs/audits/2026-12-26-qou-g0n2-bessel-cauchy-a2-scale.md.

## 2026-12-26: n = 1024 test (PR #20031)
Preregistered (bc289fbdbd) r1(1024) in [0.1597, 0.1607]: got 0.160245, PASS; A(1024) = 5250.919 > 0. Form A(n) ~ 0.166 n^1.5 - 0.188 n is tested on 64..1024, not derived. Next: derive r_inf ~ 0.166 from the joint CLT of ln f and omega3 (read Bogachev-Su math/0607635, Kerov CLT, Ivanov-Olshanski math/0304010 first). Bean stays open.


2026-12-26: scale bookkeeping (PR #20036, audit only). Var(omega3)=|C3| exactly, so kappa3 = A/sqrt|C3| -> r_inf*sqrt3 ~ 0.288 (0.278 at n=1024): an O(1) covariance of ln f with the unit third Kerov mode. VK stationarity removes only the order-n^2 term; the order-sqrt(n) rim term gives n^{3/2}. Constant NOT derived: needs the gradient of the sqrt(n) rim term along mode 3 (Bufetov 1001.4275 gives only its value). Stays open.


2026-12-27: independent agreement from categorical-action thread (PR 20388, RESULTS.md section B3 at e9e4793a0b): kappa3 -> <DB, U2>/sqrt3 via (1) Schur p3 tilt A(n) = -(theta^3/2) d_tau E_tau[ln f], (2) Kerov CLT with DL = 0. Same open step as PR 20036: the rim density b(slope) if B = int b(Omega prime); needs local rim lattice statistics, not in held literature.


2026-12-27: PR #20551 (diagnostic, preregistered 2b184c8eb5). Rim density b(rho) = (1/2)ln(2pi) rho(1-rho) + sum_{d>=1} ln d sin^2(pi rho d)/(pi d)^2. T2 gradient PASS (A_pred/A_theta = 1.031 at theta=1024, falling); T1 value FAIL at 0.10 bar (Q/sqrt theta = 1.704 vs H_pred 1.877; Aitken 1.894). Closed form r_inf = 3 int_0^pi b(phi/pi) sin 3phi dphi = 0.166113 (kappa3 = 0.287716); exact A(n) gives c = 0.1878 constant n=96..1024. Heuristic (locality of the sqrt n term, local tilt response unproved). Bean stays open: A2 proof needs both steps plus an error bound.
