# Why the Bring cover has degree 3 (quadric argument), and unitarity picks the golden root

Follow-up to [`2026-12-04-bring-degree-five-forcing.md`](2026-12-04-bring-degree-five-forcing.md)
§7 ("symmetries not used yet"). Bean `qou-khmu` (G2, "why degree 3").
Lean: [`QOU/BringsSurface/DegreeThreeFromQuadric.lean`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/DegreeThreeFromQuadric.lean),
Mathlib-only, `lean -DautoImplicit=false -s 65536` exit 0 (~7 s), `#print axioms` standard three,
no `sorry`, no `native_decide`.

## Using the parity swap of the two rulings

Bring's canonical model lies on a smooth quadric `ℙ¹ × ℙ¹` as a `(3,3)` curve; odd permutations
swap the two rulings (Edge 1978; Braden–Disney-Hogg 2022 §2.3). Put the question the other way: a
smooth `(d,d)` curve has genus `(d−1)²` and its projections have degree `d` and total ramification
`2d(d−1)`. With `A₅` acting on both factors, the branch locus is a union of `A₅`-orbits on `ℙ¹`,
and every such orbit has at least 12 points (`alternating_five_order_le_five`, `min_orbit_twelve`;
cyclic point stabilisers cited).

| `d` | genus `(d−1)²` | ramification `2d(d−1)` | possible? |
|---|---|---|---|
| 1 | 0 | 0 | the diagonal `ℙ¹`: no `S₅` acts on it |
| 2 | 1 | 4 | no: below the 12-point minimum (and no `S₅` on a torus, corpus) |
| **3** | **4** | **12** | **yes: one 12-point orbit, the icosahedral vertices; this is Bring** |

`degree_three_least`: `12 ≤ 2d(d−1) ↔ 3 ≤ d`. So **degree 3 is the least bidegree compatible with
an `A₅`-equivariant pair of rulings**, and at `d = 3` the ramification is exactly one 12-orbit and
the genus is exactly the `S₅` least genus 4.

Label: **Conditional** on the quadric model (classical), cyclic stabilisers (classical), and
equivariance of the projections. The arithmetic is Derived. This replaces the earlier
"minimal degree gives genus 5" negative (`scope_a_minimal_degree_gives_five_not_four`): that
compared a single degree-2 cover of the sphere, not a pair of rulings.

## Using the `√5` Galois swap

`fib_unitary_unique`, `fib_unitary_lt_one`, `fib_galois_twin_negative`: over an ordered field the
pentagon root `A` with `A > 0` (positive quantum dimension `A⁻¹`) is unique and lies in `(0,1)`;
its Galois twin `−1 − A` is negative. So the pentagon allows both Fibonacci and Yang–Lee, and
unitarity picks Fibonacci. **Reading:** the corpus chirality bit, which the `S₅` parity does not
fix, may be this same Galois choice. Not wired.

## Still open

Coble's `W(E₈)/±1` on Bring's 120 tritangent planes: an explicit `S₅ ⊂ W(E₈)` check.
