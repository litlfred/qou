# Group-scheme view of analytic continuation, functional equations and associators (2026-12-05)

**Type:** literature-first analysis note. No compute, no Lean in this PR, no content blocks (so no KG node changes).
**Asked by:** ofri (project thread "Group-scheme view of analytic continuation and associators"), with the follow-up "which functional equations are valid in a scheme-theoretic approach, what may we patch together, and is there a (co)homology that measures it?"
**Companion:** the rational-associator audit, PR 12059 (affine pro-scheme torsor under GRT₁).

**Status tags used throughout:** `[classical]` = published theorem, cited. `[corpus]` = already in this repo. `[derived]` = my deduction from classical statements, not published as such. `[conjectural]` = open or unproved.
**Citation warning:** references below are from memory of the literature, not yet checked against `library/`. Only `drinfeld1991-quasitriangular` is known to be ingested. Treat page-level details as unverified until checked; section 8 lists what to fetch.

## 0. Short answer

1. A functional equation is *descent data*. "f(σx) = A(x) f(x)" for a group Γ acting on a space X says: A is a 1-cocycle of Γ with values in GL_n(functions), and a solution is a trivialisation of the corresponding twisted object. `[classical]`
2. What we may glue is exactly what satisfies the cocycle condition on overlaps; the obstruction to a global solution is a class in H¹ (torsors, Čech/fppf) or H² (gerbes), for the group scheme of symmetries of the local solutions. `[classical]`
3. Group schemes give analytic continuation a clean form only when a Galois/Tannakian group exists. Then continuation is a torsor statement: the solutions form a torsor under G = Aut^⊗(fibre functor), and monodromy/Stokes/connection data are points of G. `[classical]`
4. The "intersection of the associator and the group laws" has a precise reading, and it is not the commutative formal-group-law one. The associator equations (pentagon, hexagon) are identities in the **non-commutative Baker–Campbell–Hausdorff group law** of the pro-unipotent group exp L̂(x,y). The associators form a closed subscheme (a GRT₁-torsor) of that group scheme. Commutative formal group laws (Lazard) are the abelian shadow and carry no associator content over ℚ. `[derived]` from `[classical]` pieces.
5. Several clean-looking unifications are **not** theorems: that all functional equations among Γ-values are the shift, reflection and multiplication formulas (Rohrlich–Lang) and that grt₁ is free on odd generators (Deligne–Drinfeld) are both open. `[conjectural]`

## 1. The dictionary: functional equation = cocycle

Let a group Γ act on a space (or scheme) X, and let 𝒪 be the sheaf of functions in the chosen class (entire, meromorphic, formal, algebraic).

| Object | Cohomological meaning |
|---|---|
| Equation f(γx) = A_γ(x) f(x), γ ∈ Γ | A ∈ Z¹(Γ, GL_n(𝒪(X))) |
| Compatibility of two equations for commuting γ, δ | A_γ(δx) A_δ(x) = A_δ(γx) A_γ(x), the cocycle condition |
| Existence of a simultaneous solution f | the class [A] ∈ H¹(Γ, GL_n(𝒪)) is trivial |
| Two solutions | differ by an element of H⁰(Γ, GL_n(𝒪)), the Γ-invariants (periodic functions) |
| Uniqueness of the "right" solution (Γ-function) | not cohomological: an extra rigidity input (log-convexity, growth) |

This is routine group cohomology, `[classical]`. The point that matters for QOU is the last row: cohomology says solutions exist and form a torsor under periodic functions; it does not choose Γ(s) among them. Bohr–Mollerup, Wielandt and Artin supply that choice by analytic conditions.

## 2. Which equations glue

