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

- Status: the monodromy and arithmetic content is **in Lean** (`BringResolventWeyl.lean`, owner "lean prove all assertions", 22:48Z): odd elements of `S₃` are exactly the transpositions; the double cover branched at 12 points has unique `ℤ/2` monodromy; Riemann–Hurwitz gives genus 4, 5, 13. The step from monodromy data to curves (Riemann existence) is not formalised.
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

## G3 research front: literature first (2026-12-03, after PR #11138 merged)

Owner ruling (card, 22:33Z): drop G3 from the chain and work it as a research question on the
period equations. Literature read first.

1. **Irreducibility is a consequence of the branch data, not an independent input.** The
   Chevalley–Weil formula (cited in `BringSymmetryQuotientGenus.lean`, not formalised) computes
   the character of `H¹` of a curve with a group action from the signature of the quotient. So
   once the signature is fixed, `H¹ = 2W` is forced. On the S5 route the chain now runs: S5 on
   the base (owner, G2 option A) and the S5 genus bound give genus 4, hence Bring; on Bring,
   `H¹ = 2(W ⊗ sgn)` is proved cellularly from its regular map (`BringH1Standard.lean`). So G3
   is **Conditional** on the same two items as the genus (the S5 choice and the existence step),
   and **no longer circular**: genus 4 no longer comes from reading Bring off.
