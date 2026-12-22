---
# qou-joh9
$schema: bean/1.0.0
title: 'Prove Johansson''s Lemma 3.9 in Lean: Bessel functions at the Airy edge'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - cited-result
created_at: 2026-12-22T20:29:00Z
updated_at: 2026-12-22T23:20:24Z
parent: qou-fpjy
---

`JohanssonLemma39` (arxiv-math-9906120v3, Lemma 3.9) was a named hypothesis in `QOU/Transcendental/BraidKnotOctonion/JohanssonBesselEdge.lean`.

Claimed and proved 2026-12-22 by thread "Work the backlog, lane 1 of 3 (evening)", branch `claude/biane-characters-concentrate` (together with qou-bia2): `johanssonLemma39`, standard axioms only. Both the bound (3.41) and the uniform Airy limit (3.42), for Bessel functions of every real order.

Reusable, in `QOU/Transcendental/MathlibExt/SchlafliBessel/`: Hankel's integral for 1/Γ (`im_contour_hankel`), Schläfli's integral for real order (`im_contour_schlafli`), the Airy function as an integral on the ray of angle π/3 (`airyAi_eq_ray`).

## Done when

The branch is merged.

## Completed 2026-12-22T23:20:24Z

Merged in PR #17653 (thread "Work the backlog, lane 1 of 3 (evening)").
