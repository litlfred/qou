---
# qou-lkfr
$schema: bean/1.0.0
title: "Left-invariant fields on Gamma\\PSL2(R): descent to the quotient and the Lie-algebra formulas"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T06:55:19Z
updated_at: 2026-12-27T07:11:42Z
parent: qou-5vkl
targets:
    - 'prop:reeb-beltrami-regular-flow'
---

`prop:reeb-beltrami-regular-flow` takes two standard facts as hypotheses ("cited inputs"): left-invariant data descend to the quotient, and the operators of (M, g_s) on left-invariant fields are given by the Lie-algebra formulas (with 2 div Def = -(Delta_H - 2 Ric) cited to Ebin and Marsden).

Plan:
1. Koszul uniqueness for a torsion-free metric connection, and transfer along a map of a Lie algebra into the vector fields (any commutative ring with 2 a unit).
2. Vector calculus on a parallelised three-manifold with structure group sl2, over the ring A of functions: connection, curvature, curl, div; Weitzenboeck and 2 div Def on all fields; restriction to constant fields.
3. The derivations F -> (m -> F'(m)(m x)) of smooth functions on an open set of a Banach algebra: bracket relation, and descent to functions invariant under a set of units acting from the left. For M_2(R), det > 0, units Gamma and the scalars this is the function ring of Gamma\\PSL2(R).

## Done when

- Lean without `sorry`; statement and proof page changed.
- An agent other than the author reads the statement and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

Issue #20487. Proved in Lean on ref a1e600a917 (patch in project files, round5/left-invariant): `MathlibExt/KoszulTransfer`, `QOU/Core/Sl2FrameCalculus`, `QOU/Transcendental/FluidDynamics/RightFields/*`. Waits for the second reader.

2026-12-27, second reading by "Prove cited formal-group results in Lean" (not the author). **Signed**, no error found. Lean files (as in lkfr.patch) read, not compiled again by me.

- Definitions, for the oriented orthonormal frame e₁ = X, e₂ = Y, e₃ = V/s with s > 0: `dFlat` is dα(u,v) = u α(v) - v α(u) - α([u,v]); `curlF` is ⋆d (the third coefficient has the factor 1/s because it belongs to V, not to V/s); `divF` is the trace of ∇z; `gradF`, `ricF` = Σ R(z,eᵢ)eᵢ and `roughF` = -Σ(∇ᵢ∇ᵢ - ∇ along ∇ᵢeᵢ) are the usual ones; `codiff` is (δβ)(w) = -Σ(∇ᵢβ)(eᵢ,w), which is +⋆d⋆ on two-forms in dimension 3; `divDef` is twice the divergence of ½ L_z g.
- Signs of item 4: derived by hand (exchange of the two covariant derivatives), and checked with my own program from the textbook formulas on a random polynomial field on the group, with s a symbol: Δ_H = ∇*∇ + Ric with Δ_H = curl curl - grad div, and 2 div Def = -∇*∇ + Ric + grad div, both exact. curl V = -sV and Ric(X), Ric(V) agree with the Lean values too.
- Descent paragraph: right. The fibres of U → M are the orbits of Γ̃·ℝ₊ (Γ̃ contains -1), a function on M is smooth exactly when its pullback under a surjective submersion is, and D_x is the derivative along the left-invariant field of x. The bracket D_{xy-yx} and the three brackets of X, Y, V are right.
- `fibre_rotation`, `operators_of_const`, `conn_unique`, `quotient_flow` say what items 1 to 4 say. "Constant" in Lean means killed by X, Y, V, which on the connected M is the same.

Optional: (a) the page says that the descent "is proved with the proposition". The identification of C^∞(M) with the invariant functions is in the prose proof and in the author's note only; one sentence on the page would be honest: "In Lean the smooth functions on M are, by definition, the invariant smooth functions on U." (b) `quotient_flow` is for any normed algebra; a corollary for M₂(ℝ), det > 0 and the given X, Y, V would make the case of the page visible in Lean. (c) The loose copy Sl2FrameCalculus.lean in the shared folder is older than the patch (no `fibre_rotation`).

2026-12-27: approved by the owner on a card; PR https://github.com/litlfred/qou/pull/20512 opened.

- 2026-12-27: merged to main as #20512.
