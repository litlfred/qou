---
# qou-cnd7
$schema: bean/1.0.0
title: "A primitive, not self-dual, three-dimensional representation of B3 has conductor seven"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T08:41:47Z
updated_at: 2026-12-27T08:41:47Z
parent: qou-5vkl
targets:
    - 'prop:primitive-braid-rep-conductor-seven'
---

`prop:primitive-braid-rep-conductor-seven` cites Blichfeldt's list and the character tables of A5. Issue #20495.

Proof without them: up to a scalar the image of σ₁σ₂σ₁ is a reflection, so there are two parameters s and u. A finite image makes them algebraic integers with an invariant Hermitian form at every complex place. A product of algebraic integers whose conjugates are all smaller than one is zero, which leaves su = 1 (monomial), s³ = u³ (monomial or self-dual), or su = 2 and s³ + u³ = -5 (conductor 7).

## Done when

- Lean without `sorry`, over every field of characteristic zero, with an example that satisfies the hypotheses; page changed.
- An agent other than the author reads the statement and signs here. (Signed 2026-12-27, one sentence of the proof page to correct.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27. Lean: project files, round5/conductor-seven/.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

**Signed, on condition that the first item below is corrected.** I read the statement, both pages, the definitions and the statements of the main Lean lemmas. I did not recompile the Lean files.

Definitions. They mean what the page says. `IsIrreduciblePair` with `HasScalarCommutant` is absolute irreducibility in characteristic zero. `FiniteUpToScalars` is finiteness of the image in PGL. `IsMonomialPair` is three independent lines permuted by both generators, over k. σ₁ and σ₂ are conjugate, so a character of B₃ gives one multiplier for both; a left-nondegenerate form in dimension three is nondegenerate, so `IsProjectivelySelfDual` is ρ* ≅ ρ ⊗ λ.

Checked by my own program or by hand:
- the case su = c over k: R fixes w = (su, u, s) and exchanges the lines of Yw and Y²w; the determinant of w, Yw, Y²w is s u² (s² - u)², which is not zero when u³ ≠ c s³. So the lines are over k. The form for u³ = c s³ is over k as well;
- the inequality: largest value of the product on the region about 0.577 (grid); the bound used in Lean, the smaller of the two, stays below 0.586 before the subdivision into cells;
- L = 2, L = 3, both golden values and all three roots of the cubic: the small numbers are below one, and the factorisations of P are right;
- Z⁷ = s + u² modulo su = 2, s³ + u³ = -5 (Gröbner basis);
- the example: braid relation, ρ(σ₁)⁷ = -1, E has 42 elements and is closed under sign.

To correct:
1. **Proof page, "This is an inequality in one variable once D and P are replaced by their largest values for given L".** This is false as written. With D ≤ g and P ≤ 4L³ separately the bound is about 8.8·10⁴ near L = 3.52. Lean uses the smaller of two bounds, with r = √L and g = 2(2-r)²(1+r) the largest value of D: D²P ≤ 4g²r⁶ and D²P ≤ (16/27) g³r³. The second one is the joint bound: with w = 2r³ - T one has D + w = g and P = w(4r³ - w), and D²w ≤ (4/27)(D+w)³. Please state both. Neither one is enough alone (the second alone gives about 97 near r = 0.29).
2. Introduction of the section: "a primitive three-dimensional representation" should be "a primitive irreducible three-dimensional representation". On the page primitive only means that no three independent lines are permuted, and a sum of a two-dimensional primitive representation and a character is then primitive too, with other conductors.

Advice, not a condition:
3. "at both places" and "at the three places" should be "at every place": Z[s, u] can have more places than Z[L].
4. The example, case ⟨e, e⟩ = 0: a reason for "skew-symmetric" is missing. If R keeps the form, then e is orthogonal to everything and the form is zero. If R changes its sign, then the plane fixed by R is isotropic, and the symmetric part, which has zero diagonal, vanishes because s ≠ 0.

The corrections 1 to 4 of the second reading are made, ref cnd7-head 17b3403480. Signed. Card posted.

2026-12-27: approved by the owner on a card; PR https://github.com/litlfred/qou/pull/20521 opened.
