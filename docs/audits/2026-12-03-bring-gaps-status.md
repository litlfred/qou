# Bring surface gaps: what is proved, assumed and missing (2026-12-03)

Thread "Close the Bring surface gaps". Parent bean `qou-qhcr` (open, never closed).
Gap names follow
[`2026-11-17-bring-foundations-trace-sites-and-genus-attack.md`](2026-11-17-bring-foundations-trace-sites-and-genus-attack.md) §3.
The exceptional divisor of the tetra fold is ℙ¹ in the corpus, not Bring (issue #11034), so
nothing here touches that construction.

## New in this PR

`QOU/BringsSurface/S5EuclideanSignatures.lean`, sorry-free, axioms
`[propext, Classical.choice, Quot.sound]`, checked with `scripts/lean-verify.sh`.

- `no_euclidean_generating_vector`: `S₅` has no generating vector of signature
  `(0;2,2,2,2)`, `(0;3,3,3)`, `(0;2,4,4)` or `(0;2,3,6)`. Method: each Euclidean group has a
  `(2,2,2,2)` subgroup of cyclic index 1, 2 or 3 in which all squares commute, so all squares,
  fourth powers or sixth powers of `S₅` would commute; two 3-cycles or two 5-cycles refute that.
  No enumeration.
- `s5_least_genus_four_of_monodromy`: an `S₅`-surface has genus at least 4, with the old
  hypothesis `hEuc` replaced by `hMono` (a branched genus-1 `S₅`-surface has a generating vector
  of its signature). `hMono` is the monodromy half of Riemann's existence theorem, bean
  `qou-gu23`; Mathlib lacks it. It is a hypothesis, not an axiom.

So the group theory in the genus-4 chain is now fully proved. The analytic step is one named
hypothesis.

## Status per gap

| Gap | Statement | Proved | Assumed | Missing | Status |
|---|---|---|---|---|---|
| G2 (`qou-khmu`) | lift the `A₅`/`S₅` action from the fibre `ℂP¹` to the base curve `M₀` | both icosahedral branched covers over the 12-orbit in Lean (`IcosahedralBranchedCoversG2.lean`): degree 2 gives genus 5, degree 3 gives genus 4 (Bring) | — | a reason the lift has degree 3, or that the base action extends to `S₅` | **Open.** Least degree is a scope-(a) negative (gives 5). |
| G3 (`qou-w8es`) | `H¹(M₀) ⊗ ℂ = 2W`, `W` irreducible | on Bring, `H¹ = 2(W ⊗ sgn)` (`BringH1Standard.lean`, owner ruling 2026-11-28) | starting from genus 4, which is circular for the chain | a non-circular source | **Open, and bypassable**: with an `S₅` action on `M₀`, genus ≥ 4 is now proved modulo `qou-gu23`, and genus 4 with `S₅` is Bring, so G3 is not needed on that route. |
| M1b (`qou-m1bg`) | analytic germs give cyclic stabilisers | done (#10930 vet, `closure_S_A`) | — | — | Done. |
| M2 (`qou-mq3p`) | globalise to a compact Riemann surface | — | Mathlib infrastructure | compact Riemann surfaces in Mathlib | Backup only (map-first ruling 2026-11-27). |
| M3 / `qou-yslf` (`qou-m3tr`) | equivariant triangulation | done (#10187) | — | — | Done. |
| `hEuc` | genus-1 `S₅`-surfaces excluded | group theory: **this PR** | `hMono` = `qou-gu23` | Riemann existence (monodromy direction) | **Conditional on `qou-gu23`.** |
| Radó (`qou-0nr6`) | triangulate `X_G` with branch values as vertices | — | — | Mathlib | Backup only (map-first). |

## Owner rulings (2026-12-03)

- G3 card: *"Do A and B together"*. G3 is dropped from the genus-4 chain (the S5 bound does not use it) and kept open as a research front on the period equations, bean `qou-w8es`.
- Existence-step card: *"Prove it for map surfaces"*. Bean `qou-gu23`.
- G2 card: not yet answered.

## Map-surface existence step (owner card, 22:33Z)

`QOU/BringsSurface/S5RegularMapTorus.lean`, sorry-free, axioms `[propext, Classical.choice, Quot.sound]`:
`no_S5_regular_map_on_torus`. For a **regular** map (`S₅` free and transitive on darts, coset model:
rotation `a`, edge involution `b ≠ 1`, `⟨a, b⟩ = S₅`), Euler characteristic 0 forces
`(ord a, ord ab) ∈ {(3,6), (4,4), (6,3)}`, and the generating vector `(b, a, (ba)⁻¹)` or
`(b, ba, a⁻¹)` is read off the map, so the Euclidean exclusions apply. No existence theorem is used.
**Still open:** `S₅`-maps with several dart orbits, where the product-one relation needs the
planarity of the quotient map. Bean `qou-gu23` stays open.

## Owner question: do the degree-2 and degree-3 covers interact? (22:34Z)

Yes, classically. The Bring map to the icosahedral sphere has degree 3, with local pattern `(2,1)` over
each of the 12 vertices (`R = 12`), so its local monodromy there is a transposition, an odd permutation.
The quadratic resolvent (discriminant double cover) of a degree-3 cover is branched exactly where the
local monodromy is odd, here the 12-orbit, and the double cover of `ℂP¹` branched at exactly those 12
points is unique: `y² = f₁₂`, genus 5. So **the genus-5 curve is the resolvent of the Bring cover**.
Their fibre product is the Galois closure, an `S₃`-cover branched in transpositions at 12 points:
`χ = 6(2 − 12·½) = −24`, genus 13.

- Status: Derived classically (resolvent theory, Riemann–Hurwitz); **not in Lean**.
- Reading: "least degree" compared a cover with its own resolvent, so it is not a rival selection
  principle. This does not derive why degree 3; G2 stays a named choice (owner, option A).
- Reading: the odd local monodromy matches the odd half of `S₅` (parity).

## What a reader should take away

- The genus-4 statement is now: **if** `S₅` acts on `M₀` (G2, extended) **and** the monodromy
  direction of Riemann's existence theorem holds (`qou-gu23`), **then** genus ≥ 4, and
  genus 4 is attained only by Bring. G3 is not used.
- Nothing is labelled Derived that rests on G2 or `qou-gu23`.
- The three choices still open are put to the owner as decision cards in the thread.

## Readings (physics hints, not used in any proof)

- The odd coset `S₅ ∖ A₅` is named in `klein-bring-icosahedral-bridge` as the parity-odd
  electromagnetic coset. Reading: an `S₅` lift is the statement that the base curve carries
  parity. Not a derivation.
- The three calibrations match the three real degrees of freedom of `H¹ = 2W`
  (`calibrations_eq_cohomology`, a count). Reading: irreducibility of `W` is what makes the count
  three rather than more. This motivates G3; it does not prove it.
- Heat trace sweep (`/mnt/project-files/heat-gap-sweep/findings.md`): the Bring graph heat trace
  `1 + 11e^{-2t} + …` is read off Bring, so it cannot select the genus. No gap here closes from it.
