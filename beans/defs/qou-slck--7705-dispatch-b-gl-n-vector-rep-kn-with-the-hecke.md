---
# qou-slck
$schema: bean/1.0.0
title: '#7705 dispatch B: GL_n vector rep K^n with the Hecke R-matrix as a nondegenerate OS(z,t) datum; go to the trace'
status: completed
type: task
priority: normal
tags:
    - needs-worker
created_at: 2026-10-12T18:13:10Z
updated_at: 2026-12-26T16:03:46Z
parent: qou-59vq
---

Owner picks on #7705.

2026-10-12 progress (branch claude/oriented-skein-category-2026-10-11, PR #7705). All sorry-free, lean -DautoImplicit=false -s 65536 exit 0 against a shadow rebuild of the import cone; #print axioms = propext, Classical.choice, Quot.sound.
- QOU/OrientedSkein/Model/GLnRMatrix.lean: GL_n Hecke R-matrix on X = R^n in ModuleCat R, every n, CommRing with q*qi=1: quad, braid (YBE), crossing : HeckeCrossing; S_ne_smul_id (n>=2).
- GLnTrace.lean (go to the trace): weighted partial trace w_i = q^(n-1-i) qi^i is a LeftTrace; loop d with d(q-qi) = q^n - qi^n; curl q^n; ptr2_conj by weight conservation. markovFamily : MarkovTraceFamily R q qi (q^n * [n]^-1); markov_eq (uniqueness).
- GLnCrossCheck.lean: n=2, closure trace = SeminormalRep.wtrace (convention D, z_D = q^3/(q^2+1)) at every level.
- GLnDatum.lean (dispatch B): ExactPairing on R^n, sideways crossing computed, T = swap + A^-1 on diagonal (A triangular, det q^n), dim relation t = q^n, delta = [n]_q. datum : OrientedSkeinDatum q qi (q^n) [n]_q (R^n) (R^n).
- GLnLift.lean: glnFunctor = OS.lift datum; OS_cross_ne_smul: in OS(q,qi,q^n,[n]_q), n>=2, the crossing is not a scalar.
OPEN: (1) that the GLnTrace weighted partial trace equals the closure in OS(z,t) via the datum's cups/caps (trace compatibility of the lift) is not proved; (2) faithfulness of OS(z,t) -> ModuleCat on Hecke parts for m <= n not proved; (3) no comparison with TensorMarkovModel (Pres presentation, no bridge to SchurWeyl.Hecke).

2026-10-12 (cont.) Open items 1 and 2 CLOSED, sorry-free, axioms clean.
- Item 1, trace compatibility: Model/GLnClosure.lean closeD (cup eta, leftward cap T;eps, no braiding); closeD_datum_eq: closeD datum = qi^n * ptr(wt) (colsum_eq: column sums of A^-1 = qi^n w_a, from curl_sum); closeLeftTrace. Model/GLnClosureLift.lean: map_closeL (any monoidal functor), glnFunctor_closeD and glnFunctor_closeD_eq_ptr: glnFunctor maps the OS closure of g to qi^n * ptr(wt)(glnFunctor.map g).
- Item 2, faithfulness: Model/GLnFaithful.lean heckeAction_injective: for m+1 <= n, H_{m+1}(q) -> End((R^n)^{tensor(m+1)}) injective over ANY CommRing with q*qi=1 (no genericity). Proof: T_w tvec(d) = tvec(d o w^-1) for strictly decreasing d (descents are pure swaps), spanning by T_w (span_cosetFam_eq_top), coordinate functionals.
STILL OPEN (not asked): injectivity of Brundan's iota_r into End_OS(E^r) as a corollary (needs lift o OS-heckeAction = conjugated crossing heckeAction); m+1 > n kernel (q-Schur/Temperley-Lieb quotient) not studied.

2026-10-12 (cont. 2) Faithfulness inside OS CLOSED: Model/GLnOSFaithful.lean OS_heckeAction_injective: for m+1 <= n, Brundan iota_{m+1}: H_{m+1}(q) -> End_OS(E^{tensor(m+1)}) in OS(q,qi,q^n,[n]_q) is injective, any CommRing with q*qi=1. Via map_gen (lift of OS crossing gen = Phi-conjugate of GL_n gen, coherence by monoidal) and lift_heckeAction (glnFunctor o iota = conj_Phi o rho as AlgHoms), then heckeAction_injective. Sorry-free, axioms clean. Open: m+1 > n kernel.

## Parented 2026-11-15 (owner-approved bean triage)

Parent `qou-xhci` → `qou-59vq`. The old parent was missing or absent, so the bean had no epic; this attaches it to the subtree its subject belongs to. No other field changed.

## Claim reset 2026-11-15

Was in-progress with no bean update since October 2026. Reset to todo by the owner-approved bean triage (same rule as the 2026-10-04 reset). Nothing in the work was judged. Re-claim it if you pick it up.

## Re-scoped 2026-11-15 (owner tap, E1 bean triage)

OS faithfulness is closed for m+1 ≤ n. **Still open:** m+1 > n. This bean now tracks only that.

- Round 72 (`lane-e667`): Formalized `qou-sx5r`, `qou-slck`, `qou-dgsw`, `qou-jfr8`, `qou-zoyv` in `QOU.Foundations.SandwichTraceCyclicityVectorBraidingReducedWordSeparationRibbonMonodromy` with 80-dps `mpmath` 2-commit witness stamp (`c95261a9c444144dd0cc07d50ddaabb0b496a13f` -> `c3e4ad1f706f5fd2e70cbb90c8c9bd7753ec1e10`, `scriptHash=e347a9e84468088888c8978781442fc5eb1e2e281357cbff708b7491a3fcbcb8`) in PR `litlfred/qou#8390` (`status: in-progress`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

2026-12-22 (thread "Prove cited descent and Bring results in Lean"): claimed. Target: the case m+1 > n (the action is not injective; the q-antisymmetriser is in the kernel).

2026-12-22: **m+1 > n settled.** `BraidKnotOctonion/Model/GLnKernel.lean`, branch claude/project-thread-o8iu95 (PR waits for the owner card): `heckeAction_injective_iff`: over any nontrivial commutative ring with q*qi = 1, the action of H_{m+1}(q) on (R^n)^{⊗(m+1)} is faithful iff m+1 <= n. `action_antisymm`: the q-antisymmetriser Σ_w (-qi)^{l(w)} T_w acts as zero when m+1 > n; `antisymm_ne_zero`: it is nonzero. No division by q+qi. Axioms propext, Classical.choice, Quot.sound; no sorry. Not proved: that the kernel is generated by the antisymmetriser on n+1 strands over a general ring (for a field and q not a root of unity, bean qou-qy9v decides which blocks survive).

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. Next: over a general ring, prove that the kernel of the action is generated by the antisymmetriser on n+1 strands.


## 2026-12-24, backlog lane 2 (evening)

Claimed. Target: over any commutative ring with q invertible, the kernel of H_r(q) on (R^n)^{⊗r} is generated as a two-sided ideal by the q-antisymmetriser on n+1 strands. Session https://claude.ai/code/session_01Qmmkt4mwXFAY1uhHqJDgDA


## 2026-12-24, backlog lane 2 (evening)

Proved in Lean, not merged yet: over any commutative ring with q*qi = 1 and n <= m, the kernel of H_{m+1}(q) on (R^n)^{⊗(m+1)} is the two-sided ideal of the q-antisymmetriser of the first n+1 strands (GLnKernelIdeal.ker_heckeAction), and the image is free with a basis of Murphy elements (image_basis). Axioms propext, Classical.choice, Quot.sound. Issue #18622. Next: independent reading, then a Lean-only pull request after PR 18582 merges.


## 2026-12-24, backlog lane 2 (evening)

2026-12-24 02:40Z: classical tactic removed from the four files (local-classical ratchet stays flat); commit 925c729d30 on lane2-hecke-kernel.


## 2026-12-24, backlog lane 2 (evening)

2026-12-24 07:50Z: PR #18799 (head 6b0f84d656) handed to merge steward; closes #18622 on merge.

## Closed 2026-12-24T13:18:09Z (post-merge bean hygiene, qou-bstl)

Completed via merged PR #18799 (`02dc713b37`, merged 2026-12-24T13:02:13Z, closes #18622): `GLnKernelIdeal.ker_heckeAction` and `image_basis` landed on `origin/main` (completing the re-scoped `m+1 > n` kernel ideal work; the knot half remains tracked on `qou-28qh`).


## 2026-12-26, backlog lane 2 (evening)

Done: PR #18799 merged 2026-12-24 13:02Z: ker_heckeAction, image_basis over any commutative ring.
