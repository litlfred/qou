# The vev loop sign as a pivotal twist (2026-12-19)

Follow-on to [2026-12-19-ew-vev-continue.md](2026-12-19-ew-vev-continue.md) §2 (PR #15736), owner reply "all" to
the electroweak follow-on card (2026-12-19 03:44Z). Lean only, no content block changes, no number changes.

## The tension

`EwLoopClosedThroughEps` (σ = −1) closes the doublet loop with the ε pairing `V ⊗ V → R`. A hypercharge
scalar `u` acts on `V ⊗ V` by `u²`, so an ε pairing is invariant only if `u² = 1`
(`VevDoubletLoopClosure.eps_closure_hypercharge`). The corpus Higgs has `y_H ≠ 0`, so if the vev loop is the Higgs
field, the ε closure is not hypercharge invariant and the + closure (σ = +1) is forced.

## Literature

Pivotal structures on `Rep(G)` form a torsor under `Aut_⊗(id) ≅ Z(G)` (Bartlett, *Fusion categories via string
diagrams*, arXiv:1502.02882, §5.2, citing Müger; held in `library/arxiv-1502.02882v2/`). The corpus already records
that the loop sign "does not single out a pivotal structure; changing the pivotal structure by the parity character
flips it" (`prop:self-dual-loop-sign`, author note 2026-12-10). The Kauffman bracket loop `δ = −A² − A⁻²` is the
twisted choice; the corpus N13 Markov trace `+[2]` is the untwisted one.

## Result (Lean `QOU/StandardModel/VevPivotalTwist.lean`, no sorry, standard axioms only)

Let `ζ = −id` on `V`, the action of the central element `−1` of the doublet group.

- `twisted_loop_eq_eps`: the ev closure with pivotal element `Kζ` has value `−[2]`, equal to the ε loop.
- `twisted_ev_hypercharge`: that closure is invariant under a hypercharge scalar `u` on `V` and `u⁻¹` on `V^∨`,
  for any `u`, because it is still an ev closure and `ζ` commutes with scalars.
- `zeta_sq`, `zetaVV_eq_id`, `twisted_dim_VV`: `ζ` has order two and acts trivially on `V ⊗ V`, so it is a grading
  character and the twisted dimension is multiplicative (`[2]²` on `V ⊗ V`).
- `twisted_trace_V`, `twisted_trace_VV`: the twist multiplies every trace on `V` by `−1` and every trace on
  `V ⊗ V` by `+1`.

## Reading, scope (a)

- **The hypercharge tension is removed.** σ = −1 can be carried by the pivotal structure instead of the pairing,
  and then a hypercharged Higgs loop is allowed.
- **σ = −1 is still not derived.** The twisted pivotal structure is a choice, as the ε closure was. What changes is
  its price: a pivotal structure is global, so the same choice flips the closure of every odd number of `V`
  strands, including the N13 Markov trace on `V`. A vev with σ = −1 and a corpus Markov trace with `+[2]` use two
  different pivotal structures unless one of them is restated.
- Candidate premise, not adopted: **`VevLoopParityTwisted`**, "the vev loop is closed with the pivotal structure
  twisted by the centre `−1` of the doublet group". It is equivalent in value to `EwLoopClosedThroughEps` and,
  unlike it, consistent with `y_H ≠ 0`.

## Can the twist be scoped to the Higgs? (second pass, same day)

Asked: can the twist be restricted so the N13 trace on `V` keeps `+[2]`, by scoping it to the Higgs sector or using
another central element? Lean, same file:

- `natural_twist_same_object`: a pivotal twist is natural, so it acts by one scalar on each object. A twist
  cannot be scoped to a "sector" of one object.
- `hypercharge_twist_sign`, `hypercharge_twist_keeps_even`, `hypercharge_twist_odd`: a twist by a hypercharge
  element gives an object of hypercharge `m·y_H` the sign `(−1)^m` once it gives the Higgs `−1`. It spares the N13
  strand only if that strand's hypercharge is an even multiple of `y_H` (including `0`).
- `corpus_yH_eq_yV`: with the corpus relations `2y_V + 3y_W = 0` (inner-γW box block) and `y_H = 3y_Q`,
  `y_Q = y_V + y_W` (N12), `y_H = y_V`. The Higgs and the bare doublet `V` are both doublets of the same
  hypercharge, so every central element of the doublet-times-hypercharge group acts on them alike.

**Scope (b), invariant: naturality of `Aut_⊗(id)` plus `y_H = y_V`.** If the N13 strand is the bare `V` (hypercharge
`y_V`), no pivotal structure gives the vev loop `−[2]` and the N13 trace on `V` `+[2]`. Escapes, none in the corpus:
the N13 strand carries hypercharge `0` or an even multiple of `y_H` (it is not the bare `V`), or the vev loop is not
the Higgs doublet (the hypercharge-blind content the 2026-12-19 DBL agent already found missing).

## Open

Whether the corpus traces that use `+[2]` (N13, the Hecke e-loop) and the vev loop can share one pivotal
structure. If they must, either σ = +1 or the N13 normalisation flips sign on odd-strand closures.

## The quark strand `Q = V ⊗ W` (third pass, owner question 2026-12-19 12:18Z)

Owner: "Make sure we are using correct pivotal structures. Is it a pivotal structure on V⊗W?"

A pivotal structure is a monoidal natural isomorphism, so on `V ⊗ W` it is `K_V ⊗ K_W` and any twist acts there by
`c_V · c_W`; it is not a separate choice on the tensor. If the N13 strand is the quark `Q = V ⊗ W` rather than bare
`V`, the scope-(b) result above still holds. The Higgs is a summand of `Q ⊗ Q ⊗ Q` (doublet part `V^⊗3 ⊇ V`, colour
part `Λ³W = 1`, hypercharge `y_H = 3 y_Q` from N12), so naturality and monoidality give `c_H = c_Q³`
(`higgs_twist_eq_quark_cube`, `higgs_twist_one_of_quark_one`). For an explicit central element `(a, ω, t)` with
`a² = 1`, `ω³ = 1` the same identity holds and the colour centre drops out
(`central_element_higgs_eq_quark_cube`). So no pivotal structure gives the vev loop `−[2]` while quark-strand
traces keep `+[2]`. Lean-direct exit 0, no sorry.

The owner then chose σ = +1 (card, 2026-12-19 12:16Z), which uses the untwisted pivotal `K` everywhere; this pass
confirms that choice is consistent with one pivotal structure on either reading of the N13 strand.

**Rings that are not nice (owner, 12:24Z: "We have Alt and Sym and thats usually enough on free R module for nice R.
But what about when not?").** The summand step needs `2`, `6` (or `[3]_q!`) invertible; otherwise `Sym ⊕ Alt` is only a
filtration and `H` is a subquotient of `Q^⊗3`. The argument does not need a summand: `higgs_twist_eq_quark_cube_of_map`
takes any `R`-linear `f : Q^⊗3 → H` (the division-free `ε` and determinant contractions) and one regular value of `f`,
and gives `c_H = c_Q³` over any commutative `R`. Lean-direct exit 0.
