---
# qou-7kxf
$schema: bean/1.0.0
title: 'Weak: vertex exponent 2 and W/Z contact range'
status: todo
type: task
priority: high
tags:
    - github-issue
created_at: 2026-12-12T12:10:00Z
updated_at: 2026-12-22T11:22:30Z
parent: qou-bukc
---

Part of milestone qou-bukc. Missing: why the exponent of (1+o)^-2 is 2 (PR 12419, class TwoVertexOneSided, no instance); no contact range (about 576 strands needed at fixed q0). Route: vertex-count argument; a mass scale input for W/Z.

Owner thread: cmsg_011bkBLBMGfXd4kzKFRJBWKuP2KymjvFMVbMkdYFwmjtWE (catalogue thread). Status: todo. PR: https://github.com/litlfred/qou/pull/13815. Table: docs/audits/2026-12-12-forces-and-vertex-operators-catalogue.md (section 0 table).

## 2026-12-20 — narrowed (EW lane drain, thread "Derive the electroweak triplet N12")
Checked on origin/main:
- **Exponent 2:** retired on Q. `premiseR_forces_exponent_zero` (QOU/Nuclear/WeakAmplitudeWeightTrace.lean:284) proves premise R forces exponent 0; ACCURACY.md row D3 keeps `TwoVertexOneSided` only as a candidate rate factor for τ_n. Nothing left to derive for Q.
- **W/Z contact range:** docs/audits/2026-12-13-w-carrier-routes.md shows the braid resolvent gives only the slot ladder (scope (a) negative) and the absolute scale comes from conj:electroweak-vev-fixed-point (v_weak = N_v·m_p); m_W/m_π = 574.9 vs 575.8 (comparison only). That conjecture's open premise is exactly qou-vewd's subject.
So this bean reduces to qou-vewd (vev scale premise) plus the τ_n rate-factor question. Kept todo per Rule 13a; work it through qou-vewd.



Also tracks GitHub issue https://github.com/litlfred/qou/issues/14154 (#14154: Weak vertex exponent 2: connected (product) vs fused (composed) reading), linked 2026-12-22 when the owner chose "File all of them".
