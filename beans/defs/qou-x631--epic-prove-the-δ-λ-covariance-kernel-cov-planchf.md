---
# qou-x631
$schema: bean/1.0.0
title: Prove the Δ_λ covariance kernel Cov_Planch(f^λ,Σc²)≤0
status: todo
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-18T19:55:42Z
updated_at: 2026-12-27T12:26:46Z
parent: b9cj
---

## Goal                                                                     
                                                                            
Prove cov(k) = Σ_{λ⊢k} (f^λ)³ (Σ_□c(□)² − C(k,2)) ≤ 0 (⇔                    
T₃(k)=Σ_λ(f^λ)²χ^λ(3-cyc) ≤ 0 ⇔ Cov_Planch(f^λ, Σc²) ≤ 0) — the sole open   
input of the Δ_λ super-exp growth bound (WstdSuperExpBound.lean, via        
DeltaLambdaDReduction.D_of_T3_nonpos, sorry-free). Growth bound ⇒ k(A)=O(log
A) (GAP-A-3). Carried as YoungDiagramKernel.covariance_kernel_conjecture    
(§3b                                                                        
open).                                                                      
                                                                            
## Status                                                                   
                                                                            
• **Phase 0 (done, #3939/#3959/#3998):** reduction (D)→kernel; free-cumulant
framing Σ̂₃=R₄+R₂,                                                           
E_Planch[R₄]=−k; sorry-free Lean reduction; verified k≤40; faithful Lean    
statement.                                                                  
• **Phase 1 (done, #4008):** eliminated (1) holonomic recurrence (not P-    
recursive, k≤28);                                                           
(2) β-monotonicity (E_β[C₂] increases 4→5).                                 
• **Phase 2 (done, THIS branch):** eliminated (3) sub-family sign-          
definiteness (two-row flips + at                                            
k=6, hook at k=4); (4) Murnaghan–Nakayama peeling                           
(B(ν)=Σ_{λ/ν=BS₃}(−1)^ht(f^λ)² first >0 at the                              
self-conjugate staircase ν=(3,2,1), k=9); (5) no tabulated closed form (both |
T₃|,|cov| OEIS-absent                                                       
through k=18). Pinned R₄=3ω₃−k affine (not a new lever), Lean-carried sorry-
free (r4WeightedSum_eq).                                                    
• **Phase 3 (open):** Śniady genus expansion on the (f^λ)³-biased measure.  
Obstruction: f^λ is the                                                     
exponential DIMENSION, not a bounded character ratio ⇒ Kerov-               
CLT/Ivanov–Olshanski not direct.                                            
                                                                            
## Coordination                                                             
                                                                            
• DEPENDS on Specht/S_n Lean epic sp00 + #4110/#4114/#4126 for any Lean     
proof of the kernel.                                                        
• Feeds Δ_λ vector V5 of keystone map #4058; growth bound = GAP-A-3         
magnitude leg behind binding                                                
B_gate work (#4132/#4135/#4136).                                            
• Phase-3 lead: RSK form T₃=Σ_{w∈S_k}χ^{sh(w)}(3-cycle) + Śniady genus      
expansion; or a bespoke                                                     
second-moment identity for Cov_Planch(f^λ, Σ_3).                            

---

## Independent numerical cross-check (2026-08-15, session claude/lake-eviction-guard-rhok-drain)

A from-scratch implementation — partitions, hook-length `f^λ`, and `χ^λ(3-cyc)` by
Murnaghan–Nakayama over beta-numbers, exact integers throughout, sharing no code with the
epic's own producers — **reproduces T₃(k) < 0 for every k in 3..22**:

    k= 3  -2            k=10  -19676288           k=17  -3739005858421579852
    k= 4  -2            k=11  -536156728          k=18  -221652176124179610176
    k= 5  -16           k=12  -15073599368        k=19  -14586861263905671449384
    k= 6  -260          k=13  -506810488304       k=20  -1105899474864697741281712
    k= 7  -2336         k=14  -22172234503696     k=21  -95873425397284134999878528
    k= 8  -28792        k=15  -1192602485739392   k=22  -8966772758189897492158683680
    k= 9  -632972       k=16  -66317362326945680

This is a **weaker range** than the epic's own k ≤ 40 and adds no new mathematics; its only
value is that it is a second, independent code path agreeing with the first, so a bug in the
original verification would have to be reproduced coincidentally. Recording it because the
sign of T₃ is load-bearing for the whole epic.

**No new approach.** The route this session was building toward — FKG/Harris on the dominance
lattice, via the observation that E_Planch[Σc²] = C(k,2) exactly — is already recorded AND
ELIMINATED in docs/audits/2026-07-24-covariance-kernel-interval-fkg-reframing.md, which
carries the k=8 log-supermodularity counterexample (λ=(4,2,1,1), μ=(3,3,2): 3780 > 3136) and
the correction that C₂ and Σ ln h are U-shaped rather than dominance-monotone. Reached the
same wall from a different direction and stopped at it; the corpus-grep checklist is what
caught that this was a closed item rather than an open one.

## 2026-09-08 coordination: same kernel as qou-k5r5, qou-o6ov, qou-za3q, qou-omr7

Audit docs/audits/2026-09-08-l2-1ppq-research-program-gaps.md §6.3 item 1 / §7.3 C2: `k5r5` (99 commits, 08-21 → 09-08) and `o6ov` (99 commits, 08-30 → 09-05) both work the odd-moment / Magnus `tr(ρ_λ Ω₂)` kernel, and before this note there were **zero** cross-citations among k5r5 / o6ov / x631 / za3q / omr7 (measured 2026-09-08 by grepping each body for the other four ids). Shared ledger: epic `qou-x631`, now parent of the other four. Roles — x631: epic, Cov_Planch(f^λ, Σc²) ≤ 0 / T₃(k) kernel; k5r5: M₁ > 0 (first odd moment), all-n proof OPEN, identity Lean-proved; o6ov: does |tr(ρ_λ Ω₂)|/dim decay in b across the ≤2-row column (open mathematics, rescoped 2026-09-05, PR #6822); za3q: Magnus-Ω₂ probes use the Plancherel weight y_λ, 91 % of their work on shapes tr_M annihilates; omr7: Magnus probes' d_q was the hook product, weight inverted (4 files, PR #6442). Statuses are unchanged by this note; a result landing on any of the five should be cited in the other four.
(x631 is the shared ledger; the four are its children as of this note.)


## Cross-citation from qou-za3q (2026-09-11): the A=4 Magnus sign is measured

Per the 2026-09-08 coordination note on qou-za3q ("a result landing on any of the
five should be cited in the other four"), this is such a result.

`he4_magnus_omega2_sign_sparse_probe.py`, 77/77 partitions of H_12, max dim 7700,
28661s:

    P_total(A=4) = 34.1260272853576529271380692762741452981457684651471317452205
    sign = +1    control (rho = I) = 0.0 vanishes    33+/42-    sign_flip_vs_A3 = False

Sign map across the light nuclei: A2 = -1, A3 = +1, A4 = +1. There is exactly ONE
sign change in A = 2,3,4 and it sits between the deuteron and the triton, NOT at
the alpha particle.

Load-bearing for anyone reading the older framing: the he4 probe's docstring
asserted "A=3: P<0, NO flip vs A=2" and that premise had propagated into its
GENERATED VERDICT string. It is false — A=3 is +2.4701927, confirmed by the
committed witness and a fresh 30/30 re-run. Fixed under qou-rfhj. If any of the
five beans reasons from "negative through the deuteron and triton", that premise
is stale.

scope-(a): a dimensionless SIGN datum. NOT a MeV (the Delta_lambda magnitude gate
is open and untouched), NOT a physical binding-sign assertion (qou-v7ro / #6077,
cited not re-derived). The total is a weighted sum of mixed-sign terms (33+/42-).



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-09-11 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.



Former title (before 2026-10-04, when this became a story under a programme epic): EPIC: prove the Δ_λ covariance kernel Cov_Planch(f^λ,Σc²)≤0


## Round 82 Execution Note (2026-11-17T10:13:44Z)

- **Status**: `in-progress` (PR awaiting merge; no unilateral closure).
- **PR**: [`litlfred/qou#8294`](https://github.com/litlfred/qou/pull/8294) (`feat/qou-b9cj-ck2w-k5r5-ndt5-x3iv-x631`, HEAD `22907bca8b5dd626221c15ea2658a1f14545c5be`).
- **Lean Module**: `folio/quantum-observable-universe/lean/QOU/QBeta/PretzelSymmetryAdaptedGradingAndSubstrateBranchBrick.lean` (wired into `QOU.lean`, compiled with Lean 4.24.0, 0 findings across all 7 static Lean audits).
- **80-dps Probe & Witness**: `computations/probes/pretzel_symmetry_adapted_grading_and_substrate_branch_brick_probe.py` & `computations/probes/pretzel-symmetry-adapted-grading-and-substrate-branch-brick.witness.json` (`scriptCommitSha = caec3a2639d9338bfaf9aa9d455a0ab97b427071`, `scriptHash = 428700c5c7bd`, `outputHash = 27ee54e84b99cf035202cc1272490bd167d1f4ad8e861ae3bd043848cca760e3`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8294, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

**Review before closing:** a main commit subject names this bean with a closing word (2026-07-25: "attack(deltalambda covariance qou-x631): PROVED even hook-power moment positivity"). The work may be partly or fully done. Read the bean before you close it.

## 2026-11-22: one-step branching recursion is tautological; an exact level-shift reformulation (wave-2 covariance-kernel-revn, session_01Qmmkt8qREoAzcE1YKVx5nz)

Scope (a): a method elimination plus an equivalent form. No status change; the kernel stays open.

Write D(m) = Σ_{Λ⊢m} (f^Λ)³ X(Λ), X = Σ_□c² − C(m,2) (so D(m) ≤ 0 is the kernel). Split one factor of (f^Λ)³ by f^Λ = Σ_{λ↗Λ} f^λ and the other two by the transition measure p_λ(□) = f^{λ+□}/((k+1)f^λ), k = m−1:

    D(k+1) = (k+1)² Σ_{λ⊢k} (f^λ)³ [ s(λ)·X(λ) + Q(λ) ],   s = Σ_□ p_□²,   Q = Σ_□ p_□²(c_□² − k) = Cov_{p_λ}(p, c²)

(uses only Kerov's E_{p_λ}[c²] = k, exact for every λ). Checked as an exact integer identity (Fraction arithmetic) for 2 ≤ k ≤ 15.

Why it gives nothing new: the first term closes back on D(k+1) by the co-transition identity Σ_{□ removable} f^{Λ∖□} c(□)² = f^Λ (3Σc²(Λ) − C(m,2))/m, which gives Σ_λ f^λ X(λ) over λ↗Λ = ((m−3)/m)·f^Λ X(Λ). Hence Σ_λ (f^λ)³ s X = ((m−3)/m³) D(m), and the recursion collapses to the identity

    D(k+1) = ((k+1)³/3) · Σ_{λ⊢k} (f^λ)³ Q(λ).

So the kernel at level k+1 is equivalent to E_{(f)³, level k}[ Cov_{p_λ}(p_□, c_□²) ] ≤ 0: the atoms of the transition measure that carry more mass sit at smaller |content|, on average under the dimension-cubed measure.

Two checks on whether this form helps:
- Pointwise Q(λ) ≤ 0 is false. First failure λ = (2,1) at k = 3; there are failures at every k from 6 to 15 (none at k = 4, 5), led by staircase-like shapes ((3,2,1), (4,3,2,1), (5,4,3,2); 18 shapes at k = 15).
- No first-order (limit-shape) sign. A semicircle heuristic (p_□ ∝ density) would give E_{p²}[c²] ≈ (4/5)k, a sign at leading order. Measured: E₃[Q]/E₃[s]/k = −0.085, −0.071, −0.058, −0.061 at k = 10, 14, 18, 22, decaying like k^{-1/2}, which is the fluctuation scale again. The transition-measure atoms are close to equal mass along the boundary, so the p²-tilt is a second-order effect, the same wall as every route in the epic synthesis.

Not formalised (it eliminates a route; formalising the co-transition identity is a sizeable Young-diagram build). Probe script kept outside the repo; rerun is a 60-line exact enumeration.

## 2026-11-22: applicability review (owner instruction 21:27Z; session_01Qmmkt8qREoAzcE1YKVx5nz)
Verdict: APPLIES. Premises: Plancherel measure f^2/k!, contents c, the 3-cycle character. No anchor, no z, no word, no colour. Checked against owner-rulings.md rows 2026-11-15..22 (gamma-gamma rule, convention D, b = -qX on colour singlets, strand colour, photon norm, block U(1)_em charge, jet-prolongation Frobenius drop): none touches it. Consumer still on main: WstdSuperExpBound.lean and DeltaLambdaDReduction.lean (D_of_T3_nonpos); the 2026-11-22 jet-prolongation ruling (row 104) is about T(A) in prop:jet-prolongation, not the GAP-A-3 tower weight. Open conjecture; stays open (rule 13a).

## 2026-11-27: square-law inverse + large-tilt obstruction (PR #9757, session_01VQDpPgJRT1LXn57NpaDLVw)
- NEW exact form: cov(n)<=0 iff [3-cycle]Q^{-1}<=0, Q=(1/n!)sum_x x^2 (Q acts on V^lambda by 1/f^lambda; Frobenius-Schur indicator 1). Checked in the class algebra n=3..7 with zero shared code. phi(s)=[sigma]Q^{-s}: phi(1)=kernel, phi'(0)=A2.
- ELIMINATED (structural, Lean decide): "[sigma](e-Q)^m<=0 for all m", i.e. any tilt-uniform or increasing-psi(f) argument. Large-tilt sign = omega_3 at the max-dim shape: +3 at n=18, +1 at n=26; Cov(omega_3,f^s)>0 for s>362.94 at n=18. Lean: HeckeTemperleyLieb/YoungDiagramKernelLargeTilt.lean, not_forall_tiltedSum_nonpos.
- A proof must use s=1 or a bounded s-window. Audit: docs/audits/2026-11-27-covariance-kernel-square-law-inverse.md.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Δ_λ / Plancherel and hook combinatorics (card G3, park).



## 2026-12-27 07:10Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations': prove T₃(k) ≤ 0 for all k, or find the first k where it fails.



## 2026-12-27 07:21Z no longer blocks GAP-A-3
Not proved and not refuted: T₃(k) is negative for every k from 3 to 46 (exact run), and no new route was found beyond the 16 already eliminated. The premise is out of date: the growth bound does not need T₃ ≤ 0. QOU.Mass.WStd.wStd_sq_lower proves k!/(81·2^k) ≤ w_std(k)² for every k ≥ 3, with standard axioms only, and prop:tower-geometric-lower-bound already uses it. litlfred/qou#20489 corrects the comments in four Lean files and changes no code. An owner card asks whether to park the sign question (recommended), try the log f version, or keep going.



## 2026-12-27 11:03Z
The owner picked the logarithm route for the T₃ sign. 'Prove so(N) and sp(N) braid relations' takes it after opening today's approved PRs.



## 2026-12-27 12:27Z logarithm route (owner's pick): no proof; parked
# T₃(k) ≤ 0, logarithm route (owner picked "Try the logarithm version first", 2026-12-27)

Plancherel measure P on partitions λ of n, x(λ) = 2Σc² − n(n−1) (proportional to the 3-cycle character ratio, E_P[x] = 0).
T₃ is n!·Cov_P(f^λ, x); the log version asks Cov_P(log f^λ, x) ≤ 0.

Findings (exploration only, not proof):
- Cov_P(log f, x) < 0 for 3 ≤ n ≤ 40 (floating point), roughly −0.87 n. Script: /mnt/project-files/first-odd-moment/logcov.py.
- log f = log n! − Σ_k N_k log k, N_k = number of boxes with hook length k. Exact values of Cov_P(N_k, x)
  (script nk.py, n ≤ 22) have mixed signs in k, so no termwise argument.
- Abel summation: Cov(log f, x) = −Σ_j log(j/(j−1)) Cov(N_{≥j}, x). The tails Cov(N_{≥j}, x) are also negative
  for some j at n = 6, 8 and every n from 10 to 22, so that route fails too.
- The exact method that proved M₁ (operators U, D and content generating functions) needs a polynomial in the
  contents; log of hook lengths is not one, so it does not apply.
Conclusion: no proof by this route; even a proof would not give the sign of T₃ itself. Recommend parking.
