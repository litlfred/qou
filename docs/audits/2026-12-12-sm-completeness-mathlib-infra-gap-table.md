# Mathlib infrastructure for a Standard-Model operator-completeness count: gap table (2026-12-12)

Owner ask (2026-12-12): "add in needed mathlib infra for SM completeness." Context: the SM-36
completeness thread (PR 13829) found no completeness theorem for the 36 operators. The shape of a
real argument is a Hilbert-series count of gauge-invariant operators by dimension, compared with the
catalogue. Scope here is Tier A (`QOU/MathlibExt`, zero `QOU.*` imports), Conditional only.

## Literature first
Molien (1897) series for finite groups; Weyl integration formula for compact connected Lie groups;
Stanley, *Invariants of finite groups and their applications to combinatorics* (1979); Henning, Lu,
Melia, Murayama, arXiv:1512.03433 (Hilbert series and operator bases; one generation d=2:1, d=4:7,
d=5:2, d=6:45 without derivatives). The Hilbert-series method is therefore known external
mathematics; the QOU contribution would be the comparison with the catalogue, not the count.

## Gap table (Mathlib checked in the restored tree, toolchain v4.24.0)

| Piece | Status | Where |
|---|---|---|
| Averaging projector onto invariants of a finite group, `IsProj` | exists | `Representation.averageMap`, `isProj_averageMap` |
| Ungraded Molien core: dim of invariants = average character | exists | `FDRep.average_char_eq_finrank_invariants` |
| Characters, tensor and dual characters, orthogonality | exists | `RepresentationTheory/Character.lean` |
| Weighted-graded polynomial ring, weight pieces = supported finsupps | exists | `MvPolynomial.weightedHomogeneousSubmodule`, `..._eq_finsupp_supported` |
| Rank of a weight piece = number of monomials of that weight | **built** | `finrank_weightedHomogeneousSubmodule_eq_ncard` |
| Finiteness of the fibre for positive degrees (torus charges in any additive monoid) | **built** | `finite_fiber_of_pos_degree` |
| Conditional class "catalogue = invariant basis" and its rank consequence | **built** | `CatalogueIsInvariantBasis` (completeness is a hypothesis) |
| Toy check: neutral degree-2 monomial count for charges +1, -1 | **built** | `toy_neutral_degree_two` |
| Graded character of `Sym^n` and the Molien series, diagonal elements | **built** | `MolienDiagonal.trace_diagAction_piece`, `sum_antidiag_eq_coeff_prod` (generic over a commutative ring) |
| Molien series for non-diagonal group elements; `Sym^n` as an `FDRep` | missing | needs eigenvalue extraction or a splitting field |
| Hilbert series as a `PowerSeries` equal to a product of `1/(1-t^d)` | **built** | `HilbertSeries.ncard_weight_eq_coeff_prod` (monomial count = coefficient of the product of geometric series, positive degrees) |
| Weyl integration for SU(2), then SU(3) | **SU(2) built, SU(3) next** | no analytic integration: the Haar functional on class functions is stated algebraically as a constant term of `f·Δ` on Laurent polynomials over any commutative ring. Files: `WeylSU2.lean` (characters, telescoping, orthonormality `haar_chi_mul_chi`, built); SU(3) after it. Mathlib has no compact-Lie-group Haar integration of class functions. |
| Weyl integration for SU(3) and SU(2)×U(1) on weight lists | **built (finite checks)** | `WeylSU3.lean`: six-term functional, `decide`-checked singlet counts (3⊗3̄, 3³, 8², 8³, Sym^n 8, Sym^n(H⊕H†)) |
| Weyl integration for U(n), every n: orthogonality of alternants | **built (general)** | `WeylAlternant.ct_alt_mul_altConj`: CT[a_α ā_β] = n!·δ_αβ for strictly decreasing α, β, over any commutative ring. Classical (Weyl; Macdonald, *Symmetric functions*, I.3; Bump, *Lie groups*, ch. 22) |
| Schur orthonormality and Molien–Weyl invariant count, U(n) | **built, Weyl character formula as hypothesis** | `ct_orthonormal_of_weyl` (n!·∫ s_λ s̄_μ = n!·δ), `ct_multiplicity` (CT[χ a_δ ā_δ] = n!·m_trivial given a decomposition of χ a_δ into alternants). The character formula is now proved (`WeylCharacter.weyl_character_formula`), and `WeylCharacter.ct_schur_orthonormal` states orthonormality with no hypothesis |
| Weyl character formula, Laurent form, and hypothesis-free orthonormality | **built** | `WeylCharacter.toLau` (X_i ↦ x_i) carries polynomial alternants to Laurent ones; `alt_delta_eq_unit_mul` (a_δ = unit · Vandermonde, by homogeneous degree); `weyl_character_formula` (∀ α ∃ s, s·a_δ = a_α); `ct_schur_orthonormal` (CT[s_λ s̄_μ a_δ ā_δ] = n!·[λ=μ]). Sorry-free, over a characteristic-0 domain |
| Weyl character formula, divisibility half | **built** | `AlternantDvd.vandermonde_dvd_alt`: ∏_{i<j}(X_j − X_i) divides every polynomial alternant over a char-0 domain (X_i − X_j prime via the kernel of X_i ↦ X_j). Sorry-free. Ref: Macdonald I.3 |
| SU(n) restriction, weight-list form | **built** | `Alternant.coeff_diag_weyl_eq_signed_sum`: coefficient of χ a_δ ā_δ at c·(1,…,1) = n!·Σ_τ sgn τ χ(δ − δτ⁻¹ + c·1). Summing over c is the SU(n) integral. Sorry-free |
| Derivative operators (conformal characters, EOM, IBP) | **evaluated, cited** | `computations/standard_model/sm_operator_count_derivatives.py` reproduces Henning et al.: d=6 one generation 84. EOM quotient and IBP factor cited from 1512.03433, not proved |
| Weight-list functional = Laurent constant term, U(n), all n | **built (general, no hypothesis beyond Weyl invariance)** | `ct_weyl_eq_signed_sum`: for Weyl-invariant χ, CT[χ a_δ ā_δ] = n!·Σ_τ sgn τ · χ(δ − δ∘τ⁻¹). At n = 3, δ = (2,1,0) the six shifts are those of `WeylSU3.haar3` |
| Fermion statistics: exterior powers on weight lists, Lorentz × SU(2)_W × U(1) | **built (finite checks)** | `FermionWeights.lean`: `altW` (Λ^n), Weinberg count 1 in Λ²L⊗Sym²H, dim-5 operators in the {L, L̄, H, H̄} sector without derivatives = 2. Sub-sector only, not the full field content |
| Gauge-invariant ring of SU(3)xSU(2)xU(1) (non-abelian part) | missing | would follow from the two rows above; torus part is covered by the weight-zero count |
| Operators with derivatives (Lorentz and equations-of-motion quotient) | missing | outside this pass |

What the built part gives: the abelian (torus, maximal-torus) slice of the count. The U(1)_Y neutral
monomials of a field-content family have an exact rank theorem. The non-abelian projection (Weyl
group averaging) is the open piece.

Nothing here is Derived: no statement says the 36 operators are complete; the class carries that as
a hypothesis.