| Equation | Acting group | What the cocycle condition says | Status |
|---|---|---|---|
| Γ(s+1) = sΓ(s) | Γ = ℤ, free | no condition; H¹(ℤ, M) = M/(σ−1)M. Solvable in meromorphic functions on ℂ for any nonvanishing meromorphic multiplier (Weierstrass/Cousin, since ℂ/ℤ ≅ ℂ* is Stein). Solutions form a torsor under ℤ-periodic functions, i.e. functions on ℂ* | `[classical]` |
| Γ_q(s+1) = [s]_q Γ_q(s) together with periodicity of [s]_q under s ↦ s+ω, ω = 2πi/ln q | Γ = ℤ², lattice ℤ + ωℤ | cocycle holds; the pair of multipliers is a line bundle on E_q = ℂ/(ℤ+ωℤ) ≅ 𝔾_m/q^ℤ (Appell–Humbert). Trivial iff a simultaneous solution exists; the obstruction is a class in H¹(E_q, 𝒪*) = Pic(E_q), with degree in H²(E_q, ℤ) | `[classical]` for the statement; the application to Γ_q is `[derived]`, see §4 |
| Reflection Γ(s)Γ(1−s) = π/sin πs | D_∞ = ℤ ⋊ ℤ/2 (shift and s ↦ 1−s) | both sides are anti-periodic under the shift, so the ratio is ℤ-periodic. The cocycle condition holds and the equation is a consequence only *up to a periodic function*; that this function is 1 is a pole-and-growth (Liouville) argument, not a cohomological one | `[classical]` for the formula; the reading as a D_∞ statement is `[derived]` |
| Gauss multiplication Γ(ns) = (2π)^{(1−n)/2} n^{ns−1/2} ∏_k Γ(s+k/n) | the affine group ℤ[1/n] ⋊ nℤ | the factor n^{ns} is a non-constant multiplier: it is the cochain that trivialises a cocycle valued in ℂ*. I have **not** computed the class | `[classical]` formula; cohomological reading `[derived]`, class not computed |
| Pentagon, hexagon | associahedra, braid group B₃ | see §5: they are cocycle conditions in a cosimplicial/cobar complex, not equations in function values | `[classical]` |

Where an equation fails to glue, the failure is measured by: H¹(X, 𝒢) for 𝒢 the sheaf of symmetries of the local solution sets (torsor, Giraud), H² with abelian coefficients when local solutions themselves only exist up to a gerbe, and Čech cohomology of the cover for explicit computation. fpqc descent (Grothendieck, SGA 1 VIII; Demazure–Gabriel) justifies computing in the flat topology: quasi-coherent sheaves and their morphisms glue along fpqc covers, so for an affine flat group scheme G the groupoid of G-torsors is H¹_fppf(X, G). `[classical]`

## 3. Formal group laws: the commutative group-law side

- A one-dimensional formal group law over R is a power series F(x,y) with F(x,0)=x, F(F(x,y),z) = F(x,F(y,z)) (and commutativity). These associativity identities are the group-scheme axioms in coordinates.
- Lazard: the functor "FGLs over R" is represented by L = ℤ[x₁, x₂, …] (the Lazard ring), and Quillen: L ≅ MU_* (complex cobordism). `[classical]`
- Strict coordinate changes x ↦ x + b₁x² + … form a group scheme; (L, LB) is a Hopf algebroid, and the moduli stack of formal groups is M_FG = [Spec L / this group]. Quasi-coherent sheaves on M_FG are L-comodules; Ext over the Landweber–Novikov algebra / Hopf algebroid is the E₂ term of the Adams–Novikov spectral sequence (Ravenel, Hazewinkel). `[classical]`
- This is the precise cohomology that "measures which identities among formal group laws are coordinate-independent": H^s(M_FG, ω^{⊗t}).
- Rationally it is trivial: every FGL over a ℚ-algebra is isomorphic to the additive one via its logarithm, so there is no higher cohomology over ℚ. All the structure is p-torsion (heights, Morava stabiliser groups; Lubin–Tate theory). `[classical]`

Consequence for QOU: the commutative FGL contributes *no* rational obstruction theory. The q-integer/Jackson structure sits on the multiplicative law F(x,y) = x + y + βxy, β = q−1, and its Tate-curve completion (Tate uniformisation, Katz–Mazur). That is the formal group of E_q at the identity; it is where [s]_q and the q-difference equation live. `[derived]`

## 4. Analytic continuation as a torsor: differential and q-difference Galois groups

