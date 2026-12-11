---
# qou-1iit
$schema: bean/1.0.0
title: 'RT finding: lem:su2-emergence-dagger-unitarity — Lean formalises only the linear-algebra tail; the categorical premise (G preserves a positive Hermitian pairing) is unformalised'
status: completed
type: bug
priority: normal
created_at: 2026-11-20T08:40:00Z
updated_at: 2026-11-22T21:35:00Z
parent: qou-ncxf
---

qou-ncxf pass-1 (docs/audits/2026-11-20-roundtrip-blind-audit-pass1.md, block B03).

- Lean (`folio/quantum-observable-universe/lean/QOU/su2_emergence_dagger_unitarity.lean`) proves: a 2×2 complex matrix preserving the standard Hermitian product is unitary. This is correct and genuine.
- The `.md` claims G ⊆ U(2) for the tensor automorphisms of τ. RT-2 and RT-3 found that the narrative does not show:
  - that the Frobenius pairing is sesquilinear/Hermitian (it is defined bilinearly);
  - positive-definiteness (only non-degeneracy f†f = 0 ⇒ f = 0 is stated);
  - that S(f) makes sense on a morphism;
  - that dim τ(V) = 2.
- So the Lean statement is strictly weaker than the `.md` claim. Either formalise the categorical step, or rescope the `.md` to "given a positive Hermitian τ-pairing preserved by g, g is unitary".

## 2026-11-21 honesty-audits (bean-drain wave 1, session_01Qmmkt97DGEiUfDvuBj8sVr; issue #8813, branch claude/honesty-audits-2026-11-21)
- Re-checked against main 2ae54ab40: the finding still holds as recorded (B03 `lem:su2-emergence-dagger-unitarity`.).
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
