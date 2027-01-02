# The q-Langlands statement for a torus under the twist definition (2027-01-02)

Question (coordinator, after PR #22902): does the q-geometric Langlands statement hold for a torus, with
the D_q-modules of def:dq-module-bun-g and the Chern-class condition of prop:dq-module-support? If it
does, state it as a proved case.

## Literature first

- Ben-Zvi–Nadler, *Betti geometric Langlands* (arXiv 1606.08523), §4.3 and §4.10: the Betti torus case
  and the twisted version with monodromy q. The torus has no unipotent radical, so the Whittaker model
  is the stalk at a point.
- On main already: thm:q-gl-betti-torus (Lean `MathlibExt.BettiTorus.betti_correspondence`,
  `spectral_shift`) and the case of tori in prop:dq-module-support.

## Result (prop:q-gl-torus-case, Lean `QOU/QGeometricLanglands/TorusCase.lean`)

1. Property 1, as reworded in #22902, holds for a torus for every unit q. The Hecke shifts for
   λ₀ ∈ Λ♯ correspond to characters, and the object P that corepresents the stalk at a point of degree 0
   goes to the structure sheaf.
2. It does **not** fix L_q. Every character χ : L → R^× gives an automorphism X_v ↦ χ(v) X_v of the
   quantum torus (`twist`). The twisted equivalence has the same Hecke and normalisation properties.
3. Over a domain the twisted equivalence is isomorphic to L_q only if χ = q^{ω(w,·)} for some w
   (`char_eq_of_commute`), and in that case it is isomorphic (`commute_basis`).
4. For q not a root of unity, with 2 ≠ 0 and L ≠ 0, a sign character is not of that form
   (`sign_char_not_inner`). At q = 1 only χ = 1 is (`char_eq_one_of_commute_one`). At q = 1 the
   ambiguity is translation by Ť-local systems.
5. Nothing needs q outside the roots of unity. This is at odds with property 4 of the conjecture,
   which says L_q degenerates at roots of unity.

The twists are not the only normalised equivalences: X_v ↦ X_{−v} gives another (independent reader).

## The smallest missing premise

Uniqueness needs more than property 1. Classically the Hecke functors at each point x, with their
dependence on x, remove the twist. At generic q and non-degenerate κ we have Λ♯ = 0, so no Hecke
functor is left, and a further structure (an action on the automorphic side that L_q must respect) is
needed. The page says this and proposes no such structure.

## Not in Lean

- The step from a natural isomorphism to the element u (evaluation at the structure sheaf, naturality
  for right multiplications).
- The corepresentability in item 1.
- The passage from bundles to the Heisenberg group (as on main).

No measured values anywhere.
