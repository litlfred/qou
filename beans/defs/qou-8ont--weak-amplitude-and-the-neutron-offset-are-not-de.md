---
# qou-8ont
$schema: bean/1.0.0
title: 'Weak amplitude and the neutron offset are not derived'
status: completed
type: task
priority: high
tags:
    - structural-gap-audit-2026-12-07
parent: qou-mfx1
created_at: 2026-12-07T21:10:00Z
updated_at: 2027-01-02T11:30:00Z
---

Gap 8 (structural). Q_β = |ε|·E₀ (C3 DecayEnergyScale); E₀ underived (qou-b7w0), missing factor 0.825; the reading that the weak amplitude is the weight-trace functional on the selected V³ elements is not stated as a conjecture (ACCURACY §2b); one-sided vertex exponent 2 selected after a null. Q_β +21 %, Δm_np +12.8 %.

Done when the reading is stated as a conjecture with a Lean class, and the weak amplitude is derived or the remaining choice is put to the owner.

Source: structural gap audit 2026-12-07 (thread "Audit QOU for remaining structural gaps"; doc https://claude.ai/artifact/P1Ajfn69jUYY4i5jsLomqk), read on main afc93dfbd. Owner 2026-12-07 21:02Z: "Make sure there's an agent dispatch to try to address these gaps and that they are in a milestone, one of the existing ones".

## 2026-12-14 — reconciled (milestone drain batch E, thread "Work the strangler and mass-formula beans", session https://claude.ai/code/session_01Qmmkt5DCoqzswwWafzPcYV)
Done when is met. The reading is a conjecture with a Lean class: WeakAmplitudeIsWeightTrace in lean/QOU/Nuclear/WeakAmplitudeWeightTrace.lean (PR #13160, merged 2026-12-14). The remaining choice went to the owner: card 2026-12-14 15:10Z "Add both, list them on the rows" made conj:weak-amplitude-weight-trace a paper conjecture on the neutron rows (PR #14275, merged). The thread "Derive the weak amplitude and Bridge A" is resolved. E₀ stays under qou-b7w0.

## 2027-01-02 — PR 22809
Owner card tap 09:58Z, "Yes, all nine pages". In https://github.com/litlfred/qou/pull/22809: the weak amplitude is now def:weak-amplitude-weight-trace, a choice of the model.
