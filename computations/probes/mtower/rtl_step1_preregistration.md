# R-TL step (1) pre-registration: the Temperley–Lieb category as planar matchings (Lean)

Owner (relayed): *"prove R-TL as a theorem"*. Coordinator F20; this file is step (1). Formalise first;
sorry-free; standard axioms; lean-direct.

## Interface (F20's conventions)

- Points: bottom `Fin n`, top `Fin m`, left to right. A diagram is read around the boundary as a
  balanced word: bottom 0..n−1, then top m−1..0 (counter-clockwise). `true` opens an arc, `false`
  closes it, so non-crossing perfect matchings ↔ balanced (Dyck) words of length n + m.
- `TLDiagram n m` (structure on `List Bool` with length and balance proofs), `Fintype` by an explicit,
  kernel-reducible enumeration, so `decide` works on small cases.
- `TLDiagram.arcs : List (ArcType × ℕ × ℕ)` with `ArcType ∈ {cap, cup, through}` (cap = bottom–bottom,
  cup = top–top, through = bottom–top), indices are point indices on their own side.
- `TLDiagram.comp : TLDiagram n m → TLDiagram m k → Option (TLDiagram n k × ℕ)`: stacking, the ℕ is
  the number of closed loops. (`Option` because closure of planarity under stacking is proved here only
  for small sizes by `decide`; the general statement is the named gap G-planar.)
- Linear level: `Hom n m := TLDiagram n m → 𝕜`, composition with weight δ^{loops}, δ = −(q + q⁻¹).

## Claims (decide for small sizes; general where marked)

- T1 card: `card (TLDiagram n m) = catalan ((n+m)/2)` if n + m even, else 0 — decide for n, m ≤ 4.
- T2 closure: `comp` is `some` for all sizes n, m, k ≤ 4 (decide).
- T3 identity: the all-through diagram is a two-sided unit with 0 loops (decide, n ≤ 4).
- T4 associativity at diagram level (diagram parts equal, loop counts add) — decide for sizes ≤ 3
  (extend if kernel time allows).
- T5 (general, no decide): diagram associativity ⇒ associativity of the linear composition; identity
  diagram unit ⇒ linear unit.
- T6 sanity: cap ∘ cup on 0 points gives the empty diagram with 1 loop (so the loop weight is δ).

## Named gaps (not claimed)

- G-planar / G-assoc-general: closure and associativity for all sizes (needs the general combinatorics
  of non-crossing matchings under stacking).
