---
# qou-ihy2
$schema: bean/1.0.0
title: Formalise the Halverson–Ram branching rule for two or more strands (skew seminormal module + LR decomposition)
status: completed
type: task
priority: normal
tags:
    - needs-worker
    - result-completeness
    - lean-formalisation
created_at: 2026-12-22T18:20:00Z
updated_at: 2026-12-24T01:04:25Z
parent: qou-rtxm
---

Split from qou-ihyq by owner card 2026-12-22 ("PR; one-strand case now"). Block: mass-endomorphism/hecke-branching-trace-decomposition. The one-strand case (m = 1) is proved (PR #17491). For m >= 2 the branched basis is still cited (Halverson–Ram Thm 2.4).

## Route
1. h1 for any m: group SYT λ by the shape μ of its first n entries (iterate the corner branching); H_n acts as ρ_μ ⊗ 1 on each block. Reachable from SeminormalBlockEquality by induction.
2. A skew seminormal module V_{λ/μ} for H_m (generators T_{n+1}..T_{n+m-1}, contents of the skew cells); h2 in the form 1 ⊗ ρ_{λ/μ}.
3. Its decomposition into ⊕_ν V_ν^{c^λ_{μν}} with LR multiplicities (needs the LR rule or a character argument).

## Done when
Lean instantiates h1, h2 for the Hoefsmit module at generic q for every m, with blocks (μ, ν, k), k ≤ c^λ_{μν}; the block's citation becomes a proof.

2026-12-22 18:40Z CLAIM, thread "Restate the three-strand port cap" (session_01Qmmkt85ToaaBtxQ34JPSN2), on the coordinator's ask; branch only, no PR yet. Plan: build on lane 1's branch claude/hecke-littlewood-richardson (not on main yet): MathlibExt/SplitIsotypic.isotypicEquiv applied twice (H_n through heckeWedderburnF, then H_m on the multiplicity spaces via commutant_mapsTo) gives V_λ ≅ ⊕_{μ,ν} (SYT μ × SYT ν → M_{μν}); over a field pick a basis of M_{μν} (dim = pairMult = lrCoeff by pairMult_eq_lrCoeff). In that basis ρ_λ(blockIncl a) = blockDiag(ρ_μ(a) ⊗ 1), ρ_λ(blockIncl b) = blockDiag(1 ⊗ ρ_ν(b)), i.e. h1, h2 for every m. Branch claude/ihy2-hecke-branched-basis-7rv0kw. ETA 2026-12-24 18:00Z.

2026-12-22 PROGRESS: steps (1)-(3) proved in Lean on branch claude/ihy2-hecke-branched-basis-7rv0kw (commits 400f55ebc9, 2b67a63ce8; based on lane 1's claude/hecke-littlewood-richardson, so it lands after that branch). MathlibExt/CommutingUnitFamilies.lean (pairEquiv, ring-level, no field) + BraidKnotOctonion/HeckeBranchedBasis.lean: branchedEquiv, branchedEquiv_left (x acts by ρ_μ(x)⊗1), branchedEquiv_right (1⊗ρ_μ'(y)), finrank_M_eq_lrCoeff (multiplicity space dim = c^ν_{μμ'}). Zero Matrix tokens, sorry-free, axioms propext/choice/Quot.sound. Remaining: wire into block mass-endomorphism/hecke-branching-trace-decomposition (lean.ref + narrative) once lane 1 merges; needs the owner's tap for a math PR.

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. Next: HeckeBranchedBasis.lean is on main; wire it into mass-endomorphism/hecke-branching-trace-decomposition. That changes the block, so ask on a card first.



## 2026-12-24 01:05Z closed
On main for every split: hecke_branching_trace_decomposition_general in mass-endomorphism/hecke-branching-trace-decomposition.lean (checked by 'Prove Saito's PBW crystal theorem'; the file was confirmed on main through code search).
