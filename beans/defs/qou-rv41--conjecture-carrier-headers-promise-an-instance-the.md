---
# qou-rv41
$schema: bean/1.0.0
title: Conjecture-carrier headers promise an instance the file no longer has
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-03T04:11:52Z
updated_at: 2026-12-22T20:35:00Z
parent: qou-5p7n
---

MEASURED 2026-09-03 against origin/main d502ed06ce.

THE DEFECT. Three conjecture carriers share one generated header boilerplate whose claims are false of the current files:

  folio/quantum-observable-universe/lean/QOU/Archimedean/BorelZagierQouVolumes.lean
  folio/quantum-observable-universe/lean/QOU/Archimedean/SingleVolumeIrrationality.lean
  folio/quantum-observable-universe/lean/QOU/QuantumObservableUniverses/GActionOnSubstrate.lean

Each header says the class 'carries a placeholder field; the noncomputable instance is the conjectural witness whose sorry represents the open conjecture', and that the field schema is 'a structural placeholder; refine the fields to match the conjecture's actual content'. All three claims are false:

  * the fields ARE content-bearing (BorelZagier: 3 volumes + qLinearIndependent, a real forall; SingleVolume: 3 volumes + 3 Irrational fields; GAction: the four axioms);
  * there is NO instance in any of the three;
  * in two of them the header is contradicted by the file's OWN FOOTER 45 lines below, which records the axiom+instance as removed and says 'No instance is provided - that is the honest open state'.

WHY IT MATTERS. The header describes the audit-dodge shape (a sorry-carrying instance) while the file is actually in the correct 3b-tax state. An agent reading the header concludes the opposite of the truth, in the direction of thinking a fabricated closure is present. The header also promises 'unconditional Lean theorems modulo this single conjectural input', which is self-contradictory and is exactly the 'conditional-proved != premise-established' confusion AGENTS.md has a STRICT section about.

FIXED: headers rewritten to describe the actual state; titles no longer say '(placeholder)'. lean-direct exit 0 on all three. Comment-only change.

ALSO CORRECTED: the b9cj ledger labelled DiophantineBirthday 'famous-open (aspirational)'. Its own block says in bold that it should NOT be recorded as an open conjecture - Roth proved it in 1955; what is missing is a FORMALISATION. That block already records three prior epistemic mislabelings of itself; this would have been a fourth.

FOUR FALSE POSITIVES FROM MY OWN SHAPE SCANS, recorded so the next agent does not rebuild them. Each looked like a critical finding:
  1. 'EMPTY CARRIER' x2 - body extraction stopped at the first column-0 line, which in these files is INSIDE a docstring (display math starts at column 0).
  2. 'NO CLAIM FIELD' x3 - per-line field regex missed types on the NEXT line ('qLinearIndependent :' with its forall below).
  3. 'HAS 2 INSTANCES' on He4DemandClosure - real, but NOT a defect: the class is parameterised by coeffs and the instances are honest proofs at [] (vacuous) and [c] (from Fact (0 <= c)). Neither closes the conjecture; the real He-4 coefficient list is neither shape.
  4. 'instances=2' on HyperbolicVolumeIndependence etc - the regex matched PROSE LINES BEGINNING WITH THE WORD 'instance'. The one real instance there is the honest axiom-conditional pattern.

Net: 0 defects found by shape, 3 found by reading. The repo's own tool (content/pipeline/lean-vacuity-axiom-audit.ts, criteria proof-no-empty-prop-carrier / proof-claims-unencoded, plus the agent review ledger) exists precisely because this cannot be done by regex. Use it, not a fifth regex.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-09-03 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## 2026-11-21 honesty-audits (bean-drain wave 1, session_01Qmmkt97DGEiUfDvuBj8sVr; issue #8813, branch claude/honesty-audits-2026-11-21)
- Verified on main 2ae54ab40: none of the three headers (`BorelZagierQouVolumes.lean`, `SingleVolumeIrrationality.lean`, `GActionOnSubstrate.lean`) still contains 'carries a placeholder field' or 'structural placeholder' (grep count 0 each). The defect this bean records is fixed on main. Recommend completed (judgement); left in-progress for the owner of qou-5p7n because the DiophantineBirthday ledger correction was not re-checked.
- Superseded-premise check (owner 2026-11-21, against docs/coordination/owner-rulings.md on main 2ae54ab40; list: L± photon, virtual photons, pre-Nov-15 γγ letters, T(2,n_s), convention C, single-term trace, trefoil-primary electron, 'c_2 = −1 PROVED', χ₍₂,₁₎ = 2 − h⁴, fitted α/CODATA in proofs, project memory): none found in this bean's premises or in the files it names.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Rechecked on main 405be43a81. The three files moved (MassTheory/BorelZagierQouVolumes, MassTheory/SingleVolumeIrrationality, Core/GActionOnSubstrate); their headers are correct, and the b9cj ledger has the DiophantineBirthday correction. One stale comment was left in BorelZagierQouVolumes ("The `sorry` represents the open conjecture", in a file with no sorry); fixed in the same patch as qou-zx5l. Complete this bean when that merges.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Owner approved (card tap 17:29:58Z 2026-12-22, DR-1843). PR #17444 is open and with the merge steward; complete this bean when it merges. The paper page itself is unchanged there, because PR #14979 had replaced the conjecture by prop:haploid-aether-q-system; the counterexample proposition follows in its own PR (card tap 17:55:13Z).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17444 merged to main (826917c19c, 2026-12-22). Done.
