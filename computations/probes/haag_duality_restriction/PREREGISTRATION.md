# Preregistration: presheaf restriction from Haag duality (attack E2)

Date: 2026-12-13, written before any Lean was compiled.
Gap: E (causal presheaf axiom), structural-gaps synthesis, litlfred/qou PR #14200 §6, §11.

## Setting

An arbitrary braided monoidal category `C`. A region is an object `X`, its causal
complement an object `Y`, the joint system `X ⊗ Y`. The local algebra of the region is
the image of `End X` under right whiskering, `f ↦ f ▷ Y`; the complement's algebra is the
image of `End Y` under left whiskering, `g ↦ X ◁ g`.

**Haag duality** (Haag 1996, III.4; Vasselli arXiv:1211.1812 §3, "punctured Haag duality",
held in `library/arxiv-1211.1812v5`): the region's algebra is the commutant of the
complement's algebra. Categorical form: every `F : End(X ⊗ Y)` that commutes with all
`X ◁ g` is `f ▷ Y` for some `f`.

## Predictions (what the Lean must show, or fail to show)

P1. Locality is free: `f ▷ Y` commutes with `X ◁ g` in every monoidal category
    (interchange law). So the inclusion "region ⊂ commutant of complement" needs no axiom;
    Haag duality is exactly the reverse inclusion.

P2. Given Haag duality and faithfulness of whiskering (implied by a split vacuum
    `η ≫ ε = 𝟙` on `Y`), restriction `r : A(Y)' → End X` exists on the relative commutant
    `A(Y)'`, is unique, is a unital monoid homomorphism, and retracts whiskering.

P3. On `A(Y)'` the restriction equals the vacuum conditional expectation
    `F ↦ ι ≫ F ≫ π` of PR #14208. Equivalently, with a split vacuum, Haag duality holds
    iff `(ι ≫ F ≫ π) ▷ Y = F` for every `F` in `A(Y)'`.

P4. The PR #14208 no-go (`comm_of_restriction`) does not apply, because the restriction
    is defined on `A(Y)'` only, not on all of `End(X ⊗ Y)`.

P5. Restriction is transitive along `X ⊂ X ⊗ Y ⊂ (X ⊗ Y) ⊗ Z` (presheaf law, up to the
    associator).

P6. Braided form: Haag duality on `X ⊗ Y` is equivalent to Haag duality on `Y ⊗ X` with
    the complement moved by either crossing (over or under); the two crossings give the
    same transported condition.

P7. `HaagDual X (𝟙_ C)` holds for every `X` (no complement).

## What would count as a negative

Any of P2, P3, P5 or P6 failing in a general braided monoidal category (needing symmetry,
linearity or a ribbon structure). P6 failing would mean the axiom depends on a choice of
crossing, i.e. is not braided-invariant.

## Scope

No measured value enters. No content block, number or witness changes. Gluing is not in
scope; it is the aether thread's (PR #14117, `T0TraceGluing.lean`: presheaf, not sheaf,
for non-commuting events; Diekert–Métivier Projection Lemma).
