---
# qou-4f2x
$schema: bean/1.0.0
title: 'fibre-functor-atlas: general ground ring case'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:52Z
updated_at: 2026-12-22T09:45:32Z
parent: qou-uisz
---

prop:fibre-functor-atlas is now stated and proved for R an algebraically closed field (G = Aut^⊗(τ)). Missing case: a general commutative ground ring R, where non-emptiness of Isom^⊗(τ', τ'') (local triviality, fpqc) is not established. Either prove the gerbe statement fpqc-locally over R or keep the field hypothesis.

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-22T09:45Z thread "Drain the exposition backlog lane"

Re-measured on main 2ac0bf9141. The field hypothesis is gone: prop:fibre-functor-atlas now states "In any category ... the set of such isomorphisms is either empty or a torsor", with non-emptiness no longer claimed (Lean `fibre_functor_atlas_torsor`). The gerbe statement over a general ground ring moved to conj:fibre-functor-atlas-conjecture, tracked by qou-6w0j, which stays open.
