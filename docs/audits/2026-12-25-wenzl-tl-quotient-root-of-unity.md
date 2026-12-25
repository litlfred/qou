# WenzlTowerStep on the trace quotient, and the root-of-unity counterexample (bean qou-s7z2)

Date: 2026-12-25. Owner tap 15:57Z, "Open PR, follow-up bean"
(decision cmsg_01CLiYvjTLE97k3bqmy2GDQM1WHzs8ac3QQGfjqsUXgnAR).

## Results (Lean, sorry-free, axioms propext, Classical.choice, Quot.sound)

`HeckeTemperleyLieb/MarkovTraceQuotientWenzl.lean`

- `isSemisimpleRing_of_trace_nondegenerate`: a finite algebra over a field with a tracial
  functional that is zero on nilpotent elements and pairs non-degenerately is semisimple.
  Proof: the algebra is Artinian, so its Jacobson radical `J` is nilpotent. For `x ∈ J` and
  any `z`, `z x ∈ J` is nilpotent, so `τ (x z) = τ (z x) = 0`, and non-degeneracy forces
  `x = 0`. This generalises `MathlibExt.isSemisimpleRing_of_regTraceForm_nondegenerate`
  from the regular trace to any such trace.
- `isSemisimpleRing_traceQuot`: a quotient of a semisimple ring is semisimple.
- `wenzlTowerStep_traceQuot_of_ambient`: if `H_{n+1}` is semisimple (generic `q`), the class
  holds on `TraceQuot τ` for every trace. As at a Hecke carrier, it then puts no constraint
  on the trace.
- `wenzlTowerStep_traceQuot_of_nil`: the trace route, given that the descended trace kills
  nilpotents.

`HeckeTemperleyLieb/MarkovTraceRootOfUnityCounterexample.lean`

- At `q² = −1` (so `q⁻¹ = −q`, `[2] = 0`), the Hecke relation `(g − q)(g + q⁻¹) = 0` becomes
  `(g − q)² = 0`, so `H₂ = K[ε]` with `g = q + ε` (`hecke_relation`, over any commutative ring).
- The Markov trace with `τ 1 = 1`, `τ g = z` is `τ (a + b ε) = a + (z − q) b`.
- `counterexample`: for `z ≠ q` it is tracial and non-degenerate (Gram matrix
  `[[1, t], [t, 0]]`, `t = z − q`, determinant `−t²`), so the trace radical is zero and the
  quotient is all of `H₂`; it is nonzero on the nilpotent `ε`; and `H₂` is not semisimple.
- `eps_mem_radical_at_q`: at `z = q` the trace kills `ε`, the radical is `K ε`, the quotient is `K`.

So at `q² = −1` the trace route's input fails for every `z ≠ q`, and the conclusion of
`WenzlTowerStep` from `H₁ = K` to `H₂` fails too. Statement: **true at generic `q`, false at
`q² = −1` unless `z = q`.**

## Follow-up audit: results on main that assume WenzlTowerStep at a root of unity

Searched main at c111686de (GitHub code search for `WenzlTowerStep`, `[WenzlTowerStep`,
`wenzlTowerStep`):

- No Lean declaration takes `[WenzlTowerStep …]` as a hypothesis (the 2026-09-27 count of zero
  consumers still holds), so no result on main becomes vacuous or wrong.
- `HeckeBraidedPresentationRank.wenzlTowerStep_H2_H3_trivial` requires `IsUnit (q² + 1)`,
  which excludes `q² = −1`.
- The regular-trace instance in the same file needs non-degeneracy of the regular trace form,
  which fails at `q² = −1`; it makes no claim there.
- `BraidKnotOctonion/JimboGLEnd.lean` (PR #19325, open) needs `IsUnit [d]_{q²}` and an ordered
  ring, so it says nothing at `q² = −1` (checked by its author thread).

## Literature

- Goodman, de la Harpe, Jones, *Coxeter graphs and towers of algebras*, MSRI Publ. 14,
  Springer 1989: Temperley–Lieb and Hecke algebras are non-semisimple at roots of unity.
- Wenzl, *Hecke algebras of type A_n and subfactors*, Invent. Math. 92 (1988) 349–383: the
  generic-`q` tower and Markov traces.
- In corpus: `QOU/Nuclear/TraceNondegeneracyInsufficient.lean` (the same algebra with the
  abstract functional `a + bε ↦ b`). The new file makes the functional the Markov trace of `H₂`.
