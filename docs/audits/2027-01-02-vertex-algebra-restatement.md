# Restating the vertex-algebra presentation conjectures (2027-01-02)

Beans qou-d7x7, qou-0krv. Handed over by the Habiro/mass-theory thread. Main at a173710e2db.

Literature: Jones, Ann. Math. 126 (1987) 335–388 (Hecke algebra representations of braid groups and link
polynomials); Wenzl, Invent. Math. 92 (1988) 349–383 (Hecke algebras of type A_n and subfactors);
Goodman, de la Harpe, Jones, *Coxeter Graphs and Towers of Algebras*, MSRI Publ. 14 (1989), ch. 2–3
(Markov traces, conditional expectations E(σ_n) = z).

## What the conjecture says

(a) the generators, acting on V_0^{⊗n}, satisfy the 25 (24) relations; (b) the kernel of the action is the
radical of the trace form.

## Sort of the 25 plain relations

- **Proved on main for the Jimbo action (braid, cup, cap, trace):** QU-1a, QU-1b, QU-1c, QU-1d
  (`vertex_algebra_QU1_relations_on_tensor_powers`); QU-3a, QU-3b (`jimboMarkov`, z = q³/(q²+1)).
  Part (b) for these generators: `JimboActionKernel.ker_jimbo_eq_traceRadicalIdeal` (ordered fields).
  So the braid part of the conjecture is already a theorem.
- **Not relations among operators** (statements about the algebra, not equations in the generators):
  QUO-1 (a determinant is nonzero), QUO-2 (an iff characterising the centre; proved as a proposition),
  C-4a (Euler characteristics), C-5 (itself says "open"), C-6 (defines Betti numbers), C-8 (an iff),
  C-9 (a rank), C-3 (a Kronecker delta over braid classes). A quotient of a free algebra by these is
  not defined.
- **Generators with no action on V_0^{⊗n}:** μ, Δ, S, ε (QU-2b, QU-2d: the catalogue defines them on
  braid closures, line 62), L_{-1} and the modes a_m = tr_M(Ř z^m) (QU-4a: scalars in R[z], not
  operators), d, d_q, ⋆, ξ, ω_V (C-1, C-2, C-7, C-7a, QUO-3b, QUO-4, C-10). Part (a) cannot be checked
  for them because "acting on V_0^{⊗n} as the catalogue describes" is not given.
- **Normalisation:** C-4b tr_M(id) = −6. The Jimbo trace has tr(1) = 1; −6·tr is also Markov. A
  normalisation choice, not a relation to prove.

## Jet version, extra findings

- Same sort for J-1a..J-6 and JC-1..JC-9 (J-2b S(σ) = σ − (q − q⁻¹) = σ⁻¹ follows from J-1a).
- **Descent relations D-1..D-4 are on the wrong object.** τ̂_n is defined on End_C(A_n) (foundations,
  brane-boundary-structure), not on H^{(n+1)}(q). If one reads it on H^{(n+1)}: D-2, τ̂(σ_new) = 0,
  kills a unit, so τ̂ is not multiplicative (`JetDescent.not_multiplicative`, compiles), and it is not
  the Markov conditional expectation, which sends σ_n to z ≠ 0 (`markov_parameter_zero`). It can only be
  a linear idempotent, and the catalogue does not say which.

## Verdict

Reduce. The braid/cup/cap/trace part is proved on main (both (a) and (b)). The rest is not a
well-posed statement: a third of the list are not equations, and most remaining generators have no
action on V_0^{⊗n}. Proposed restatement (needs Carl's tap): a proposition for the braid part, citing
the proved Lean; the catalogue stays a remark; the conjecture narrows to the relations whose
generators get a defined action, or is retired to fsh-guts with consent.

## What this PR does (owner card 2027-01-02 10:12Z, "PR: proposition plus narrowed conjecture")

- New `prop:vertex-algebra-braid-action` with proof: the braid, cup, cap and trace part, citing the proved Lean.
- `conj:vertex-algebra-presentation` now defines 𝒫 by its sixteen equational relations and asks for an extension of the
  braid action; `conj:vertex-algebra-jet-presentation` likewise with eighteen, and a linear idempotent descent map.
- The catalogue count sentences say which entries are equations. Lean `QOU/Audit/JetDescent.lean`.
- Old wording: fsh-guts `retired-blocks/vertex-algebra-restate-2027-01-02`. No number or accuracy row moves.
