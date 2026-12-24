---
name: binding-leftovers-ports
description: Binding/Δ_λ leftovers thread closed 2026-11-23; #8522/#8523 merged; redo done negative by #9053; sv7h and brng (ii) open on beans
metadata:
  type: project
  modified: 2026-11-23T13:00:00.572Z
---
The binding/Δ_λ leftovers thread was wrapped up on owner tap, 2026-11-23.

- #8522 (chain factorization) and #8523 (mass-endomorphism core) are both merged.
- tr_M vs tr_reg was already fixed. qou-r9a6 is completed.
- The ²H/³H/³He redo is done by #9053, with a negative result: every γγ chain unbinds. ⁴He also unbinds near q = 1 (#9078). The H₆ deuteron difference is covered by #9053.
- **qou-sv7h** is simplified, not done: the remaining step is to wire `hecke_flint.py` into the production binding producer.
- **qou-brng (ii)** is open math that nothing touched.
- Notes on both beans were pushed 2026-11-23. Neither bean is closed.

Status table (now stale): /mnt/project-files/qou-binding-leftovers/status.md.

**Why:** this is the handover state for whoever picks up sv7h or brng.
**How to apply:** don't redo the binding redo. Start sv7h or brng (ii) from the bean.
