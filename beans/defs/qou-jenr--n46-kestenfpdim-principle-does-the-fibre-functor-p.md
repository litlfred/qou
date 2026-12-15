---
# qou-jenr
$schema: bean/1.0.0
title: 'N46 Kesten/FPdim principle: does the fibre functor preserve FPdim? (conj:fibre-preserves-fpdim)'
status: todo
type: task
priority: normal
created_at: 2026-12-13T13:09:34Z
updated_at: 2026-12-14T23:39:31Z
parent: qou-nr46
---

Tracks conj:fibre-preserves-fpdim (added 2026-12-13, thread Close fundamental named choices, PR 14108). Principle: rank tau(V) = FPdim V, Kesten form n^{2k} <= C(k+1)^e dim Hom(1,V^{2k}). Proved: equivalent to n=2 given Catalan counts (FibreCoamenability.lean). Open: (a) derive the principle from the QU axioms or show it independent; (b) formalise dim Hom(1,V^{2k}) = Cat_k for TL in Lean; (c) the owner's remark that frame coaction gives Dirac jet order may bear on it. Do not close while the principle is open.
