---
# qou-k6ch
$schema: bean/1.0.0
title: 'Formalise in Lean the reduction of metric connections to orthonormal frames, and pin the Kobayashi–Nomizu locator (cor:jet-prolongation-C)'
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T20:56:29Z
updated_at: 2026-12-24T00:50:54Z
parent: qou-rtxm
---

cor:jet-prolongation-C (folio/quantum-observable-universe/lifting-and-descent/jet-prolongation-C.ts). Owner card 2026-12-11, verbatim: "Formalise core, cite Kobayashi–Nomizu" ("Prove metric compatibility of sum and tensor connections in Lean (Leibniz rule) and cite Kobayashi–Nomizu for the frame reduction"). Owner 2026-12-11: "external citation counts as a proof.... but then needs bean to formalize in lean".

Done on branch claude/rc-owner-jetc-2026-12-11: MathlibExt.DerivationConnection.jet_prolongation_metric (module MathlibExt.DerivationConnection) proves, over a commutative ring with a derivation, that sum and tensor connections are connections and preserve g1 ⊕ g2 and g1 ⊗ g2; hence ∇' = ∇^A ⊕ (∇^g ⊗ 1 + 1 ⊗ ∇^A) preserves g ⊕ (h ⊗ g).

Open: (1) the correspondence "a connection preserving a fibre metric = a connection on the bundle of orthonormal frames" is cited to kobayashi1963 (Foundations of Differential Geometry Vol. I) without a proposition number: the author agent had no copy and could not verify one (candidates: Ch. II §6 mapping/reduction of connections, Ch. III §1 connections in a vector bundle, Ch. IV §1–2 Riemannian connections). Check the book, then add provedIn { cite: "kobayashi1963", locator } to the block. (2) Formalise that reduction in Lean, together with the jet splitting J¹S ≅ S ⊕ (T*M ⊗ S) and metric compatibility of ∇^A (G-invariant g) and Levi-Civita on T*M.

## Done when

The locator is verified and recorded as provedIn on the block, and a Lean theorem gives the orthonormal-frame reduction of a metric connection (or the block's lean.ref covers the full statement).


2026-12-22 (thread "Prove cited descent and Bring results in Lean", session_01Qmmkt5SFscHwDpFEuB2awc): claimed (round-5 lane R5-N2, second half).

2026-12-22 (same thread): Lean done on branch claude/project-thread-o8iu95 (c5ee325e2a), sorry-free, standard axioms. `MathlibExt/MetricConnectionFrames.lean`: `metricConnectionEquiv` (covariant derivatives preserving g = connections on orthonormal frames, as skew-valued local forms with the gauge rule), `jet_prolongation_frameConnection` (applied to the prolonged connection; new lean.ref of cor:jet-prolongation-C), `jetSplitting` (J1 E = E + Omega (x) E from a connection). About 450 lines; works over an open set with an orthonormal frame, over any commutative ring with derivations. Metric compatibility of nabla^A and Levi-Civita stay hypotheses, argued in prose. Locator in Kobayashi-Nomizu not verified (book not available). Waits for the owner card to open the PR.

2026-12-22: draft PR #17438 (issue #17437) opened after the owner card "Open PR, correct the metric". Merging needs its own card.

2026-12-22: Lean part merged in PR #17438 at 21:45Z (d2e1eaf5480d): `metricConnectionEquiv`, `jet_prolongation_frameConnection`, `jetSplitting`. Still open: the locator in Kobayashi-Nomizu, not verified because the book is not available.

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. Next: only the Kobayashi-Nomizu locator, which needs the book.
