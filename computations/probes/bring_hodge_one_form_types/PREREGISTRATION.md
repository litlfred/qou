# Preregistration: S₅ types of the Hodge Laplacian on Bring 1-cochains (bean qou-02zy)

Date: 2026-12-15. Bean: qou-02zy ("Δ₁ Hodge Laplacian on Bring 1-cochains: typed spectrum
and Green function (60 = 29 + 23 + 8)"). The Green function and the harmonic projector are on
main (`QOU/BringsSurface/BringHodgeOneForms.lean`); the open part is the S₅-typed decomposition.

**Disclosure.** A scratch version of this computation ran once in a temporary directory before
this file was written, while checking that the bean's remaining step was finite. Its numbers
are not quoted here; the predictions below are the ones the bean and the main-branch Lean
already imply, stated before the committed probe runs.

## What is computed

From the dart model of the regular map {5,4} (darts = S₅, σ₀ = right multiplication by
(0 1 2 3), σ₁ = right multiplication by (0 4), faces = cycles of σ₀σ₁), build the cochain
complex C⁰ → C¹ → C² over ℤ (30, 60, 24), Δ₁ = d₀d₀ᵀ + d₁ᵀd₁, and the left S₅ action on
oriented edges. For each irreducible character χ of S₅ (by cycle type), form the isotypic
projector P_χ = (dim χ/120) Σ_h χ(h) R(h) in exact rationals, and find the eigenvalue
multiplicities of Δ₁ on im P_χ from the exact power traces tr(Δ₁ᵏ P_χ), k = 0..8, over the
candidate set {0, 2, 4, 5, 6, 7, 10, 5 ± √5}. Exact arithmetic throughout (Python integers,
`fractions.Fraction`, sympy for the 9×9 linear solve over ℚ(√5)). No float, no measured value.

## Predictions (pass/fail)

P1. d₁d₀ = 0 and every R(h) commutes with Δ₁.
P2. The Δ₁ eigenvalue multiset is {0⁸} ∪ (nonzero spec Δ₀) ∪ (nonzero spec Δ₂), i.e.
    2¹¹ 4⁵ 5⁴ 6⁵ 7⁴ from Δ₀ (`bring-tree-cotree.md`) and 4⁵ 6⁵ 10¹ (5 ± √5)⁶ from Δ₂
    (`BringDualLaplacianSpectrum.lean`): 0⁸ 2¹¹ 4¹⁰ 5⁴ 6¹⁰ 7⁴ 10¹ (5±√5)⁶ each.
P3. Each eigenvalue's eigenspace is a sum of whole isotypic pieces (the solve returns
    non-negative integer multiplicities divisible by dim χ).
P4. The harmonic space (eigenvalue 0, dimension 8) is a single isotypic type, of dimension-4
    irreducibles (H₁ of a genus-4 surface with an S₅ action whose holomorphic differentials
    are 4-dimensional).

No prediction is made about which 4-dimensional irreducible (standard or standard ⊗ sign)
carries the harmonic space under this left-action and orientation convention; the probe
reports it.

## Output

`probe.json` (written by `probe.py`), and `RESULTS.md`.
