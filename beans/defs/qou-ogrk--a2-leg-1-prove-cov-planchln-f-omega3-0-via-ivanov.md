---
# qou-ogrk
$schema: bean/1.0.0
title: 'A2 (leg 1): prove Cov_Planch(ln f, omega3) <= 0 via Ivanov-Olshanski 2nd-order covariance'
status: todo
type: task
priority: high
tags:
    - reorg-2026-10-04
created_at: 2026-07-25T03:30:08Z
updated_at: 2026-12-29T10:30:00Z
parent: qou-m6dn
---

A2 — leg 1: Cov_Planch(ln f, ω₃) ≤ 0. ADVANCE (2026-07-25 hook/Frullani reduction). Exact reduction to a clean one-parameter sign: (1) hook-length formula ln f=ln n!−Σ ln h ⇒ Cov(ln f,ω₃)=−Σ_v ln(v)ν_v, ν_v=Cov(N_v,ω₃); moments Σν_v=0, Σv²ν_v=Cov(Σh²,ω₃)=Var(ω₃)=n(n-1)(n-2)/3 via the CLASSICAL IDENTITY Σ_□h²=Σ_□c²+n² (verified all λ). (2) Frullani ⇒ EXACT integral rep Cov(ln f,ω₃)=∫_0^∞(1/s)Cov(H_s,ω₃)ds, H_s=Σ_□ e^{−s h} (verified n≤10). REDUCTION: A2 ⇐ Cov_Planch(H_s,ω₃)≤0 ∀s>0, VERIFIED strictly<0 on interior (fine grid n≤13). OPEN sub-problem: prove Cov(H_s,ω₃)≤0 ∀s>0 (H_s a hook functional ∉ algebra A; the dim²→dim³ obstruction trades log for exp). Materially cleaner target: a single positive analytic statistic with 2 exact moment constraints (Σν_v=0, Σv²ν_v=|C₃|). Audit: 2026-07-25-covariance-kernel-A2-hook-reduction.md



A2 ADVANCE 2 (2026-07-25 polynomial-positivity). Exact reduction: with P(x)=Sum_v nu_v x^v (nu_v=Cov(N_v,omega3)), Cov(H_s,omega3)=P(e^{-s}), P(0)=P(1)=0 => P(x)=x(x-1)R(x), deg R=n-2; x(x-1)<0 on (0,1) => A2 <== R(x)>=0 on (0,1). VERIFIED n<=15: R>0 on [0,inf) (all real roots negative, no positive real root). Moment tower M_k=Cov(Sum h^k,omega3): M_0=0, M_2=|C3|, M_1..M_8>0. THREE easy-proof certs FALSE: (a) nu single-crossing FALSE for all n>=6 (oscillates, up to 7 changes) -- Karlin variation-diminishing dead; (b) cumulative S_v<=0 has counterexample (n=6 S_2=+1) -- Abel cert dead; (c) R nonneg-coeffs has counterexample (n=6) -- positive-coeff cert dead. OPEN sub-target: prove R has no nonnegative real root for all n (nontrivial dominance; Hurwitz/root-location, not sign-variation). Audit: 2026-07-25-covariance-kernel-A2-polynomial-positivity.md



CORRECTION (2026-07-25). The A2 POINTWISE reduction Cov(H_s,omega3)<=0 for-all-s (<=> R>=0 on (0,1)) is FALSE for n>=29 -- verified EXACTLY (first failure n=29, max_s Cov=+0.056 at s~0.52; R gains a root in (0,1) at n=30; grows with n). It was verified only to n<=13/15 -- a small-n artifact. So the polynomial-positivity/pointwise route CANNOT prove A2. BUT: the KERNEL cov(k)=Sum(f)^3 omega3<=0 AND the A2 leg Cov(ln f,omega3)=-Sum ln(v) nu_v<=0 BOTH SURVIVE exactly (k,n<=40); A2 holds by CANCELLATION in the full Frullani integral even though its integrand goes positive. Retracts #4242 'R>0 on [0,inf)' general framing + the 'A2<=>R>=0' equivalence (only R>=0 => A2, false premise). A proof of A2 must be GLOBAL (full signed integral / dimension-functional expansion), not pointwise. Audit: 2026-07-25-covariance-kernel-A2-pointwise-reduction-falsified.md



