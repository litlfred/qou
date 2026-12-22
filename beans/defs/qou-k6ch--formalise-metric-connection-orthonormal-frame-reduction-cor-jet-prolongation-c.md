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
updated_at: 2026-12-22T15:30:00Z
parent: qou-rtxm
---

cor:jet-prolongation-C (folio/quantum-observable-universe/lifting-and-descent/jet-prolongation-C.ts). Owner card 2026-12-11, verbatim: "Formalise core, cite Kobayashi–Nomizu" ("Prove metric compatibility of sum and tensor connections in Lean (Leibniz rule) and cite Kobayashi–Nomizu for the frame reduction"). Owner 2026-12-11: "external citation counts as a proof.... but then needs bean to formalize in lean".

Done on branch claude/rc-owner-jetc-2026-12-11: MathlibExt.DerivationConnection.jet_prolongation_metric (module MathlibExt.DerivationConnection) proves, over a commutative ring with a derivation, that sum and tensor connections are connections and preserve g1 ⊕ g2 and g1 ⊗ g2; hence ∇' = ∇^A ⊕ (∇^g ⊗ 1 + 1 ⊗ ∇^A) preserves g ⊕ (h ⊗ g).

Open: (1) the correspondence "a connection preserving a fibre metric = a connection on the bundle of orthonormal frames" is cited to kobayashi1963 (Foundations of Differential Geometry Vol. I) without a proposition number: the author agent had no copy and could not verify one (candidates: Ch. II §6 mapping/reduction of connections, Ch. III §1 connections in a vector bundle, Ch. IV §1–2 Riemannian connections). Check the book, then add provedIn { cite: "kobayashi1963", locator } to the block. (2) Formalise that reduction in Lean, together with the jet splitting J¹S ≅ S ⊕ (T*M ⊗ S) and metric compatibility of ∇^A (G-invariant g) and Levi-Civita on T*M.

## Done when

The locator is verified and recorded as provedIn on the block, and a Lean theorem gives the orthonormal-frame reduction of a metric connection (or the block's lean.ref covers the full statement).


2026-12-22 (thread "Prove cited descent and Bring results in Lean", session_01Qmmkt5SFscHwDpFEuB2awc): claimed (round-5 lane R5-N2, second half).
