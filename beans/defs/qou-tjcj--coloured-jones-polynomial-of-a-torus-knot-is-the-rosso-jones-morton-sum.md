---
# qou-tjcj
$schema: bean/1.0.0
title: "The coloured Jones polynomial of the closed torus braid equals the Rosso-Jones and Morton sum, for every torus knot and colour; polynomial growth at roots of unity"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T17:55:00Z
updated_at: 2026-12-27T17:55:00Z
---

`MathlibExt.TorusJones.torusJones` is defined by the formula of Rosso-Jones and Morton; the pages cite the identification with the coloured Jones polynomial (`prop:b1-torus-knot-rows-theorem` item 3, `prop:habiro-trefoil-cyclotomic-expansion`).

Route: (1) the double braiding on a highest weight vector of weight c in V_a ⊗ V_b is s^(C(c)-C(a)-C(b)), C(x) = x(x+2); (2) so the full twist is a scalar on the highest weight vectors of V_d^(⊗p); (3) the p-th power of the operator of the torus braid is scalar there, so its trace is a constant times a power of s, and the constant is read off at s = 1, where the braiding is the flip; (4) sum over weights; (5) values at roots of unity by `Good.torusJones_root`.

## Done when
- [x] Lean: the identity, for every coprime (p, t) and every colour.
- [x] Lean: at most polynomial growth of the Kashaev invariant of a torus knot.
- [x] Pages (issue #20960).
- [x] Second reading (signed 2026-12-27, on one condition); owner card; merged.

2026-12-27: `coloured_jones_torus_knots`, `torus_knot_kashaev` compiled, standard axioms; `b1_torus_knot_rows` no longer assumes the growth. Head 1230f3a3d210 on claude/project-thread-g0novz.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 1230f3a3d210: both theorems with their proofs, the changed pages, and the Lean statements with the definitions they use. **Signed on one condition**, which concerns the proof text of `torus-knot-kashaev-invariants`. Both statements are right.

**What agrees**

- `coloured_jones_torus_knots`. `T` is u and q = T^4. `torusBraid n t` is (σ_0 ⋯ σ_{n-1})^t on n + 1 strands, so p = n + 1. The weights are y = d - 2x with d = N - 1, and all exponents are those of the page. `exp₁` and `exp₂` are e₁ and e₂, with g as a natural number, which is exact for coprime s and t. Morton's form is stated for both braids. Item 3 holds at every unit of every commutative ring.
- `torus_knot_kashaev`. r = e^{πi/(2N)}, so q = r^4 = e^{2πi/N}. `preExp s t 0` is c, `flatSum s t N` is F_N, and the factor is √(2st) N^{3/2} e^{-3πi/4}. Item 1 is about Kashaev's own operator `kashaevEnh`.
- `b1_torus_knot_rows` has only the Chern–Simons values left as a hypothesis. The sign (-1)^k is right.
- Proofs: the scalar of the full twist, the constant a_c = n_c - n_{c+2}, the framing factor, the collection of terms, both completed squares, the symmetry in s and t, the pairing y ↔ 1 - y for two strands, the Fourier transform of χ, the zeta value -2st F_N, and the powers of N and st are right.

**Independent programs**

- The closed braid, computed from the R-matrix of U_q(sl2) at a numerical u, agrees with Rosso–Jones and Morton for T(2,1), T(2,3), T(2,5), T(3,4) as braids on s and on t strands, for colours up to 4 (not every pair of colour and braid). The trefoil values agree with Habiro's sum for N = 2, 3.
- For T(2,3), T(2,5), T(3,4), T(3,5) and N up to 400, the remainder R_N computed from Morton's formula tends to 1. This includes odd N, where (-1)^k and (-1)^((N-1)k) differ.

**Condition.** The proof says that A(r) is "the integral along the vertical ray that ends at r". It is the integral along the vertical ray that starts at 0; r enters only through the factor (r - z)^{-3/2}. In Lean this is `ray (theta χ) (-1/2) (-3/2) (π/2) r`, an integral over t = iy, y > 0, of θ(t) t^{-3/2} (1 - r/t)^{-3/2}. A numerical integral along the ray from 0 gives R_N for T(2,3) up to one constant factor. This matters for the argument: the ray from 0 does not move with r, which is why A is continuous at r = 0.

Suggested text for the paragraph: "The theta series θ(z) = Σ χ(n) e^{2πi n² z} is modular of weight 1/2, and Θ_χ(τ) is a constant times the sum of the integrals of θ(z)(τ - z)^{-3/2} along two rays from 0, one on each side of τ. Let τ tend to a rational r ≠ 0 and turn both rays into the vertical one. One of them has to cross r, and the modular transformation of θ evaluates the difference." Then: "A(r) is the integral along the vertical ray from 0, with the factor (r - z)^{-3/2}."

**Suggestions**

- "for real r ≠ 0 rational" should be "for every rational r ≠ 0 at which Θ_χ has a boundary value". At other rational points there is no finite limit.
- Item 1 is given in the proof as the theorem of Murakami and Murakami. It is proved in Lean here (`kashaevEnh_openInv`), so the page can say so.
- In the proof of Rosso–Jones, say that the decomposition into irreducible summands is taken over the field ℚ(u).

Lean: the 1578 files of the repository that the three theorems need were compiled, 882 of them reused unchanged from my earlier runs, without error or `sorry`. Axioms of all three: propext, Classical.choice, Quot.sound.

**Condition settled, read at ba0bb68c26 (head 3c621e2877, PR 20964).** The proof now takes both rays from 0, lets one of them turn across r, and has r in A(r) only through the factor (r - z)^{-3/2}. The three suggestions are in. The Lean files are unchanged since the reading.

2026-12-27: PR #20964 merged.
