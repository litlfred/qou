---
# qou-vipn
$schema: bean/1.0.0
title: 'DP-3 ToddDilogExpansion: integer Todd recursion over R'
status: completed
type: task
priority: normal
tags:
    - constructive
    - divided-powers
created_at: 2026-11-29T14:24:41Z
updated_at: 2026-12-02T06:10:55Z
parent: qou-ifwe
---

QOU/Nuclear/ToddDilogExpansion.lean: Todd(t)(1 − e^{−t}) = t over ℚ, and the ħ-expansion of log (x;q)_∞ with coefficients B'_n/n!. todd_mul_oneSubExpNeg gives the R form. To do: a Lean bridge proving B'_n solves the recursion (from Mathlib sum_bernoulli' or todd_mul_one_sub_exp_neg); so far checked to n ≤ 11 in exact arithmetic only. Consider the Cayley–Kummer twist (c^{2r} − 1) from qou-dfrg for integral coefficients.


- **2026-12-01 (`17:07 EST` Owner Milestone Consolidation):** Re-parented from retired milestone `qou-b86f` onto unified milestone **`qou-ifwe`**.


- **2026-12-02T05:42Z (`merge-steward`):** Completed (DP-3 ToddDilogExpansion `[CommRing R]` + pure-integer `dyadicToddInt` recurrence) and landed on `origin/main` via **`PR #10832`** (`4a445a3f4d1b` -> **`869c505eb67fdef475dc571fdd69e68b6dddb8f7`**).
