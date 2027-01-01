---
# qou-11n7
$schema: bean/1.0.0
title: Prove that the QOU fixes the Markov trace and it equals the Wenzl closed form (conj:wenzl-bridge-applicability-qou)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:32:11Z
updated_at: 2026-12-28T07:14:00Z
parent: b9cj
---

Restated from prop:wenzl-bridge-applicability-qou under the result-completeness standing rule (1) (owner 2026-12-11). The Lean only re-applies the unique field of an assumed class MarkovTraceFamilyOneDim; SchurWeylSetup and FibreFunctorMarkovTrace have no instance. Argument: rem:wenzl-bridge-applicability-qou-argument (Schur–Weyl surjection H_n → End_H(V^⊗n), Tannaka–Krein, uniqueness of a Markov trace with given parameter, Wenzl's formula). Dependents that list it in uses: cor:lr-tensor-character-bridge, prop:hecke-branching-trace-decomposition (their text does not use it).

## Done when

Lean proof of uniqueness of the Markov trace with given parameter on H_n(R,q) (or provedIn a checked citation with a formalisation bean) together with the identification of the categorical trace through τ; then restate as a proposition.

## Fill-lean 2026-12-11 (qou PR #13690, branch claude/fill-lean-C-2026-12-11)

Partial: markov_trace_unique_wenzl (MarkovTraceInstance.lean) proves uniqueness, existence and the Ocneanu-weight formula at z_D. Open: the categorical trace through tau equals this Markov trace. Draft split block thm:markov-trace-instance in project files fill-lean-drain-beans-2026-12-11/C-draft-thm-markov-trace-instance/.

## Filed 2026-12-15

Filed under milestone b9cj (Open conjectures (formal mathematics) (a prove-or-refute item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").

## 2026-12-19 finding (thread "Fill in Lean W1-W4, C and D2")

Steps 1-2 are proved on main for the concrete aether V = K^2 with Jimbo's R-matrix (the U_q(gl2) fundamental): `QOU.SchurWeyl.JimboActionKernel.jimboMarkov` (the weighted quantum trace Tr(K^{⊗(n+1)} ρ(x))/(1+q^2)^{n+1} is a MarkovTraceFamily at z = q^3/(q^2+1)) and `jimboTrace_eq_wtrace` (it equals the Ocneanu/Wenzl trace), plus the level-d version `JimboGL.jimboMarkov` / `jimboTrace_eq_wenzl`. Open: the general aether (every aether with a self-dual 2-dim fundamental gives this trace; a Kazhdan-Wenzl-type classification). Owner card posted proposing to split the block into a proved Jimbo-model proposition plus a narrowed conjecture.

## 2026-12-19 split done (owner card "Split: prove Jimbo case")
PR #15862, branch claude/wenzl-bridge-jimbo-split-2026-12-19: new prop:wenzl-bridge-jimbo-model
(Lean wenzl_bridge_jimbo_model, sorry-free) proves uniqueness + Wenzl identification for the
Jimbo model V = K^d. conj:wenzl-bridge-applicability-qou narrowed to: the aether's fibre-functor
trace pulled back to H_n is the Jimbo trace (Tannaka–Krein step). This bean stays open for that.

## Fill-lean 2026-12-25 (qou PR #19390, branch claude/fill-lean-W6-2026-12-25)

New prop:wenzl-bridge-ribbon-trace (Lean wenzl_bridge_ribbon_trace, standard axioms): in any R-linear ribbon category, a Hecke-relation self-braiding with scalar twist θ and unit dimension δ gives a Hecke action, and the normalised ribbon trace is the unique Markov trace with parameter θ/δ. Conjecture narrowed to: the QOU aether meets these hypotheses with θ/δ = z_d. R12 pass. Remaining open: that narrowed claim.

## 2026-12-27: literature-first reduction (session_0151ZZJy2Nfyep3iiqnRkKve)

Audit `docs/audits/2026-12-27-wenzl-bridge-applicability-tl-fullness.md` (branch `claude/wenzl-bridge-tl-fullness-2026-12-27`). Of the five hypotheses, H1, H3 and H4 are given by the axioms. H2 (Hecke) and H5 (theta*delta' = z_2) follow from ONE remaining hypothesis, TL-fullness: End(V⊗V) is spanned by id and coev∘ev. It holds if the transcribed category is Comod(B(E)) (Bichon 2003 Thm 1.1 with Kauffman 1987 / GHJ 1989). Condition 5 is the Kauffman normalisation a^2 = ±q. Two bookkeeping points: the Lean prop wenzl_bridge_ribbon_trace assumes the braiding itself is Hecke (needs a rescaling c), and the twist-curl convention. Proposed independence test (not run): the torus O(T) braided category with V = L ⊕ L^-1. The conjecture stays OPEN.

## 2026-12-27 option A done (PR #20602)

Owner card 11:02Z chose option A. PR https://github.com/litlfred/qou/pull/20602: Lean `QOU.BraidsAndKnots.KauffmanTLReduction` (braid_defect, quadratic, hecke_normalisation; sorry-free), `wenzl_bridge_ribbon_trace_scaled` (sorry-free), conj:wenzl-bridge-applicability-qou narrowed to Temperley–Lieb fullness. Bean stays open: fullness is unproved from the axioms. Next: option B (torus O(T) independence test against axioms 2, 3(a), 4) as a backup.

## 2026-12-27 backup option B (torus test): not a model

Torus O(T), V = L ⊕ L⁻¹, braiding q^{ab}·flip. End(V⊗V) has rank 6, so it is not TL-full. But it is not a model of the axioms: O(T) is commutative, so the adjoint coaction a ↦ a₂ ⊗ S(a₁)a₃ is trivial on group-likes, and ker ε is all invariant. Hom(1, Ad(A)) ≠ 0, so observability 3(a) fails. Scope (a): this candidate does not show independence. 3(a) excludes abelian Hopf objects, so a counterexample must be non-abelian, with a non-TL braiding on a rank-2 self-dual V. No such candidate is in hand. By hand, no Lean.



## 2026-12-28 04:32Z claimed
Claimed by 'Prove volume additivity over blocks' (session_01Qmmkt96R8sZagXRxRgRnJo) as part of the qou-skf0 third slice. The conjecture looks settled by two theorems already on main: crossing-from-loop-value and the existence model.



## 2026-12-28 05:54Z
Answered in litlfred/qou#21218: fullness holds for the aether itself when the loop value is a unit and δ² − 4 is not a zero divisor. It fails for the finite model with δ = −2. Close this bean when that PR merges.



## 2026-12-28 07:14Z: litlfred/qou#21218 merged at 07:08Z
Closed.
