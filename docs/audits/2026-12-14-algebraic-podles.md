# Algebraic replacement for the Podleś citation in the fusion rule

Owner card, 2026-12-14: *"Algebraic lemma we need"* on "Which version of Podleś should I formalize?".
Thread "Prove the fusion rule with semisimplicity". Stacked on PR #14406.

## Target lemma

Let k be a field and q ∈ k with q² ≠ 1 (or q not a root of unity, if needed). Let O = O_q(SL₂) with the
fundamental comodule V, and let π : O → H be a Hopf quotient. If End_H(V) = k, then
End_H(V ⊗ V) = span{id, e}, where e = η∘ε is the cup–cap.

This is the step that `prf:fusion-rule-semisimple` currently cites from Podleś (1995). Podleś's
statement is for compact quantum groups (C*-algebras, real q). The lemma above is ring-level and
covers non-compact quotients such as the quantum Borel.

## Reduction

V ⊗ V = 𝟙 ⊕ W as H-comodules: e is an H-map and δ is a unit. ε identifies V with V^∨, so
Hom_H(𝟙, V⊗V) ≅ End_H(V) = k, and likewise Hom_H(V⊗V, 𝟙) ≅ k. The summand 𝟙 already uses
these, so Hom_H(𝟙, W) = Hom_H(W, 𝟙) = 0. Hence

  dim End_H(V⊗V) = 1 + dim End_H(W),

and the lemma is equivalent to **End_H(W) = k** for the three-dimensional W.

## Exact checks so far

- **Quantum Borel** (π(c) = 0): End_H(V) = 1 and End_H(V⊗V) = 2 at generic q, at q = 1 and at
  q = 2 (sympy, exact rank). Exploratory check, not a production probe. So the Borel quotient, which the
  compact setting never sees, does not break the lemma.
- **Quantum normaliser of the torus collapses for q² ≠ 1.** The classical counterexample is the
  binary dihedral family (Q₈ among them), cut out by ab = ac = bd = cd = 0. That ideal is a Hopf
  ideal of O_q as well. But in the quotient, multiplying ad − da = κ·bc (κ = ±(q − q⁻¹) ≠ 0) on the
  right by b gives κ·b²c = 0, since db and ab vanish. Multiplying the determinant relation
  ad − μ·bc = 1 by b then gives b = −μ·b²c = 0, and likewise c = 0. So at q² ≠ 1 the quantum
  normaliser is the torus, under which V splits and End_H(V) ≠ k. At q = 1, κ = 0 and the
  argument stops, which is where the binary dihedral groups live.

## Proof plan (to formalise)

1. The reduction above (ring-level, from `BridgeAFusionSemisimple`).
2. Over an algebraically closed field, a non-scalar f ∈ End_H(W) gives a proper nonzero
   subcomodule U ⊂ W of dimension 1 or 2 (kernel or image of f − λ).
3. Case dim U = 1: U = k·w with w a g-semi-invariant for a group-like g ∈ H. Write out the
   coaction on V⊗V in a, b, c, d and show, using the q-commutation relations and q² ≠ 1, that
   either π(b) = π(c) = 0 (torus, End_H(V) ≠ k) or w ∈ k·η (excluded since w ∈ W).
4. Case dim U = 2: dualise (W ≅ W^∨ via ε) to a one-dimensional quotient, and argue as in step 3.

Steps 3–4 are the substantive part. Each is a finite computation in the eight-generator
presentation, of the same kind as the normaliser collapse above.

## Literature (2026-12-14)

No algebraic classification of the Hopf quotients of O_q(SL₂) at generic q was found. The nearest
source is arXiv:1912.03113 (§8.1). It lists such a classification as an open question, and
classifies only the coideal subalgebras of U_q(sl₂), citing Vocke. Podleś (1995) is compact and
C*-algebraic. The target lemma is therefore new work, not a transcription of a published proof.

## Why degree two is not enough

Restricted to the degree-two coefficients, the kernel of π is a coideal of the matrix coalgebra
C_V ⊗ C_V. The possible quotients there include the binary dihedral pattern (the subalgebra
k ⊕ (k ⊕ M₂) ⊂ k ⊕ M₃). That pattern is excluded only by a degree-three identity, the b·(ad − da)
computation above. So the proof must use associativity in degree three, not the coalgebra
structure alone.

## Working notes on step 3 (semi-invariant case)

Self-duality W ≅ W^∨ reduces step 4 to step 3. A one-dimensional subcomodule k·w ⊂ W with
group-like g gives a nonzero H-map ψ : V ⊗ k_g → V.

- If V has no one-dimensional subcomodule, ψ is an isomorphism, given by P ∈ GL₂ with
  u·g = P⁻¹ u P. Applying the antipode, with S(u) = E uᵀ E⁻¹ and E = [[0, −q], [1, 0]], gives
  g·u = Q⁻¹ u Q with Q = (E⁻¹ P E)ᵀ. If g = 1, then ψ is a scalar and w ∈ k·η, which contradicts
  w ∈ W. So g ≠ 1, and the remaining task is to show that these two conjugation relations together
  with the q-relations force π(b) = π(c) = 0 in an adapted basis when q² ≠ 1. At q = 1 they do not:
  P = diag(1, −1) is the binary dihedral case.
- If V has a one-dimensional subcomodule (the Borel-type case), the exact Borel check covers
  π(c) = 0. A general Borel-type quotient still has to be reduced to that one.

## The pivotal character (2026-12-14, owner question "pivotal structure = transcription?")

The pivotal structure and the transcription are different objects. The pivotal structure is a
monoidal natural isomorphism X ≅ X^∨∨ inside C; the transcription τ is a strong monoidal functor
out of C. τ preserves duals, so it carries the pivotal isomorphism to a monoidal natural
automorphism D_X of the fibres. By Tannaka duality D is a character χ of the reconstructed Hopf
algebra, acting on V as diag(q⁻¹, q) up to the torsor choice. This is standard and is not yet a
block of the paper.

Because the pivotal structure lives on C, χ is a character of H_{V₀} for the subcategory generated
by V₀, so no quotient loses it. In step 3, an invertible one-dimensional subcomodule of W has
quantum dimension ±1, while the weights of W give q^{±2} or 1. So for q⁴ ≠ 1 the semi-invariant
line lies on the weight-zero line of W. That does not close step 3: at q = 1 the binary dihedral
sign line is also weight zero. It narrows the degree-three q-relation argument to one line.
