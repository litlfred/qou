---
# qou-w1dk
title: Derive the linear-in-|D| isovector piece of the symmetry term (now labelled Reading (virial))
status: in-progress
type: task
priority: normal
tags:
    - binding
    - symmetry-energy
    - derive-not-fit
created_at: 2026-12-11T01:22:14Z
updated_at: 2026-12-27T07:54:11Z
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
