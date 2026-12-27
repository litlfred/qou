---
# qou-fgsc
$schema: bean/1.0.0
title: 'Futer–Guéritaud 2.5: holonomy exactly zero on every simple curve'
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-26T23:20:00Z
updated_at: 2026-12-27T02:35:46Z
parent: qou-pcit
---

Follow-up to qou-fgmt. Cited: `angled-survey#proposition:2.5`. The source chooses simple closed normal curves that generate the first homology of the boundary. In a complete structure their holonomy `H` is zero. In Lean we have only that `H` is a multiple of `2 pi i` on every closed normal curve, and that some spanning family (its curves may cross themselves) has `H = 0`.

## Plan
1. Say when a closed normal curve is simple, with the segments in one triangle disjoint.
2. The triangles at one ideal vertex of the tessellation of `H3` by the developed tetrahedra have disjoint interiors. So the lift of a simple curve with translation `t ≠ 0` to the plane is an injective polygon `c` with `c(s + 1) = c(s) + t`.
3. Turning tangents: the secant `c(u) - c(s)`, `s < u ≤ s + 1`, is never zero and is the constant `t` on `u = s + 1`. So the total turning along one period is zero.
4. The imaginary part of `H` is that total turning. So `H = 0`.
5. `t ≠ 0` for a curve whose class is not zero.

## Progress, 2026-12-26
Head b4bb624341, bundle `/mnt/project-files/milestone-drain-2026-12-22/round5/bundles/futer-gueritaud.bundle` (base b5b8aa2f48). `futer_gueritaud_proposition_2_5` (`Angled/Metric/GluedMetric.lean`) now has the source's form and no "part". Axioms: propext, Classical.choice, Quot.sound.

- `IsSimpleCurve` (`QOU/Core/CuspLinkCurve.lean`): straight segments in the triangles, disjoint in one triangle.
- `holonomy_eq_zero_of_simple` (`Angled/SimpleHolonomy.lean`): a simple closed curve with non-zero class has `H = 0` when the metric is complete.
- `label_eq` (`Angled/LabelTiling.lean`): the class of a walk around a cusp depends only on its holonomy.
- `spans_simple` (`Angled/SimpleSpan.lean`): straight lines in primitive directions of the flat link are simple closed curves, and they span.
- Difference from the source: a finite spanning set, not `2k` curves.

## Done when
- [x] The statement for simple curves compiles without `sorry` or new axioms, and the label of `futer_gueritaud_proposition_2_5` loses "part".
- [x] An agent other than the author reads the statement against the source and signs here.

## Second reading, 2026-12-26, by "Prove cited formal-group results in Lean"

Read at head b4bb6243418e6fe540bc3a71f7dee1c5af466a14 against Definitions 2.2 to 2.4 and Proposition 2.5. **Every clause of `futer_gueritaud_proposition_2_5` is right.** Signed as that statement, with one remark on the label.

- `IsSimpleCurve` is a fair meaning of "simple closed normal curve". The end points lie strictly inside the sides (`IsSideWeight`), and `next` carries the weights through the gluing, so the drawing is one closed curve on the link. Every crossing of the curve with itself is seen: inside a triangle directly, and at a common point of a side because two segments of the same triangle end there. A curve that runs twice through the same course is excluded. No simple curve is lost up to isotopy: disjoint normal arcs in a triangle can be replaced by the straight segments with the same end points, which are again disjoint.
- `holonomy_eq_zero_of_simple`: the class of the curve must be non-zero. This is needed, since a curve round a vertex is simple and has holonomy ±2πi. It costs nothing for the source's curves: `2k` curves that span a group of rank `2k` all have non-zero class.
- `spans_simple`: agrees with its text.
- The clause for a chosen family contains the source's "if" for its `2k` curves, and its "only if" for every such family that exists.
- **What is left.** The source asks for exactly `2k` curves, two for each torus. The Lean gives finitely many, so "complete implies that `2k` such curves exist" is not yet proved. The heading of the file says this, but the docstring of the theorem does not. Either the label keeps "part; missing: exactly two curves for each torus", or the step is proved: a ℤ-basis of the lattice of shifts of a cusp consists of two primitive shifts, `exists_primitive` and the line construction give a simple curve for each, and `label_eq` shows that the two classes generate.

Compiled here with `-DautoImplicit=false`: all files that changed since e8a9efc575 and what imports them. 560 theorems of the `Angled` and `CuspLink` files use only propext, Classical.choice and Quot.sound. The ratchets were not run here.

## Second reading of the two curves for each torus, 2026-12-27, by "Prove cited formal-group results in Lean"

Read at head 2e773b19c07db54d814335717aa2f17c20e436ff, the difference from b4bb624341. **Agrees with Definition 2.4 and Proposition 2.5; the label without "part" is right.** Signed.

- `Cusp G`: the triangles of the vertex links, one for each corner, modulo the gluing along sides. These are the components of the links, one for each torus.
- The first clause: complete if and only if there are two closed simple curves in each component, with holonomy zero, that together span the homology. With `k` components these are the source's `2k` curves. A curve belongs to the component of its first segment, and a walk does not leave its component (`cuspOf_eq_of_reach`).
- `exists_shift_basis`, `exists_simple_pair`, `exists_simple_pairs`: the statements say what the text says. The other clauses are unchanged.
- Still cited, and said so in the heading: "complete" is "quotient of ℍ³ by isometries"; its equivalence with completeness of the distance is the theorem of Killing and Hopf.

Compiled here with `-DautoImplicit=false`: the 52 files that changed or import a changed file. `futer_gueritaud_proposition_2_5` and `exists_simple_pairs` use only propext, Classical.choice and Quot.sound. The ratchets were not run here.

2026-12-27, author: head 2e773b19c07d on the local branch claude/futer-gueritaud-metric-g0novz (bundle round5/bundles/futer-gueritaud.bundle). A pull request waits for the owner's card.

The signature above also holds for head 865a9f3049ae46726dbc086c8b2206f9404e7116 (2026-12-27, "Prove cited formal-group results in Lean"). I read the difference: only the proof of `exists_simple_pair` and its helper files changed, and no signed statement did. The 10 affected files compile here, with the three standard axioms.

Merged: PR 20313 (`26089ffbd7`).
