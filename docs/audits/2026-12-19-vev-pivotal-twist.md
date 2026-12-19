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

## Open

Whether the corpus traces that use `+[2]` (N13, the Hecke e-loop) and the vev loop can share one pivotal
structure. If they must, either σ = +1 or the N13 normalisation flips sign on odd-strand closures.