2. **The period route does not single out Bring by symmetry alone (Negative, from the
   literature).** Braden and Disney-Hogg, *Bring's curve: Old and New*
   ([arXiv:2208.13692](https://arxiv.org/abs/2208.13692)), footnote 8: there is a one-parameter
   family of 4-dimensional A5-invariant principally polarised abelian varieties deforming the
   Jacobian of Bring's curve (their refs [Zi21], [LZ21]; see also
   [arXiv:2109.01810](https://arxiv.org/abs/2109.01810)). So "no proper invariant subsystem of
   periods" under A5 cannot fix the period lattice. Riera and Rodríguez (Pacific J. Math. 154
   (1992)) fix it from the j-invariants of quotient elliptic curves, modulo Γ₀(5).
3. **No Picard–Fuchs / Gauss–Manin treatment of a family containing Bring was found** in that
   survey. Not evidence of absence elsewhere.

Verdict: the period-equation route is unnecessary for irreducibility (Chevalley–Weil from the
signature suffices) and insufficient for rigidity (A5 leaves one modulus). Recommended next step
for the research front: formalise the Chevalley–Weil character count for the signature
`(0;2,4,5)` in Lean, which turns G3 into a theorem Conditional only on the S5 choice and the
existence step. Bean `qou-w8es` stays open.

## Several dart orbits (bean `qou-gu23`): plan

The regular case is proved. For several dart orbits the classical route is Gross–Tucker: every
free action on a map is a derived map of the quotient map under a voltage assignment
(Gross–Tucker, *Topological Graph Theory*, §4; see also
[arXiv:1411.4358](https://arxiv.org/abs/1411.4358)). The lifting half is in `VoltageLift.lean`.
Missing: (i) the converse (a section of the free action gives the voltages), (ii) a combinatorial
Riemann–Hurwitz (orbit counting of vertices, edges, faces with stabiliser orders), (iii) on a planar
quotient, gauge the voltages trivial on a spanning tree and read off local voltages whose product
in the planar order is 1. Step (iii) carries the planarity and is the large one.

## Several dart orbits, step (ii) done: combinatorial Riemann–Hurwitz

`QOU/BringsSurface/CombinatorialRiemannHurwitz.lean`, sorry-free, axioms
`[propext, Classical.choice, Quot.sound]`. For a finite group acting on the vertices, edges and faces
of a finite map, `euler_eq` gives `V − E + F = |G|·(V/G − E/G + F/G) − (defect V − defect E + defect F)`,
with `defect X = Σ_orbits (|G| − |G|/|Stab|)` (`defect_eq_zero_of_free` for free actions). Pure orbit
counting from Mathlib's class formula. Still open: step (i), the voltage converse, and step (iii),
which identifies the alternating orbit count with the Euler characteristic of a planar quotient and
gives the product-one relation. Bean `qou-gu23` stays open.

## Reading logged: S3 monodromy and W(G2) (bean `qou-mdod`)

The Galois group of the degree-3 Bring cover is `S3 = W(SU(3))`, and `W(G2) ≅ S3 × Z2` with
`SU(3) ⊂ G2` the stabiliser of an imaginary octonion unit (the corpus's G2 colour stabiliser,
`eightfold-way/dictionary-flavor-layer.md`). Reading only: it is not shown that the deck group
`S3` and the `S5` parity combine into `W(G2)`.

**Update 2026-12-04** ([audit](2026-12-04-bring-s3-cover-wg2-octonion.md), `BringG2WeylOctonion.lean`):
`W(G2)` is realised in `Aut(𝕆)` by an explicit split lift over the colour `SU(3)` (Derived);
no orbifold monodromy of Bring/S5, Bring/A5 or the icosahedral sphere/A5 maps onto `W(G2)`
(scope-(b) negative); the cover side is Conditional (`BringTrigonalPair`); the parity = colour
conjugation identification stays a Reading.

## Lean: every assertion of the resolvent and W(G2) replies (owner, 22:48Z)

`QOU/BringsSurface/BringResolventWeyl.lean`, sorry-free, axioms `[propext, Classical.choice, Quot.sound]`:
`sign_eq_neg_one_iff_isSwap`, `sign_finRotate_three`, `double_cover_monodromy_unique`, `bring_genus`,
`resolvent_genus`, `galois_fibre_size`, `galois_closure_genus`, and the Weyl groups defined as the
subgroups of `GL₂(ℤ)` generated by the simple reflections of the `A₂` and `G₂` Cartan matrices:
`wA2EquivPerm : W(A₂) ≃* S₃`, `wG2EquivPermProd : W(G₂) ≃* S₃ × ℤ/2`, `wG2EquivWA2Prod`, `card_WG2 = 12`.
Not formalised: Riemann existence (monodromy ↔ curve), `SU(3) ⊂ G₂` (corpus octonion files), and
whether the deck `S₃` and the `S₅` parity realise `W(G₂)` inside `G₂` (Reading, bean `qou-mdod`).

## Several dart orbits, step (i) done: the voltage converse

`MathlibExt/VoltageRecover.lean`, sorry-free, axioms `[propext, Classical.choice, Quot.sound]`.
For a free action of `G` on darts, `toLiftEquiv : D ≃ Lift G (D/G)` is `G`-equivariant
(`toLiftEquiv_smul`) and carries every equivariant permutation to the voltage lift of its quotient
(`toLiftEquiv_perm`); involution voltages are inverse-symmetric (`voltage_involution`). With
`VoltageLift.lean` this gives both directions of Gross–Tucker at the level of permutations. Only
step (iii) remains for bean `qou-gu23`: on a planar quotient, gauge the voltages and derive the
product-one relation.

## G3: Chevalley–Weil character count for (0;2,4,5) in Lean

`QOU/BringsSurface/ChevalleyWeilS5.lean`, sorry-free, axioms `[propext, Classical.choice, Quot.sound]`.
For the generating vector `((0 1), c₂, (0 1 2 3 4))`, `c₂` a 4-cycle, which generates `S₅`
(`generates`, genus 4 by `genus_four`), the Lefschetz trace `cwTrace g = 2 − #Fix(g)` (with the
fixed points of `g` over each branch value counted as fixed cosets of `⟨cᵢ⟩`) equals
`2·sgn(g)·(#Fix_{Fin 5}(g) − 1)` for every `g` (`cwTrace_eq`), and `Σ ψ² = 120` (`psi_norm`). So, given
the Lefschetz formula and the fixed-point count of a branched cover with this monodromy (neither in
Mathlib), `H¹ ⊗ ℂ = 2(W ⊗ sgn)` with `W ⊗ sgn` irreducible. G3 is therefore **Conditional** on the S5
choice (G2), the existence step (`qou-gu23`) and the Lefschetz/Chevalley–Weil formula, and no longer
reads Bring off. Bean `qou-w8es` stays open.

## 2026-12-04: torus input and several-orbit case proved

- `MathlibExt/VoltageTorus.lean`, `isComm_hol_of_genusLe_one`: an unbranched voltage hypermap
  of genus ≤ 1 has commutative holonomy (peel induction; merge, handle and join cases).
  `QOU/BringsSurface/S5TorusUnconditional.lean` gives the `TorusHolonomyAbelian` instance and
  `s5_voltage_least_genus_four_unconditional`.
- `QOU/BringsSurface/S5MapLeastGenus.lean`, `s5_free_hypermap_least_genus_four`: a connected
  hypermap with a free commuting `S₅`-action, any number of dart orbits, has genus ≥ 4.
  Proof: the voltage converse plus transport of cycle and component counts along
  `toLiftEquiv`.

All sorry-free, axioms `[propext, Classical.choice, Quot.sound]`. What stays open in bean
`qou-gu23` is the topological step: a compact Riemann surface with a holomorphic `G`-action is
homeomorphic to a voltage lift of a triangulation of its quotient (Mathlib has no monodromy of
coverings). The map-first route does not need it.
