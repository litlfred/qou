---
# qou-vqbn
$schema: bean/1.0.0
title: 'Categorical instantons exist: a connection with self-dual curvature'
status: todo
type: task
tags:
    - result-completeness
    - lean
created_at: 2026-12-08T00:29:57Z
updated_at: 2026-12-08T00:29:57Z
parent: qou-u3jb
---

Prove conj:categorical-instanton-exists (block categorical-instanton-exists). The current Lean QOU.CategoricalInstanton.exists stores connection and curvature as independent endomorphisms with no F = nabla^2 law and only shows 0 ≫ star = 0. Repair: make CategoricalInstanton carry a CategoricalConnection (with Leibniz rule) and a curvature_formula field pinning the curvature to the square of that connection, then exhibit a flat connection (curvature zero, hence self-dual). Non-trivial examples by descent of the BPST instanton are a separate step.
