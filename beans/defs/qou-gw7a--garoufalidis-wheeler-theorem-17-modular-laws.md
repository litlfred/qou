---
# qou-gw7a
$schema: bean/1.0.0
title: 'Garoufalidis–Wheeler Theorem 1.7: prove the modular laws of the monodromy'
status: in-progress
type: task
priority: normal
tags:
    - lean
    - cited-results

created_at: 2026-12-22T20:12:00Z
updated_at: 2026-12-24T00:50:54Z
parent: qou-dk7p
---

Thread "Complete the universe chapter, blocks A–M", session_01Qmmkt4rWNKiWgFepCMM6CW.

- [x] The laws (32) for STS and TST, and M₂₁ odd in (z, u).
- [x] Av(M) modular for all of SL(2, Z); Ω_{Av(U)} = Ω_V.
- [x] Merged `claude/gw-theorem17-modular` as PR litlfred/qou#17655 (e279a1d3e1).
- [ ] Still cited: the connection formula V⁻¹U = M (`GWTheorem17a_iff_monodromy`), and modularity of the cocycle of V (`GWTheorem17b_iff_isModular_V`).
- [x] Same branch: `youngSym3_eigenvalue` proved for every representation of H_3(q); the typeclass `YoungSym3Eigenvalue` is gone.

## 2026-12-22 21:22Z also Theorem 1.4, the modular law of (18)
Branch `claude/gw-theorem14-monodromy-modular`, head 8222aa1798 (contains `claude/gw-theorem17-modular` and PR 17615 for the Jacobi triple product, so it lands after both). `Mexp_modular`: law (6) for the explicit matrix (18), every γ in SL(2,ℤ), every parameter vector; standard axioms only. `euler_cube_S`: inversion law of (q;q)³. Of `GWTheorem14`, the connection formula and the cocycle's modularity stay cited. Next: merge main once 17615 has merged, run the ratchets, one owner card.

- 2026-12-22T21:25Z owner tapped "Open it, merge when checks pass". PR litlfred/qou#17655 (issue #17654), head 6033ac33b3, with the merge steward.

- 2026-12-22T21:46Z Theorem 1.4 branch head 48905bd531: per-theorem and matrix-use ratchets add nothing new; the one finding of the full ratchet (hecke-branching-trace-decomposition 19 -> 20) is main's own later drain, gone once main is merged in. Owner card out. Still to log in owner-rulings.md + decisions/: the 21:25:04Z tap on card cmsg_01H9cBvdoT3vcjHkS7QAyTqgVgboWJLP2F3fszXb1MKfHU (PR 17655); batch it with the answers on the universe-definitions card and the Theorem 1.4 card.

- 2026-12-22T22:07Z owner tapped "Open it, merge when checks pass" on Theorem 1.4. Draft PR litlfred/qou#17686, head 48905bd531; undraft after 17655 and 17615 merge: merge main, rerun ratchets and KG check, hand to the steward. The three approvals are logged in PR #17692 (DR-2051..2053).

- 2026-12-22T22:21Z PR #17655 merged. PR #17686 (Theorem 1.4) now waits on #17615 only.

- 2026-12-22T22:24Z lane 3 reports `connection_formula` (V⁻¹U = Mexp, every n, every parameter vector) and `GWTheorem17a_holds` proved on `claude/lane3-gw-connection-1797975600` (a35272c42f), owner card open; not re-checked here. Once it and PR #17686 are both on main, apply `cocycles_eq_of_connection` to it: clause 1 of Theorem 1.4 then holds with empty exceptional set. Expect a text conflict in the header of GaroufalidisWheelerHypergeometric.lean.

- 2026-12-22T23:15Z PR #17615 merged; PR #17686 brought up to date (62c8dbce07), 14 ratchets clean, handed to the steward.

- 2026-12-22T23:52Z PR #17686 merged. Left here: combine `connection_formula` (draft PR #17717) with `cocycles_eq_of_connection`; whoever lands second does it.

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. PRs 17686 and 17717 are both merged, so the block is gone. Next: apply cocycles_eq_of_connection to connection_formula.
