# Under the cup–cap ruling, every bond's trace share is 1/[2] (2026-12-18)

Bean qou-h1e0 (W6: weight of an unbonded contact / bond share). Lean:
`folio/quantum-observable-universe/lean/QOU/Nuclear/RuledBondShareTrace.lean` (sorry-free, ring-first, no
measured value). No new compute; scores below are quoted from
[2026-12-13-bulk-share-turnback-trace.md](2026-12-13-bulk-share-turnback-trace.md).

## Literature first

- Temperley–Lieb / Hecke: E = q − σ is the TL generator inside the Hecke algebra, E² = [2]E (Jones 1983,
  Kauffman 1987). Markov trace values tr σ = z, tr E = 1/[2] are standard (Jones 1987, Ann. Math. 126).
- Corpus: `TurnbackTraceShare` (PR of 2026-12-13) proves tr E · (q² + 1) = q and leaves the element
  choice to the class `ClosedEdgeCarriesTurnback` (bulk edge ↔ E, open edge ↔ σ), no instance.
- Owner ruling 2026-12-07 (`docs/coordination/owner-rulings.md`): the bond word is the cup–cap
  e = q − σ, for every bond.

## Result

1. `ShareIsBondWordTrace` (primary conjecture, no instance): a bond's share is the Markov trace of its
   bond word. This is the only premise left once the ruling is used.
2. `closedEdgeCarriesTurnback_of_ruling`: with the ruled bond word, that premise gives
   `ClosedEdgeCarriesTurnback` for **every** edge, open or closed.
3. `ruled_share_mul`: so every bond's share satisfies s·(q² + 1) = q, i.e. s = 1/[2].
4. `ruled_share_ne_zD`: for 0 < q ≠ 1 this is not z_D (z_D·(q² + 1) = q³).

## What it means for the rows

- The ruling plus the trace reading predicts the **uniform** share 1/[2] on every edge: arm T of the
  2026-12-13 probe (mean 6.387 %).
- The Conditional row `binding_turnback_bulk_share` (TL1, z_D = tr σ on open edges, mean 2.888 %) needs an
  open edge that carries σ. The 2026-12-07 ruling does not provide one. So TL1 is not the trace of the
  ruled bond word; its open-edge rule is an extra premise, not a consequence of the ruling.
- Production R-b (½ per contact, 6.107 %) is not a trace value either (integrality no-go on main).

This is a structural statement. It does not rank the rows by their error and changes no production
code. What stays open (W6): whether an open (one-cell) edge carries a different word than a bulk edge,
which would be a refinement of the 2026-12-07 ruling and needs the owner.
