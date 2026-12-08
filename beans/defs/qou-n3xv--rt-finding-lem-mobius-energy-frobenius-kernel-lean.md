---
# qou-n3xv
$schema: bean/1.0.0
title: 'RT finding: lem:mobius-energy-frobenius-kernel — Lean is a composition of two class fields; narrative restates the claim; qou-15oa was completed on a projection'
status: completed
type: bug
priority: normal
created_at: 2026-11-20T08:40:00Z
updated_at: 2026-11-22T21:35:00Z
parent: qou-ncxf
---

qou-ncxf pass-1 (docs/audits/2026-11-20-roundtrip-blind-audit-pass1.md, block B04).

- Lean: `folio/quantum-observable-universe/lean/QOU/BraidsKnots/mobius_frobenius_kernel.lean`. The proof is `rw [← ctx.killing_eq_inverse_square …]; exact ctx.kernel_tendsto_killing …`, which composes two fields of `MobiusFrobeniusKernelContext`. The only instance in the file is degenerate (K constant in q). RT-1A and RT-2B both flagged it as assumption-carries-conclusion.
- The narrative proof asserts the q → 1 limit and derives nothing. In particular it never derives a distance kernel 1/r² from the Killing form, which is distance-independent.
- Bean qou-15oa ("PROVE(lean): mobius_frobenius_kernel") is `completed` on this projection. The completion over-states what was proved.
- Related: vta3 (derive explicit K_FH), qou-kkja. Class-field debt is W10 scope (qou-c8p8).

## 2026-11-21 honesty-audits (bean-drain wave 1, session_01Qmmkt97DGEiUfDvuBj8sVr; issue #8813, branch claude/honesty-audits-2026-11-21)
- Re-checked against main 2ae54ab40: the finding still holds as recorded (B04 `lem:mobius-energy-frobenius-kernel`. The only instance, `inverseSquareContext`, makes the kernel constant in q, so the limit is trivial there.).
- Disclosed, not fixed: a dated `caveat` authorNote on the block's `.ts` (commit 24c44167e) says exactly what the Lean proves and what it does not. Kind, prose, `uses[]` and Lean untouched.
- The kind change / restatement / demotion is an owner decision (ask-first rule); framed in the coordinator report. Stays open until the claim is re-derived or restated.
- Superseded-premise check (owner 2026-11-21, against docs/coordination/owner-rulings.md on main 2ae54ab40; list: L± photon, virtual photons, pre-Nov-15 γγ letters, T(2,n_s), convention C, single-term trace, trefoil-primary electron, 'c_2 = −1 PROVED', χ₍₂,₁₎ = 2 − h⁴, fitted α/CODATA in proofs, project memory): none found in this bean's premises or in the files it names.

## 2026-11-21 (honesty-audits sibling)

Statement restated to what the Lean proves (owner ruling 2026-11-21, PR #8888; record in docs/audits/2026-11-21-roundtrip-blind-audit-pass2.md §3). The `.md` no longer claims more than the `lean.ref` theorem. Left open on purpose: the original, stronger claim is still unproved, and the narrative-proof defects noted above are not yet fixed.

## 2026-11-22 honesty-roundtrip (bean-drain wave 2, session_01Qmmkt63qmS4AFFfqMq2Z2e; issue #8813, branch claude/honesty-roundtrip-pass3-2026-11-22)
Verified on main 3c4c98fcc: the restatement from #8888 (merged 2026-11-21) is in the .ts caveat ('Statement restated 2026-11-21'). The honesty defect this bean records is fixed; what stays open is the original stronger claim. Whether to close this bean (and track the stronger claim, if wanted, elsewhere) is put to the owner on a card.

## 2026-11-22 honesty-roundtrip (session_01Qmmkt63qmS4AFFfqMq2Z2e)
Completed on owner card 2026-11-22 (Close all 9): the honesty defect is fixed on main by the #8888 restatement (verified on 3c4c98fcc). The stronger original claim stays recorded in docs/audits/2026-11-20-roundtrip-blind-audit-pass1.md and is not tracked by a bean.

## 2026-11-22 applicability review (owner instruction 2026-11-22; wave 2, session_01Qmmkt63qmS4AFFfqMq2Z2e)
**ALREADY-DONE**: statement restated to its Lean in #8888 (caveat present on main). Premise check against docs/coordination/owner-rulings.md on main: the bean rests on no retired premise (photon form, trefoil electron, convention C, z=1 Q_β base, census selection, absolute mass, muon pin A, virtual photons, adopted quark charges).