**Differential (classical).** For y′ = Ay, the Picard–Vessiot group G is an algebraic group, and the solution space is a G-torsor (Deligne's Tannakian formalism: Isom^⊗(ω₁, ω₂) is a torsor under Aut^⊗(ω₁)). In the regular-singular case Riemann–Hilbert (Deligne 1970) identifies the category with local systems and the Zariski closure of monodromy is G. In the irregular case G is topologically generated by monodromy, the exponential torus and the Stokes elements (Ramis density theorem; Martinet–Ramis). `[classical]` Analytic continuation along a path is then literally a point of G(ℂ).

**q-difference (classical).** For σ_q: x ↦ qx, a Fuchsian system σ_q Y = A(x) Y with A(0), A(∞) ∈ GL_n has canonical solutions X⁽⁰⁾ and X⁽∞⁾ near 0 and ∞. The Birkhoff connection matrix P = (X⁽∞⁾)⁻¹ X⁽⁰⁾ is σ_q-invariant, i.e. an elliptic function matrix on E_q = ℂ*/q^ℤ, with theta-quotient entries (Birkhoff; Sauloy 2003; Ramis–Sauloy–Zhang). Its role is the one the monodromy matrix plays in the differential case: **P is the clutching function that glues two local charts into a vector bundle on the Tate curve E_q**, and the Galois group of a Fuchsian module is generated by the exponent torus and the values of P (Sauloy; van der Put–Reversat). `[classical]` `[corpus]`: the repo already has the DRSZ recipe and a careful self-correction that the Birkhoff matrix is *not* the branch-selection datum of the SW sheets: see `docs/audits/2026-08-01-branch-selection-birkhoff-connection-matrix.md`. This note inherits that distinction: P is an invariant of a transcendental q-difference module, not of algebraic sheets.

**Application to Γ_q `[derived]`.** For |q|<1, Γ_q(s) = (q;q)_∞ (1−q)^{1−s} / (q^s;q)_∞. The factor 1/(q^s;q)_∞ depends only on x = q^s and so is a function on ℂ* solving a first-order q-difference equation; the (1−q)^{1−s} factor is what breaks ω-periodicity, by a *constant* multiplier. So Γ_q is a section of a line bundle on E_q whose class is the constant multiplier, and the Z² picture of §2 applies verbatim. This is a reformulation of known identities; I have not checked it against the threads on Euler-product cut and Jackson sums, and it should be before anyone cites it.

## 5. The associator side

**Classical statements.**
- Drinfeld: associators over a field k of characteristic 0 form a scheme M(k) defined by the pentagon and two hexagon equations inside exp L̂(A,B), the group-like completion of the free Lie algebra; GRT₁(k) acts simply transitively, so M is a GRT₁-torsor (Drinfeld 1991; Furusho 2010 showed pentagon implies hexagon). `[classical]`
- Φ_KZ(A,B) is the regularised holonomy of dg = (A/z + B/(z−1)) g from 0 to 1, with coefficients multiple zeta values. It is a point of M(ℂ), *not* of M(ℚ). `[classical]`
- Existence of an associator over ℚ: Drinfeld 1991 and Bar-Natan 1998 (via the Kontsevich integral). I am not certain which argument is cohomological and have not checked. `[classical]`, source of the argument unverified.
- Deligne–Goncharov: the motivic fundamental groupoid of ℙ¹∖{0,1,∞} is mixed Tate over ℤ; the motivic Galois group U of MT(ℤ) is pro-unipotent; Ext¹_{MT(ℤ)}(ℚ(0), ℚ(n)) = K_{2n−1}(ℤ)⊗ℚ, of dimension 1 for odd n ≥ 3 and 0 for even n ≥ 2, and Ext² = 0, so U is free on generators in odd degrees ≥ 3. Brown proved the generation statement behind "ζ(odd) generate all periods" (2012). `[classical]`
- Deligne–Drinfeld conjecture: grt₁ is free with one generator in each odd degree ≥ 3. U maps into GRT₁; whether this is an isomorphism is `[conjectural]`.
- Obstruction theory: deformation of a coassociative coproduct and of associators is governed by the Hochschild/Harrison/Amitsur-type cosimplicial complex; the pentagon is the 2-cocycle condition in the Mac Lane sense; Drinfeld twists change Φ by a coboundary. Etingof–Kazhdan and Kontsevich/Tamarkin show obstructions vanish in the relevant range. I cite the shape of the argument only; exact cohomological indices (which H² or H³ of which complex) are **not verified here**. `[classical]` in outline.

**The precise form of "associator ∩ group laws" `[derived]`.**
Let U = exp L̂(x,y) over ℚ, a pro-unipotent group scheme. Its group law is the non-commutative BCH series H(x,y) = log(eˣ eʸ), which is a formal group law in non-commuting variables; the commutative (Lazard) laws are its abelianisation. Then:

> **M ⊂ U** is the closed subscheme cut out by the pentagon and hexagon equations, where every product in those equations is the BCH group law of U (and its images under the iterated-coproduct maps U → U⁴, U⁶-type embeddings of the little-disc operad). M is a torsor under GRT₁, which acts by an automorphism subgroup of U.

So the associator equations *are* functional equations of the BCH formal group law, and the "intersection of the associator and the group laws" is M ⊂ U. It is not an intersection of two unrelated schemes; it is one scheme cut out by cocycle conditions in one group. The commutative FGL side enters only through U^{ab} = 𝔾_a², which sees no pentagon content.

**Where analytic continuation enters.** Φ_KZ is a point of the Betti-to-de Rham comparison for the path torsor from the tangential base point at 0 to the one at 1. Continuation along a path γ is the Betti side; the associator equations are the statement that this path torsor is compatible with composition (groupoid structure) and with the braid/hexagon symmetry. `[classical]` (Deligne–Goncharov, Furusho). Nothing here is q-deformed.

## 6. What a clean statement would be, and what is not

| Claim | Status |
|---|---|
| Functional equations with group Γ ↔ Z¹(Γ, GL_n(𝒪)); existence ↔ vanishing of the class; solutions ↔ torsor under invariants | `[classical]` |
| Γ_q-type equations on E_q are line-bundle data on the Tate curve; Birkhoff matrix P is a clutching function; the Fuchsian Galois group is generated by the exponent torus and P-values | `[classical]` (Sauloy; RSZ; vdP–R). The Γ_q instance is `[derived]` |
| Associators ⊂ BCH group scheme U cut out by pentagon/hexagon, a GRT₁-torsor; Φ_KZ the continuation of the KZ connection | `[classical]` |
| U_MT(ℤ) is free on odd generators (Ext² = 0) | `[classical]` (DG, Brown) |
| grt₁ ≅ Lie(U_MT(ℤ)) (Deligne–Drinfeld) | `[conjectural]` |
| The shift, reflection and multiplication formulas generate **all** multiplicative relations among Γ(a/b)/√π (Rohrlich–Lang). Deligne/Koblitz–Ogus prove it for the relations forced by Hodge cycles, so the open part is the equivalence with the formulas | `[conjectural]` in full |
| A single statement "analytic continuation = a morphism between a q-difference Galois group and GRT₁" | **not available**; no such theorem is known to me, and I would not state it as a conjecture without an owner-framed question |
| Hopf-algebroid / stack picture of formal groups governs q-Gamma or the associator over ℚ | **no**: rationally the stack is trivial (§3) |

**What group schemes give, plainly.** (i) A uniform language: equation = cocycle, solution = trivialisation, continuation = a point of a Galois group. (ii) Correct bookkeeping of obstructions: H¹ and Pic for existence, invariants for non-uniqueness. (iii) Rigidity from Ext²=0 on the motivic side, which is the only place a *vanishing* theorem makes the picture genuinely tight. It does not give new numerical content, and it does not by itself select Γ among its solutions.

## 7. Link to the repo's open threads

- **Associator thread (PR 12059):** this note supplies the ambient group (§5): the affine pro-scheme torsor lives inside the BCH group U, and the adelic/pole analysis there should use the same U. Nothing here contradicts that audit; I have not read its body line by line.
- **q-Gamma threads (analytic continuation, Euler-product cut, Jackson sum):** §2 and §4 give them a common statement: on E_q, Γ_q is a section of a line bundle with constant multiplier. Whether their "holomorphy in the index" results are exactly the vanishing of a class is not shown.
- **ln filtration / Tate curve / Rees stack thread:** the Tate curve E_q is the base on which the q-difference modules of §4 become bundles. The Rees-stack filtration is a different structure (a weight/Hodge-type filtration) and I do not claim it is the same group scheme.
- **Strangler / constructive strata:** none of the statements here are about constructive provability.

## 8. Suggested next steps (not done)

1. Fetch and check against `library/`: Sauloy 2003; Ramis–Sauloy–Zhang (Astérisque 355); Deligne–Goncharov; Furusho 2010; Brown 2012; Lazard/Quillen; Ravenel's Green Book; a reference for Rohrlich–Lang and Deligne's Hodge-cycle theorem.
2. Lean (sorry-free) is natural for the small algebraic part only: the Z²-cocycle compatibility a(σ₂x)b(x) = b(σ₁x)a(x) as a necessary condition for a simultaneous solution over a commutative group of values, and that on a free orbit it is also sufficient. I did not write it: no Lean toolchain was available in this container, and I will not push unchecked Lean.
3. A decision for the owner, if wanted: whether to record the BCH reading of the associator equations (§5) as a remark in the associator content block, and whether to open a conjecture-tagged block for "Γ_q as a line-bundle section on E_q with constant multiplier" once checked against the Γ_q threads.

---
_Generated by [Claude Code](https://claude.ai/code)_
