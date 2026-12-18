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

## Addendum 1 — the H¹ bridge (owner card 2026-12-14: "Open it and attack the H1 bridge")

Preregistration, committed before any Lean for it.

Goal (`qou-w8es`): for a connected free S₅-hypermap of genus 4, the character of S₅ on
`H¹` of its cellular cochain complex over ℚ is `2ψ`.

Literature: Hopf trace formula (Hatcher 2002, Thm 2C.3) — the alternating sum of traces of a
chain map on a finite complex of vector spaces equals the alternating sum on homology. The
cellular complex of a hypermap is its Walsh map (Walsh 1975, `walsh1975`; Jones–Singerman 1994):
black vertices = cycles of σ, white vertices = cycles of τ, edges = darts, faces = cycles of
στ. Mathlib (pinned) has no trace additivity on invariant submodules and no Hopf trace formula;
both are proved here.

Stages, each a sorry-free Lean statement:

- **S1.** For a cochain complex `C⁰ → C¹ → C²` of finite-dimensional vector spaces with an
  endomorphism commuting with the differentials,
  `tr C⁰ − tr C¹ + tr C² = tr H⁰ − tr H¹ + tr H²`.
- **S2.** On the hypermap cochain complex, `g ∈ S₅` acts with trace on `C⁰` = number of σ- and
  τ-cycles it fixes, on `C²` = number of στ-cycles it fixes, on `C¹` = number of darts it fixes
  (0 for `g ≠ 1`, by freeness).
- **S3.** Connected ⇒ `H⁰` and `H²` are one-dimensional with trivial action.
- **S4.** The number of cycles fixed by `g` over a branch value with monodromy `c` is
  `fixCount c (orderOf c) g`; combined with S1–S3 and the genus-4 signature this gives
  `tr(g | H¹) = 2ψ(g)`, `dim H¹ = 8`.

Prediction: all four hold. If S3 or S4 fails, that is a negative result and is reported as one.
Not claimed: anything about the analytic curve (only cellular cohomology), G2.

### Addendum 1 — results (2026-12-14)

All four stages hold as preregistered. Lean, sorry-free, axioms `propext`, `Classical.choice`,
`Quot.sound` only; no `classical` tactic, no `native_decide`, no measured value.

| Stage | Lean | Statement |
|---|---|---|
| S1 | `QOU/Core/HopfTraceFormula.lean`, `HopfTrace.hopf_trace` | `tr C⁰ − tr C¹ + tr C² = tr H⁰ − tr H¹ + tr H²` for a three-term complex over a commutative ring, the chain modules and homology finite free |
| S2, S3 | `QOU/BringsSurface/BringH1Standard.lean` (section `HypermapCochain`), `trace_H1` | connected hypermap: `tr(h | H¹) = 2 − (fixed σ-, τ-, στ-cycles) + fixed darts` |
| S4 | `QOU/BringsSurface/S5H1Character.lean`, `card_fixedOver_eq_fc`, `sum_list_fc`, `free_hypermap_lefschetz` | fixed lifted cycles over a branch value with monodromy `m` = `fixCount m (ord m) g`; the product-one list meets every cell once |
| capstone | `HypermapCochain.free_hypermap_H1_character` (any commutative ring, finite free boundaries, cycles and `H¹`) and `free_hypermap_H1_character_rat` | connected free `S₅`-hypermap of genus 4: `tr(g | H¹) = 2ψ(g)` for every `g`; over `ℚ`, `dim H¹ = 8` |

Ring-first restatement (owner, 2026-12-14: "Then restate.   Not an exception."). The first push
stated S1 to S3 over a field in two new files. They are retired to fsh-guts
(`retired-lean/BringsSurface/`). The Hopf trace now lives in the existing module
`QOU/Core/HopfTraceFormula.lean`, restated over a commutative ring: the quotient splitting comes
from projectivity of a free module, and the trace of a permutation pullback is its fixed-point count
with no matrix. That module drops from stage 4 to stage 3 and loses its base-ring exception and its
matrix uses. The cochain complex and `trace_H1` sit in the existing module `BringH1Standard`. The
counting identity (S4 plus Riemann–Hurwitz) is `S5H1Character.free_hypermap_lefschetz`, with no
linear algebra; the cycle bookkeeping is the new ring-free file `HypermapCycles.lean`. No
strangler exception is used.

The S4 mechanism: over a base cycle through `e`, the sheets `(a, e)` and `(b, e)` lie on one lifted
cycle iff `a⁻¹b ∈ ⟨m⟩` (`sameCycle_lift_iff`). Lifted cycles over that base cycle are the cosets
`a⟨m⟩`, and `g` fixes `a⟨m⟩` iff `a⁻¹ga ∈ ⟨m⟩`. Counting the `a` and dividing by `|⟨m⟩| = ord m`
gives `fixCount`. Since `ψ` has norm one (`psi_norm`), the `H¹` character is twice an irreducible
character, which is the Chevalley–Weil decomposition `H¹ ≅ 2·(W ⊗ sgn)` at the level of characters.

What this closes and what it does not. For map surfaces (a free `S₅`-hypermap of genus 4), G3's
content, the `S₅`-character of `H¹`, is now a theorem; it does not need `H¹` irreducibility as a
hypothesis. Still open: the analytic route from a Riemann surface with `S₅` action to a hypermap
(`qou-gu23`, Riemann existence / triangulation), and G2 (the `S₅` symmetry of the base, named a
choice by the owner ruling of 2026-12-03). Beans `qou-w8es`, `qou-gu23`, `qou-qhcr` stay open.
