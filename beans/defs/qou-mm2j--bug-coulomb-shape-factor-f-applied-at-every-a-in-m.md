---
# qou-mm2j
$schema: bean/1.0.0
title: 'BUG: Coulomb shape factor f applied at every A in mass_table EM field; coulomb_energy.py scopes it to A <= 4'
status: completed
type: bug
priority: normal
created_at: 2026-11-27T21:59:36Z
updated_at: 2026-12-14T23:40:08Z
parent: qou-10v9
---

coulomb_isospin_channel.py:59 pastes F_QHANKEL; mass_table_comprehensive.py:611 uses it for all A (Table 3.4b m_ruled_em). coulomb_energy.shape_factor(A) uses q-Hankel only for A <= 4. Also ACCURACY.md:144 says uniform sphere at A=3 (stale since 98608fc2f); mirror-nuclei witness likely stale. Owner card open in thread 'Audit the q-Bessel special-function dictionary' (recommended: single source with the A <= 4 scope).



## 2026-12-14 — reconciled (completed) in the milestone-backlog drain (qou-sfms, batch A)
Evidence: c5ab03940 (PR #10869, 2026-12-02) unified the Coulomb shape factor; coulomb_isospin_channel.py and mass_table_comprehensive.py (line ~818) now delegate to the single canonical coulomb_energy.shape_factor(A, 'derived'), which carries the A <= 4 scope. The owner's recommended option (single source with the A <= 4 scope) is what landed.
Thread: Reconcile the compute and accuracy backlog (session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua).
