---
# qou-r57g
$schema: bean/1.0.0
title: 'FINDING: qbeta_5two_route57_on_the_cut_probe Gate G2 1501-point grid steps over two exact real-axis branch-cut crossings'
status: todo
type: bug
priority: high
tags:
    - nonexact-compute
    - qbeta
    - science-finding
created_at: 2026-12-23T02:09:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-sdx0
---

Discovered during the `qou-sdx9` `grid` cluster exact-compute sweep (PR #17925). Left untouched on `main` pending owner/science review.

## What happened
`computations/probes/qbeta_5two_route57_on_the_cut_probe.py` (`grid: 2`) checks Gate G2 ("zero interior branch-cut crossings") using a discrete 1501-point `linspace(0, 1, 1501)` grid.

Replacing the discrete grid with the exact linear/quadratic continuum equations for `Im(a_5(t)) = 0` and `Im(a_3(t)) = 0` **refutes Gate G2**: for every tested `a in {0.1, 0.3, y_3, 0.8, 0.95}`, the 1501-point grid stepped right over **two exact real-axis branch-cut crossings** in `t in (0, 1)`.

## Concrete example (`a = y_3 ≈ 0.43016`)
- `a_5(0.30077739) = +3.3247` in `[1, +inf)` (dilogarithm branch cut)
- `a_3(0.4447166) = -1.8618` in `(-inf, 0]` (logarithm branch cut)

## Action needed
Owner/science review of Route 57 Gate G2 and whether the probe verdict & any citing blocks need an owner card / retraction or path deformation.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from task `qou-sdx9` to nearest legal ancestor `qou-sdx0` (`bug` cannot have a `task` parent).
