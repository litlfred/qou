---
# qou-h7dz
$schema: bean/1.0.0
title: 'Make def:quantum-pressure and the adjoint trace well-formed definitions'
status: completed
type: task
priority: medium
tags:
    - structural-gap-audit-2026-12-07
created_at: 2026-12-07T21:10:00Z
updated_at: 2026-12-22T17:03:11Z
parent: qou-lpep
---

Gap 14 plus the quantum-pressure finding. tr_Ad lives only in rem:adjoint-trace (upstream of 950 blocks via def:categorical-laplace); its formula is ill-typed unless V = A; its Killing-form sentence is false (0=0 on su(2), Killing form bilinear, factor 4). def:quantum-pressure applies tr_Ad to a scalar sum (𝔖 ∈ End(1)), Conf(U) is undefined, exp needs an archimedean step, ∂/∂V_q needs a family of regions; uses[] lists only quantum temperature. Cone: 15 blocks, no scored row.

Done when tr_Ad is a definition block with a typed formula, and def:quantum-pressure is restated over R[[x]] with a discrete volume step (cf. the sibling thread's add-a-site formula). Content edits need owner consent.

Source: structural gap audit 2026-12-07 (thread "Audit QOU for remaining structural gaps"; doc https://claude.ai/artifact/P1Ajfn69jUYY4i5jsLomqk), read on main afc93dfbd. Owner 2026-12-07 21:02Z: "Make sure there's an agent dispatch to try to address these gaps and that they are in a milestone, one of the existing ones".



2026-12-07 21:15Z claimed by thread "Construct the quantum pressure boundary pairing" (session_01Qmmkt758wHwUjYLwDyj3iH). Split of the work, so no thread duplicates another:
- def:quantum-pressure well-formed: PR #12983 (tr_M of Boltzmann elements, Conf_N(U), site-count volume step), thread "Restate quantum pressure and explore the field-sum version".
- tr_Ad: thread "Define the adjoint trace for quantum pressure". Owner card 18:24Z picked tr_M for the pressure; rem:adjoint-trace is being repaired as the spin-1 term of tr_M.
- Boundary term of rem:quantum-pressure-remark: PR #13054 builds the pairing (Lean BoundaryPairing.lean), switches it to tr_M, and adds action_eq_interior_add_dtn: a quadratic (Gaussian) action's dependence on boundary values is exactly the Kron/DtN form.
Done when #12983 and the tr_Ad repair merge.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-22 closed: re-checked on main 63191e01e9
The stated condition was that #12983 and the adjoint-trace repair merge. #12983 is merged, and rem:adjoint-trace on main defines tr_Ad as the quantum trace on V_1 with a typed formula and its place inside tr_M. It stays a remark, not a definition block.
(thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)