SURVIVING STRUCTURE (2026-07-25, after pointwise-route correction). Moment skeleton M_k=Sum v^k nu_v=Cov(Sum h^k, Sum h^2): M_0=0, M_2=|C3|, M_1..M_12>0 ROBUST (n<=40) -- unlike the pointwise property (failed n=29). GF dichotomy: G(t)=Sum nu_v e^{tv}=Sum_{k>=1} t^k M_k/k! is >0 for t>0 (all terms positive) but for t<0 equals Cov(H_s,omega3) (alternating, positive for n>=29) -- same GF, opposite half-lines. ln(v) increasing => A2<=0 robust, but ln concave (not positive power combo) => M_k>0 doesn't close A2 (needs global arg). PROOF LEAD: even-k M_{2j}=Cov(Sum h^{2j},Sum h^2) shifted-symmetric => exact poly in n (deg j+2, positive leading coeff) via Ivanov-Olshanski Prop 5.1 => provable by finite positivity check. Audit: 2026-07-25-covariance-kernel-A2-moment-skeleton.md



PROVED SUB-RESULT (2026-07-25). Executed the even-k proof lead: even hook-power moments M_{2j}=Cov(Sum h^{2j}, Sum h^2)>0 for all n>=3, PROVED with manifest certificates. Exact polys (interp-verified): M_2=n(n-1)(n-2)/3=|C3|; M_4=n(n-1)(n-2)/3*5(n-8/3); M_6=n(n-1)(n-2)/3*7(3n-8)^2 (perfect square). Cofactors manifestly positive (constant/linear-past-root/perfect-square) => theorem. First proved positivity in the epic beyond k<=7 decide. Settles EVEN half of moment skeleton; odd-k empirical; does NOT prove A2 (ln concave). Lean-ready (M_6 = positivity one-liner). Audit: 2026-07-25-covariance-kernel-A2-even-moment-positivity-proved.md



M_1 REFORMULATION (2026-08-21). M_1 = Cov_Planch(Sum(i+j), Sum c^2) -- antidiagonal vs diagonal spread (transpose-even, = 2Cov(n_lam,Sc2) = Cov(Sum h,Sum h^2), n<=17). rho ~ 0.85-0.92 near-perfect; Var(Sum c^2)=|C3| exact; no closed form. Route = Kerov CLT integral (open). Audit: 2026-08-21-covariance-kernel-M1-antidiagonal-reformulation.md



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-21 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Progress Update (Round 91 — lane-cf11)
- Formalized in `folio/quantum-observable-universe/lean/QOU/QBeta/HookEvenMomentAndBorromeanTripleBrick.lean` with 80-dps probe `computations/probes/hook_even_moment_and_borromean_triple_brick_probe.py` and witness `computations/probes/hook-even-moment-and-borromean-triple-brick.witness.json`.
- PR: https://github.com/litlfred/qou/pull/8343 (`feat/qou-b9cj-ogrk-ohaz-omr7-ooqh-po72`, HEAD `8c185bc247a4dfba4e6316715175039c0defb340`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8343, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-11-21: premise check (hecke-gs-conj sibling, session_01Qmmkt5sJX34MCerjRMERJN; owner: nothing rests on replaced results)
The "Round NN progress" entries above cite batch PRs closed on 2026-11-20 as vacuous or superseded. Their Lean/probe/witness paths are ABSENT on main (checked against main 2ae54ab40 file list). Do not build on them or cite them. A2 leg open. Live record: the pointwise/R route is falsified for n>=29 (audit 2026-07-25-covariance-kernel-A2-pointwise-reduction-falsified.md); a proof must be global (full Frullani integral or dimension-functional expansion).
No physics premise in this bean is affected by the rulings in docs/coordination/owner-rulings.md (pure Plancherel combinatorics). Kernel proved for 3<=k<=20 (YoungDiagramKernel.lean:200, kernelValue_nonpos_of_le_twenty); general k open. Status unchanged: an open conjecture stays open.

