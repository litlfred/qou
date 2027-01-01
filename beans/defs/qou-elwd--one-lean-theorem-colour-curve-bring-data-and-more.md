---
# qou-elwd
$schema: bean/1.0.0
title: "One Lean theorem for every item: colour curve of Bring's surface, Bring data, vacuum ring and more"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T11:25:13Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg1
---

Thread "Prove cited information and knot results in Lean" (R5-N7).

Pages: color-elliptic (both elliptic curves for every parameter, not values at two points); brings-is-qou and brings-euler-characteristic (the genus of the curve and the singular homology of the surface, not numbers); two-component-seifert-orbital-and-spin-stats (the surface of the closed braid); vacuum-ring (module and bilinear composition); substrate-parameter-exists and assembly-projector-exists (commutative rings).

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
Issue: https://github.com/litlfred/qou/issues/21263. Head 3b80f336e7 (147 pages), all gates passed 2026-12-28.

- [ ] Second reading (signed 2026-12-28 at 3b80f336e7, on 2 clauses); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 3b80f336e7: the seven page texts, the seven theorems named by `lean.ref`, and the main definitions they use. The changed files and everything they import were compiled here without errors (oleans reused only for byte-identical files, all sources equal the commit). Each theorem depends only on propext, Classical.choice and Quot.sound.

Five pages are signed as they stand. On the page about the Euler characteristic, `hochschildDim` is defined by the Hodge numbers; the comparison with Hochschild homology is the theorem of Hochschild, Kostant and Rosenberg, as the page says.

Signed on two clauses:

1. **Assembly projector, uniqueness.** The page says that exactly one element is a central idempotent on which every generator acts as `q` and which acts as `1` on every element with this property. In the theorem the `∃!` runs over more properties (`a E` is a multiple of `E`, and `E` is a unit multiple of the sum), so its uniqueness is weaker than the page's. `assembly-projector-unique.lean` proves the page's version. State uniqueness with it.
2. **Electron shells, item 4.** The page speaks of every irreducible summand of the tensor product. The theorem speaks of spins reached by the admissibility rule `IteratedClebschGordanSpin`; that every summand is of this kind is cited. `spin-tensor-parity.lean` proves it for the tensor product itself: over a domain with `q` not a root of unity, a nonzero linear map from `V_{j/2}` to the tensor product that commutes with the weight operator `K` forces `(-1)^j = (-1)^m`. Add it, with the condition on `q` for this item, or say on the page that `V_j` runs over the spins allowed by the rule.

The files are in the project folder `second-readings/`, with no other axioms than these three.

**Two clauses settled, read at f372c8d51f (these files are the same at f555ee2c6d).** (1) `assembly_projector_every_item` has uniqueness from the page's own properties. (2) `two_component_seifert_every_item` has the sign for every spin module that occurs in the tensor product, over a domain with `q` not a root of unity, and the page states this condition. All seven pages are signed. Compiled here; axioms propext, Classical.choice, Quot.sound.
