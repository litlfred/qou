---
# qou-kbeq
$schema: bean/1.0.0
title: 'Tau mass: derive the equipartition of the lepton root-mass vector (Koide K-b), or keep it as a named conjecture'
status: completed
type: task
priority: normal
created_at: 2026-12-23T14:55:00Z
updated_at: 2027-01-01T19:22:00Z
targets:
    - 'conj:lepton-equipartition'
parent: b9cj
---

The m_tau_over_m_e row is Conditional on K-b alone (docs/audits/2026-12-13-muon-and-koide-premises-definition-or-choice.md).

## 2026-12-23 (thread "Derive the tau mass rule", https://claude.ai/code/session_01Qmmkt555fCsdW2kZuSfsHy)

Branch claude/project-thread-oa7gqf, commit 4a1e25ea23; no PR until the owner approves one.
Note: docs/audits/2026-12-23-tau-equipartition-independence.md.

- K-b is independent of the other premises of LeptonTwoRuleReading (balance_independent, balance_independent_real).
- K-b is false for all nonzero rational masses, and for masses rational in q and v as formal variables
  (koide_masses_not_rational, muon_rule_and_koide_tau_not_rational).

Update, same day: the owner approved "Lean, note and conjecture" (card tap 15:55:35Z). PR #18441, issue #18440, with
`conj:lepton-equipartition` linked from the tau row.

- Hecke form of Koide (owner question 15:55:51Z), also in PR #18441: `QOU/MassTheory/Backing/KoideHecke.lean`, note
  docs/audits/2026-12-23-koide-hecke-form.md. (q^4+q^2+1)(x^2+y^2+z^2) = 2(q^2 x+q y+z)^2. Invariance does not force equal
  norm, and the no-go for rational masses carries over. At q0 none of the twelve order and basis choices fits the measured
  masses. The coordinator chose to add these files to the PR; the owner did not answer the card.

## 2026-12-24

The owner asked for derivation from first principles, not a search for terms (07:39:36Z). Head eec7d6ba5b of PR #18441 adds:

- `QOU/MassTheory/ThirdLepton.lean`, note docs/audits/2026-12-24-third-lepton-from-the-mass-definition.md. With the paper's
  lepton words the mass definition gives m_mu^2 <= m_e m_tau at every real q != 0 (muon_sq_le). The measured masses violate
  this. This covers the trace as mass only, not the energy reading -q d/dq log m. The paper reads the muon and tau by the
  two rules of N5; with N5 and the calibrations given, the open premise is K-b, at the tau (corrected in 2255765e1f).
- One tower level per generation gives m_mu^2 = m_e m_tau only if the wrapped strands carry no other braiding.
- The owner answered the level card on 2026-12-24: full twists, as for leptons. For leptons that is N5 as it stands.
- Deriving K-b waits on an energy operator that tells the lepton words apart (thread "Derive the energies from first principles").
- PR #18441: owner chose "Merge it" on 2026-12-24 (08:56Z); merged 2026-12-26 (0b8f343015).

## 2026-12-26

Branch claude/project-thread-oa7gqf, 2c727ebed7; no PR until the owner approves one. Note:
docs/audits/2026-12-26-operators-that-see-the-lepton-generation.md, Lean `QOU/MassTheory/NaturalOperatorGeneration.lean`.

- An operator that commutes with braids sees the three lepton words through one number, so its values obey one relation that
  does not depend on the operator (one_relation, normalised_relation). In the closure state (E_mu - E_e)/(E_tau - E_e) > 1/2
  for every q > 0, q != 1 (ratio_gt_half); measured 0.059.
- So K-b needs an operator that does not commute with braids, or a value that is not linear in the word.

## Done when

- [x] Owner decides on the PR and on the conjecture block.
- [x] K-b is stated as a conjecture that the tau row links to (PR #18441).
- [x] K-b is settled: it is recorded as a choice of the model (neither derived nor refuted), 2027-01-01.

### 2026-12-26: the volume rule route

The muon's volume rule does not follow from the lepton classes (N5). Two words of the electron already have the muon's connector V, and a connector rule on classes sees only the exponent sum. The rule needs an extra choice of words. With the paper's words the same steps give m_tau/m_mu = 1.473, so this route does not give K-b. Branch `claude/project-thread-oa7gqf` at e20bfca847: `QOU/MassTheory/LeptonRuleOnClasses.lean`, `docs/audits/2026-12-26-muon-volume-rule-on-classes.md`. "K-b is derived or refuted" stays open.

## 2027-01-01: claimed (thread "Explain the muon–proton 211 ppb gap")

Claimed at the coordinator's request; the earlier thread is no longer active and no open PR names this bean. Result: not an open question inside the model. Given the electron and the muon, exactly one tau above the muon satisfies K-b and every other premise holds for all of them (already on main). New: K-b makes the largest root more than three times the sum of the other two, so the ring masses of the lepton words are not in equipartition for q > 1, q^2 <= 8. Lean `LeptonEquipartitionIsAChoice.lean` (local branch `claude/settle-lepton-equipartition`). Proposal: a proposition plus a definition. Page changes and the PR wait for the owner's card.

2027-01-01 18:04Z: owner tapped "Split it and open the PR". PR #22532 (on top of #22524 and #22503). The target is now def:lepton-equipartition with prop:equipartition-chooses-the-tau. Close when it merges.

## 2027-01-01: closed

PR #22532 merged 19:20Z. Equipartition is a definition (a choice), with what is proved about it in prop:equipartition-chooses-the-tau. It was neither derived nor refuted. Closed as settled by definition.
