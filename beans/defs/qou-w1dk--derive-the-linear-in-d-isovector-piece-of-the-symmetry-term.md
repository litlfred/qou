---
# qou-w1dk
$schema: bean/1.0.0
title: Derive the linear-in-|D| isovector piece of the symmetry term (now labelled Reading (virial))
status: completed
type: task
priority: normal
tags:
    - binding
    - symmetry-energy
    - derive-not-fit
created_at: 2026-12-11T01:22:14Z
updated_at: 2026-12-27T16:01:27Z
parent: qou-8d6i
---

Owner card 2026-12-11 (verbatim): "Label \"Reading (virial)\" now + bean for a route (Recommended)"; owner emphasis "derive.  not fit".

**What is open.** Production's symmetry term is a_kin/(1+κA^(-1/3))·[D² + D(D+4)]/A, D = |N − Z|.
- D² half: derived. Kinetic a_kin = ε_F/3 = 11.6732 MeV at r₀^FCC (#13387). Pauli filling gives exactly D² with no |D|-linear term (QOU/Nuclear/PauliKineticSymmetryShape.lean, #13413).
- D(D+4) = 4T(T+2) half: shape and coefficient are a Reading (virial), not derived. Labelled in production by the label PR (claude/symmetry-kink-reading-virial-label-2026-12-11).

**Results so far (all on #13413 / #13406, preregistered, zero-fit).**
- Contact counting with the derived spin–isospin channel weights (#13407) gives κ_W = 8(w_pn − w_like) = 3.862 MeV on T(T+1)/A, about 1·D(D+2)/A. Too small to replace the D(D+4) half: arms 7–9 fail on B and Q_β⁻, and none were promoted.
- N = Z cusp-ratio shape test: T(T+1) fits best, T(T+4) worst.

**Routes (each: literature first, preregister before any run, no fitting).**
1. The isovector interaction from the derived spin–isospin channel weights **beyond s-wave contact**: odd-L channels (V_00, V_11), range and exchange structure, and the pair-sum identities without the uniform-contact reading.
2. **Pauli structure on the FCC lattice** in place of equal level spacing: shell degeneracies and the lattice's own level ordering. Does a |D|-linear term appear, at what coefficient, and with no data input?

**Stop rule.** If a step needs data, stop and file a card question.

## 2026-12-12 status (recorded by the handoff-bean thread from the dn2m thread)

Route 2 (Pauli structure on lattice degeneracies, equal spacing) is NEGATIVE: no sustained |D|-linear term. Draft PR #13716, preregistered. Route 1 (odd-L channels beyond the s-wave contact) is being taken next by the dn2m thread; still open. Bean stays open.



## 2026-12-27 07:58Z claimed (route 1)
Claimed by 'Derive shell closures and magic numbers': odd-L channels beyond the s-wave contact. Route 1 had no update since 12-12.



## 2026-12-27 07:59Z route 1 result (correction: route 1 was not idle)
The four preregistered route-1 steps were merged in PR 13716 (RESULTS_w1dk_route1_*). They stopped at the odd-channel strengths and the localisation length of a nucleon.
New, proved in Lean over a commutative ring, for any four channel strengths: for filled levels, to first order, the part linear in |N−Z| comes only from pairs in one level, or within reach of the exchange part. A contact force between waves gives none. So D(D+4) does not follow from the channel strengths alone; it also needs how much more two nucleons overlap in one level than in two. For a long-range force the shape is D(D+4) exactly when V00 = V01. Standing waves on a line with equal even strengths also give it, but that is special to a line. The mechanism is known in the literature (Myers; Jensen, Hansen and Jonson, as reported in arXiv:0905.4095).
prop:wigner-coefficient-from-channel-split is correct under its contact counting, but that counting fails for a contact force between filled waves, where the linear term cancels.
The label 'Reading (virial)' stays, and this bean stays open. The energy formula is a definition in Lean, checked in exact arithmetic, not derived from the states. No data used; nothing scored. Local in batch 2 at 887e4007b0; note and bundle in /mnt/project-files/linear-isospin-term-2026-12-27/.



## 2026-12-27 16:02Z: litlfred/qou#20706 merged (97609e3bc0)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.
