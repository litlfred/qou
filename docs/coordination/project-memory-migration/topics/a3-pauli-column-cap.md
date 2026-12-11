---
name: a3-pauli-column-cap
description: 2026-12-05 qou-3q7t Pauli cap on connected channel: negative; binding lives only in symmetric block (PR 11828)
---
- PR #11828, issue #11815, branch claude/project-thread-38e2fp. Probe computations/probes/a3_connected_channel/a3_pauli_column_cap.py.
- Under conv D, connected trace of c^(A+1): one-row block positive, every other block negative, A=2..6. Pauli cap λ1≤4 makes A=5,6 unbound (−51.8, −4.5 MeV). Scope-(a) negative.
- Addendum 2 (A=5, 36 positive words): Pauli-allowed part negative in 34; positive only for full twist c^5=Δ² (+0.917) and Δ²σ1 (+0.064). Lead, not compared. User tapped "Keep open" on iagg.
- Same PR: ACCURACY.md Q_β gap now read from witness (×2.236, −55.28 %); scorecard --check fails only on 8 self-stale witnesses, same as main.
- v3oz DONE in code (owner card 10:47Z "Per-state, divide by 3", = 01:43Z ÷dim W ruling): master atlas Q_β now ([2]³/3)·ε → 0.9483 MeV (+21.2 %), commit d37bb2db6. ACCURACY regen blocked: main's 284522f70 dropped binding_min_port_budget label (and reverted W6-backup tap); reported to merge thread.
- 3q7t centre-average (E_Z) over words: owned by thread "Explore braided averaging" (cmsg_011bkBLBMGfXd4kzKFRJBWKuNY9d9591PSJSPgFa977WkM).
- iagg: exact D ladder #11616 = base itself, re-score is a no-op. v3oz: ×2.40/1.76/1.37 and ACCURACY "−58.40 %" are stale (old 0.32543); live gap ×2.236; rest needs owner tap at q=1.
