---
# qou-sdx13
title: 'b_over_a_evaluator fits the surface coefficient c_S to measured ⁴He B/A'
status: todo
type: task
priority: normal
tags:
    - inverts-measured
    - no-fitting
    - nonexact-compute
created_at: 2026-12-04T20:15:00Z
updated_at: 2026-12-04T20:15:00Z
parent: qou-sdx0
---

computations/b_over_a_evaluator.py, fit_c_s_to_4he(): solves c_S so the predicted B/A equals AME2020 B/A(⁴He), i.e. it inverts a measured value into a parameter (c_S = −509.0027 after the AME2020 single-source change, −509.0026 before). The script header already calls it a "single-isotope placeholder fit" (class-a-acknowledged) pending the non-abelian Stokes derivation of c_S. Every other B/A it prints inherits the fitted c_S, so those rows are not predictions.

Not refitted or changed here (owner: no fitting except CAL-1/2/3). To close: derive c_S (Stokes boundary term), or retire the script's B/A rows as predictions and keep them only as a labelled fit. Found by the AME2020 single-source rerun (PR 11495).
