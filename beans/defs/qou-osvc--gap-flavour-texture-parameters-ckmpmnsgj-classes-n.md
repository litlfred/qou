---
# qou-osvc
title: 'GAP: flavour texture parameters (CKM/PMNS/GJ classes) need named premises'
status: in-progress
type: task
priority: normal
created_at: 2026-12-13T12:35:57Z
updated_at: 2026-12-13T13:05:28Z
parent: qou-4iop
---

Thread 'Derive CKM and PMNS texture parameters'. Issue #14087, PR #14089. Results (exact probe, preregistered): H0(K) of Bring = V4 x sign of S5; 3-dim generation space needs a point stabiliser S4 (premise). In S4 on 3': four PMNS residual patterns (TBM, democratic, BM, one-zero), TBM not unique => G_e=Z3 premise; theta13=0 => (t1,t2) free. No hierarchical CKM from residual pairs (scope a). GJ factor 3 leading order only (m_mu/m_s = 3 - 8eps^2/3); y_d=3y_e redundant given texture det. Scorecard CKM row mixes arms per observable (owner call). Open: Lean consolidation of GJ class (drop redundant field, exact trace/det fields), N-table rows N-flavour-1..4, scorecard arm fix — all need owner OK. Stays open: underlying conjectures open.

2026-12-13 13:2xZ: owner card 'Also fix scorecard CKM arm' applied on PR #14089 (single unframed CKM arm, GJ determinant reciprocity, N55-N58 admitted). Strangler diff clean (13 ratchets), lean-direct exit 0, KG PASS. Identification vs choice + conditional->derived tables in docs/audits/2026-12-13-flavour-texture-derivation-results.md: v_ud_cayley and g_A are identifications (trivial instance); CKM, PMNS, heavy-quark rows cannot be Derived by proof, they rest on N55-N58 and other premises. Stays open: premises are named, not derived.