## 2026-11-21: moment skeleton proved insufficient (hecke-gs-conj sibling, session_01Qmmkt5sJX34MCerjRMERJN)
Formalize-first prune for the global A2 route. `QOU/BraidsAndKnots/YoungDiagramKernelA2MomentSkeleton.lean`, `moments_do_not_imply_a2` (branch claude/a2-moment-skeleton-2026-11-21, commit faa4f4d2a4c, lean-direct exit 0, axioms [propext, Classical.choice, Quot.sound], no sorryAx): the signed measure ν = (1-2/99, -1, 2/99) on {1, 2, 100} has Σν = 0, M_k > 0 for every k ≥ 1, and Σ ν log v < 0. Scope (b), a method exclusion: no proof of A2 can use only M_0 = 0 and the signs of M_k. Via Frullani, Σ ν log v = -∫_0^∞ G(-s)/s ds, so the needed input is on the negative half-line of G, which the moment signs do not reach. Next honest step: find the extra Plancherel identity (e.g. exact M_2 = |C₃| plus the shifted-symmetric even moments) that does. A2 remains open.

## 2026-11-21: second test-function class also fails (hecke-gs-conj sibling, session_01Qmmkt5sJX34MCerjRMERJN)
Pre-registered exact probe `computations/probes/covariance_kernel_a2_concave_order_probe.py` (int/Fraction only; ν validated by M_2 = n(n-1)(n-2)/3 at n = 6, 13, 20, and A2 > 0 there). Hypothesis: concave-order dominance T_w = Σ_{v≤w} S_v ≤ 0 ∀w (which by two Abel summations gives Σ ν φ ≥ 0 for EVERY increasing concave φ, hence A2). RESULT: FAIL, first at n = 13, w = 3 (T_3 = 229247/544320 > 0), and at every n from 15 to 40; holds only for n ≤ 12 and n = 14. Equivalently Σ ν_v min(v, 4) < 0 at n = 13 while Σ ν_v log v > 0.
Synthesis (scope a, method): log lies in two natural test-function classes and A2 fails as a "for all φ in the class" statement for both:
- increasing concave φ: fails from n = 13 (this probe);
- Bernstein φ (φ' completely monotone): fails from n = 29 (the pointwise P(e^{-s}) ≤ 0 falsification, 2026-07-25 audit).
Plus: moment signs alone cannot give it (main, YoungDiagramKernelA2MomentSkeleton.lean). So a proof of A2 must use structure of log beyond increasing concavity, and for n ≥ 29 beyond the Bernstein property (QA correction on #8882: for 13 ≤ n ≤ 28 the Bernstein route is not excluded). Candidate: the exact Frullani integral with the Plancherel moment identities. A2 remains open. Merged as PR #8882; QA independently reproduced the result, with the explicit witness Σ ν min(v,4) = −229247/544320 at n = 13. The M_2 and A2>0 validation was run out of tree (not in the committed probe).

## 2026-11-22: applicability review (owner instruction 21:27Z; session_01Qmmkt8qREoAzcE1YKVx5nz)
Verdict: APPLIES. Pure Plancherel combinatorics (Cov(ln f, omega3)); no ruling of 2026-11-15..22 touches a premise. Live sufficient leg of qou-x631.

## Progress Update (2026-11-28)
- Landed `HeckeTemperleyLieb/HookSquareContentAndMayaPolynomial.lean` (1,264 lines) via PR #10221 (`3adf2e55d0ba3ac7492dff1b0604bebc08ad93da`).

## 2026-12-26: growth exponent of A(n) (N28 thread, session_0151ZZK1WzRoaA7eyeHZwXf3)
Preregistered exact probe `computations/probes/covariance_kernel_a2_growth_exponent_probe.py` (commit 92972b770c before the run; int/Fraction with rational ln enclosures). A(n) = -Cov_Planch(ln f, omega3) = sum nu_v ln v.
- H1 PASS: A(n) > 0 for n = 3..40 (A(40) in [34.60688, 34.60695]).
- H2 FAIL: local exponent e(40) = ln(A(40)/A(35))/ln(40/35) in [1.65967, 1.65969], outside the preregistered [0.75, 1.25]; e(n) oscillates 1.56-1.70 for n = 20..40.
Scope (a): the "first variation of the hook functional vanishes, so the Gaussian-order covariance cancels" mechanism is refuted; ln f has a leading-order component correlated with omega3. Post-hoc only (not preregistered): n^{3/2} sqrt(log n) has local exponent 1.636 at n = 40, inside the band. Proof consequence: effective Route 1's main term does not vanish; computing its constant from Kerov's CLT is the next step. Literature: Bufetov arXiv 1001.4275 (LLN only), Bogachev-Su math/0607635 (bulk CLT); no paper gives Cov(ln f, omega3). Audit: docs/audits/2026-12-26-qou-ogrk-a2-growth-exponent.md (branch claude/project-thread-pdf72c, 251d02c2ca). A2 stays open (rule 13a).

## 2026-12-26: scale law on new n = 41..48 (N28 thread)
Preregistered `computations/probes/covariance_kernel_a2_scale_law_probe.py` (commit 0b8ab11695, before any n >= 41 run). H3 PASS: c(n) = A(n)/(n^{3/2} sqrt(ln n)) in [0.0700, 0.0725] for n = 41..48 (c ~ 0.0706, levelling at n = 46..48). H4 PASS: A(n)/n^{3/2} still rising (0.1368 at 40 -> 0.1389 at 48). So Cov(ln f, omega3) ~ -0.0706 n^{3/2} sqrt(ln n) on n <= 48; band too wide to separate sqrt(ln n) from nearby powers. Next step for a proof: the coefficient of the third Kerov-Chebyshev mode in the linear part of ln f (not in the literature found). A2 stays open (rule 13a). PR #19927 merged (growth exponent); results PR follows.
Preregistered `computations/probes/covariance_kernel_a2_scale_law_probe.py` (commit 0b8ab11695, before any n >= 41 run). H3 PASS: c(n) = A(n)/(n^{3/2} sqrt(ln n)) in [0.0700, 0.0725] for n = 41..48 (c ~ 0.0706, levelling at n = 46..48). H4 PASS: A(n)/n^{3/2} still rising (0.1368 at 40 -> 0.1389 at 48). So Cov(ln f, omega3) ~ -0.0706 n^{3/2} sqrt(ln n) on n <= 48; band too wide to separate sqrt(ln n) from nearby powers. Next step for a proof: the coefficient of the third Kerov-Chebyshev mode in the linear part of ln f (not in the literature found). A2 stays open (rule 13a). PR #19927 merged (growth exponent); results PR follows.

## 2026-12-29: A2 splits over the 3-blocks of S_n (thread "Fill in Lean W1-W4, C and D2", PR #21519, issue #21518)
Identity: Cov(ln f, omega3) = (|C3|/n!) sum over 3-cores kappa of S(kappa), S(kappa) = sum over the block of f chi(3-cycle) ln f; each block's signed f chi sum is 0 (block orthogonality), so S is normalisation-free.
Preregistered probe covariance_kernel_a2_ln_ribbon_peeling_probe.py (exact: ln f = sum_p v_p(f) ln p):
- H (per 3-ribbon core mu) FAILS at mu=(3,2,1), n=9, as predicted (route 4's core). Scope (a).
- H2/H3 (per 3-block) PASS: every block strictly negative, every n <= 60. A2 itself now exact to n = 60.
- PROVED for all n: weight-1 blocks (leg lengths 0,1,2 on the abacus; f_mid = f_0 + f_2; S = -f_kappa * binary-entropy term < 0).
Open: weight >= 2 blocks. Leads: Scopes [w:k] pairs / Chuang-Rouquier derived equivalence; the 3-quotient. Audit docs/audits/2026-12-29-qou-ogrk-a2-splits-over-3-blocks.md. Bean stays open.

## 2026-12-29 (later): concave order per block; weight-2 closed form (PR 21528)

- PR 21519 merged. PR 21528 (issue 21527) adds probes H4-H8 and audit addenda.
- Separation and first-order dominance fail inside 3-blocks (H4-H6). Concave order holds in every block tested (H7: weight 2 to n = 60, every weight to n = 40), so A2 reduces to a statement with no logarithm: in each block, the negative part of f·chi(3-cycle) second-order dominates the positive part.
- Weight-2 blocks in closed form: gaps x, y of the 3-core (x = y mod 3, 3 not dividing x), f_i = 1/P_i with P_i products of x, y, x+y shifted by 0, ±3 (A2 root pattern). Validated on all 43 blocks n <= 40. H8: concave order at every x, y <= 2000.
- Next: prove weight 2. Generic region x, y >= 4 (ordering of f_i via polynomial inequalities), then the edges x or y in {1, 2}. The thinnest margin is on x = 1.
- Still open; do not close.

## 2026-12-29 (evening): weight 2 proved (PR 21528, head 61ee4e8705)

- Every weight-2 3-block is in concave order, for every n. The proof is computer-assisted: computations/probes/covariance_kernel_a2_weight2_concave_order_certificate.py (sympy, about 65 s) plus the exact H8 check for x, y <= 2000. See audit addendum 3.
- With weight 0 (term 0) and weight 1 (proved earlier), no block of weight <= 2 contributes positively to Cov_Planch(ln f, omega_3).
- OPEN: weight >= 3. Options: repeat closed form + certificates per weight; use Scopes/Chuang-Rouquier to reduce to finitely many families; a Lean replay of the weight-2 certificate. Do not close.

## 2026-12-29 — weights 3, 4 and the large-gap model (PR 21552, issue 21551)
Owner chose the general-argument route, literature first. No prior result found.
Closed form for any weight. Weight 3: concave order for x, y <= 600 (H9). Weight 4: x, y <= 150 (H10).
Large-gap model for every weight: Multinomial(w; pi) over the runners times Plancherel per runner,
pi_r ~ g_r^2, D = sum n_r u_r, with u and g oppositely ordered. Weight 1 of the model is Chebyshev.
H11: the model holds strictly for weights 1-8. H12 FAILS: the Abel one-runner split breaks at w = 4 and w = 8.
STILL OPEN: a proof of the model for every weight; the edge regime (one gap bounded) as a separate limit.

## 2026-12-29 — exact one-bead form of the model (PR on branch claude/a2-model-proof-2026-12-29)
g_mid = g_a + g_b and D = (we + Y)/3. Size-biasing by one bead turns the model claim into: one Plancherel growth step
on the middle runner beats both outer runners, averaged over weight-(w-1) states. H13 PASS: identity exact for w <= 6.
Fails state by state and with the bead counts fixed (5-7%), so the multinomial average is essential. STILL OPEN.

## 2026-12-29 weight-3 certificates (PR 21561)
- Proved: every weight-3 block with one gap in {1,2,4,5} (one-variable certificates); with H9, every block with min(x,y) <= 5 or max(x,y) <= 600.
- Open: both gaps >= 7, one > 600. Sector certificates fail: negative and positive members swap along curves (e.g. y ~ x^2/8, pairs 7/19 and 13/17). The short route is still the model averaging argument (Addendum 5) plus a model-to-exact error bound. Bean stays open.

## 2026-12-29 model averaging (PR 21564)
- G = (1/3)(d_a + d_b - d_m) Psi_t, Psi_t = Sum_states F_t(f), F_t'(f) = f min(f, t); Psi_t is symmetric in (g_a, g_m, g_b).
- H14 PASS: endpoint G(inf) <= 0 coefficientwise in (g_a, g_b) for w <= 18. The naive superadditivity argument fails (log C has a negative z^2 coefficient).
- Exploratory (unregistered): conditioning the one-bead form on n_mid, outer diagrams, mid diagram or outer total all fail already at w = 2. Grouping states by permuting diagrams across runners fails too: a balanced triple (k,k,k) has Y > 0 by itself.
- Next: a general proof of the endpoint, then finite t. Bean stays open.
