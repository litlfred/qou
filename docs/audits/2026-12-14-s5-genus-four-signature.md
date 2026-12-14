# Genus 4 forces the signature (0;2,4,5) on every free S₅-hypermap, and the H¹ character follows

Thread "Close remaining Bring surface gaps" (2026-12-14). Parent bean `qou-qhcr` (open, never
closed); gap beans `qou-w8es` (G3), `qou-gu23`, `qou-khmu` (G2).

## State on main before this work (checked 2026-12-14)

All three owner cards from 2026-12-03 were answered (`docs/coordination/owner-rulings.md`, rows of
2026-12-03): G2 is a named Conditional choice (the base carries the full S₅), G3 is dropped from the
genus chain and kept as a research front, and the existence step is proved for map surfaces.

| Gap | On main |
|---|---|
| `qou-gu23` (existence step, map-first) | Proved for every connected free S₅-hypermap, any number of dart orbits: `S5MapLeastGenus.s5_free_hypermap_least_genus_four` (#11159). Only the analytic step from a Riemann surface to a hypermap is open, and it is a backup route. |
| `qou-w8es` (G3) | On Bring's regular map, `H¹ = 2(W ⊗ sgn)` as an S₅-module, cellularly (`BringH1Standard`, `HurwitzDartWalkAndChevalleyWeilA5` Part B). For a general S₅-curve of signature (0;2,4,5): the character, Conditional on the Lefschetz formula and on the signature (`ChevalleyWeilS5`). |
| `qou-khmu` (G2) | Named choice. Degree 3 is the least bidegree for an A₅-equivariant pair of rulings (`DegreeThreeFromQuadric`, Conditional on the quadric model). |

## Preregistration (written before the Lean)

Gap in `ChevalleyWeilS5`: it assumes the signature (0;2,4,5). The least-genus theorem gives
`g ≥ 4` but says nothing about which hypermaps reach `g = 4`.

Literature first. Broughton 1991 (`broughton1991`), the classification of group actions in genus
≤ 4 (cited, not ingested here): S₅ acts on genus 4 with the single signature (0;2,4,5). Chevalley–Weil
(`chevalley-weil1934`) and the Lefschetz number of a cellular map (`hatcher2002`, Thm 2C.3 and 2.44)
give the character from the fixed cells. Nothing in the library proves the equality case for
hypermaps.

Predictions, all to be proved in Lean with no `sorry`:

- **P1.** A connected free S₅-hypermap of genus 4 has a planar quotient, and its non-trivial local
  monodromies are exactly three, of orders 2, 4, 5, with product one, generating S₅.
- **P2.** Parity forces the three to be a transposition, a 4-cycle and a 5-cycle.
- **P3.** The cellular Lefschetz count `2 − Σ fixed branch cells` equals `2ψ(g)` for every
  `g ≠ 1`, where `ψ` is the character of `W ⊗ sgn`.

A failure of any of P1–P3 is a negative result and will be reported as such.

Not claimed: the identification of the Lefschetz count with the trace on `H¹` of a general
hypermap (cellular homology of hypermaps is proved only for Bring's regular map); the analytic
backup route of `qou-gu23`; any reason for the S₅ choice (G2).

## Results

All three predictions hold. Lean file:
[`QOU/BringsSurface/S5GenusFourSignature.lean`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/S5GenusFourSignature.lean).

| Prediction | Theorem | Result |
|---|---|---|
| P1 | `signature_of_genus_four` (voltage hypermaps), `free_hypermap_signature_of_genus_four` (any connected free S₅-hypermap) | Proved. Genus 4 forces the base to be planar and the branch total to be 246, and the only way to write 246 with S₅ branch values is 96 + 90 + 60, that is, orders 5, 4, 2. |
| P2 | `lefschetz_list` (the six orderings) | Proved. The order-2 element is a transposition and the order-4 element is a 4-cycle, since a double transposition and a 4-cycle-squared would make the product even. |
| P3 | `lefschetz_eq_two_psi`, capstone `free_hypermap_genus_four_character` | Proved: `2 − Σ fixCount = 2ψ(g)` for every `g ≠ 1`, and `Σ_g ψ(g)² = 120`. |

How it was checked:

- `scripts/lean-verify.sh` on the file: exit 0, no `sorry`.
- `#print axioms` on the capstone and on `signature_of_genus_four`: `propext`, `Classical.choice`,
  `Quot.sound` only (Mathlib's standard three).
- No `classical` tactic or `open Classical`: the orbit relation is made decidable from the finite
  group and decidable equality on darts, so the local-classical ratchet does not grow.
- `scripts/strangler-ratchet-diff.py`: clean (13 ratchets). `scripts/kg-update-check.sh --check`: PASS.

What this closes. `ChevalleyWeilS5` assumed the signature (0;2,4,5). For map surfaces that
assumption is now a theorem: every genus-4 free S₅-hypermap has it, so the character formula
there depends only on the Lefschetz identification.

What stays open (beans kept open):

- `qou-w8es` (G3): that the cellular Lefschetz count equals the trace on `H¹` of a general
  hypermap. Proved only for Bring's regular map. Irreducibility of `H¹` follows from `ψ`'s norm
  once that holds.
- `qou-gu23`: the analytic step from a Riemann surface to a hypermap (backup route).
- `qou-khmu` (G2): no change. Why the base carries all of S₅ is still a named choice.
- Parent `qou-qhcr`: stays open.
