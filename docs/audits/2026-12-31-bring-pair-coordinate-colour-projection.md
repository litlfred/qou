# The pair-coordinate (colour) projection of Bring's surface (2026-12-31)

Geometry only; this note makes no claim about mass. Beans `qou-6082` (colour monodromy), `qou-geoc`
(epic of the 2026-12-27 divisor audit). Ruling 2026-12-28: Bring's `x₀, x₁` are the **pair
coordinates**; the colours are `x₂, x₃, x₄`. Owner tap 2026-12-31, verbatim: *"A Explore as a reading
(Recommended)"* ("The paper keeps 'pair coordinates'; the session works out what the space reading
gives and reports. Nothing adopted."). Every claim that needs the pair coordinates to be read as
space is labelled **under the space reading**. Nothing here is adopted, and no block or Lean other
than the new file below is changed.

Labels: **Lean** (no `sorry`; `#print axioms` shows only `propext`, `Classical.choice`,
`Quot.sound`), **corpus** (on main), **by hand** (derived here, no second reader), **classical**.

Three questions: (i) is `C(B)/S₃ ≅ ℂ²`, and is the link an `S¹`-equivariant 6-fold cover of `S³`
over the Hopf fibration that explains the Euler number `−6 = 6·(−1)`? (ii) Does the degree-6 map send
a point of `B` to a spinor, and through `DirectionSphere` to a point of `S_p`? (iii) What does the
projection fix about loops on `B`?

## 1. What is already on main

Cited, not redone (corpus): degree 6, six branch points, 18 ramification points
(`sim:bring-branch-point`); `z = x₀/x₁` has degree 6 since `x₀, x₁` have no common zero on `B`
(audit `2026-12-27-bring-base-divisor-directions.md` §1, exact); `S₂` on `(x₀, x₁)` and `S₃` on the
colours (`prop:color-pair-s5-factorization`); the affine colour cubic has Galois group `S₃`
(`QOU.BringsSurface.ColourTubeGalois.galois_full`); `B` is the exceptional divisor of its cone,
self-intersection `−6`, with the link of the cone the unit tangent bundle `UT(Σ₄)` of Euler number
`−6` (`rem:bring-cone-link-unit-tangent-bundle`; Lean `QOU.BringsSurface.BringCone`,
`BringConeSplitChirality`); the colour-tube monodromy (bean `qou-6082`, audit
`2026-09-03-bring-monodromy-full-twist-verification.md`); `S_p` at `q = 1` is `SU(2)/U(1)` (`DirectionSphere`). Ruling 2026-12-28:
`x₀, x₁` are the **pair coordinates**.

## 2. New Lean

**Lean (new, `QOU/BringsSurface/ColourCubicPairCoordinates.lean`, over any commutative ring).**
`six_mul_colour_product` / `_fin`: on the cone, `6·∏(X − x_c) = colourCubic x₀ x₁ X`, coefficients
in the pair coordinates only (Newton, times 6, no division). `colourCubic_root`: each colour is a
root. `colour_product_perm`: invariant under all permutations of the colours. `colourCubic_vertex`,
`six_mul_cube_eq_zero_of_pair_zero`: over `x₀ = x₁ = 0` every colour has `6c³ = 0`, so over a
reduced ring in which `6` is not a zero divisor only the vertex lies over the origin.
`colourCubic_homogeneous`: degree-3 homogeneity, so the projection commutes with common scaling.

## 3. (i) `C(B)/S₃ ≅ ℂ²` and the link cover

| step | status |
|---|---|
| `π : C(B) → ℂ², (xᵢ) ↦ (x₀, x₁)` is finite, and only the vertex lies over `0` | Lean (algebra above) + classical (a cubic's roots are integral over its coefficients) |
| the generic fibre is one free `S₃`-orbit | by hand: the fibre is the set of orderings of the roots; roots are distinct off `D(x₀,x₁) = 0` (the discriminant is not identically zero: `ColourTubeGalois.disc_not_sq`) |
| `C(B)/S₃ → ℂ²` is an isomorphism | by hand: finite and birational onto the normal `ℂ²`, hence an isomorphism (classical). Not in Lean |
| `π` commutes with `ℂ*`, so it gives an `S¹`-equivariant map of links `L(B) → S³`, of degree 6, branched along the 6 Hopf fibres over the branch points, inducing `z : B → ℙ¹` on `S¹`-quotients | by hand (radial retraction; `S¹` acts freely off the vertex) |
| the map is an isomorphism on each circle fibre, so `L(B) ≅ z*(S³ → ℙ¹)` as circle bundles | by hand (equivariant, bijective on fibres since `π(x) ≠ 0`) |
| Euler number `e(L(B)) = deg z · e(Hopf) = 6·(−1) = −6` | by hand (naturality of the Euler class); agrees with `rem:bring-cone-link-unit-tangent-bundle` (`−deg K = −6`, Orlik–Wagreich) |

**Does it explain `−6 = 6·(−1)`?** It re-expresses it: `z*O(1) = O_B(1) = K`, so the factor 6 is
`deg z = deg K`, and the link is the pull-back of the Hopf bundle along the pair projection. Any
linear projection from a line disjoint from `B` would give the same 6; what is special to the pair
projection is that it is `S₂×S₃`-equivariant and is the quotient by the colours. `π₃` does **not**
give the link: `π₃*O(1) = O(1,0)|_B` has degree 3, half of `O_B(1) = O(1,1)|_B`. Whether the
remark should say this is not decided here.

## 4. (ii) The pair spinor and `S_p` (under the space reading)

The pair projection lifts on the cone to an honest vector `(x₀, x₁) ∈ ℂ² ∖ 0`, not only a line.
Composing with `DirectionSphere`'s `g ↦ g·i·g*` (with `g = x₀ + x₁ j ∈ ℍ`) sends it to a direction,
and this factors through `(x₀ : x₁) ∈ ℙ¹` because the common phase is the Hopf fibre (`moment_circle`).
So the pair projection supplies the spinor-to-direction step for **this** map. **Reading needed
(under the space reading):** that the pair-coordinate plane `ℂ²` is the spinor space `ℍ` of the
quaternionic model at `p`, so that its Hopf base is the sphere of directions; plus a choice of
complex structure (which coordinate is the `j`-component), free up to `U(2)`. This replaces, for this map, the step that
`2026-12-27-bring-base-divisor-directions.md` §2 marks "not derived" for the degree-3 map ("Bring's four coordinates are space-time", register rows N34/N64) by "the two pair coordinates are a
spinor". It does **not** keep `A₅`: the target carries only `S₂` (acting as the half-turn
`z ↦ 1/z`), `S₃` acts trivially on it, and the six branch points on `S_p` are the roots of the
binary sextic `D`, not icosahedral. `π₃` keeps `A₅` but needs N34/N64.

**Could `S_p` be this `ℙ¹`? (under the space reading)** Not decided. Structurally: `def:exceptional-divisor` blows up `M` at
`p`; the target of the pair projection is the exceptional divisor of the pair plane at `0`, and the
blow-up of `C(B)` at its vertex (which is `B`) maps to it. So `S_p = ℙ(ℂ²_pair)` would follow from a
local identification `(M, p) ≅ (ℂ²_pair, 0)`, which is the space reading again. This is a different
sphere from the ruling line `{a}×ℙ¹` that `rem:bring-and-exceptional-divisor` declines, and from the
target of `π₃`. If adopted, `B` sits over `S_p` by the degree-6 map.

## 5. (iii) What the projection fixes about loops on `B`

- **Presentation.** Away from the 18 ramification points, a loop of `B` is the lift of a word in the
  six loops `γ_j` round the branch points of the pair line, after a base point and arcs are fixed.
  The cover is regular with group `S₃` (Galois group of the colour cubic, `ColourTubeGalois`), and a
  sheet is an ordering of the three colours. So a word lifts to a closed loop exactly when its `S₃`
  image is trivial, on every sheet at once (by hand from regularity).
- **Small loops.** Each `μ(γ_j)` is a transposition, so `γ_j` never lifts to a closed loop and
  `γ_j²` always does; `γ_j²` bounds the small disc round a ramification point. Loops round the handles
  of `B` are lifts of words in loops round two or more branch points (by hand, classical for simple
  covers).
- **Braids.** The colours are points of `ℂ` (not of a sphere), so a loop in the pair plane away from
  the six branch lines gives a braid in `B₃`: each `γ_j` goes to a conjugate of a half-turn
  (`prop:colour-tube-monodromy-braided`, proof, "All branch points"); explicitly six half-twists of
  exponent sum `−1`, generating `B₃`, with product `Δ⁻²` (audit
  `2026-09-03-bring-monodromy-full-twist-verification.md`, PR #6449). A closed lift has trivial `S₃`
  image, so its braid is **pure**.
- **Fibre loops.** By `colourCubic_homogeneous`, turning the pair coordinates by a common phase turns
  the three colours together, so a loop in the fibre of the pair plane over a point of `ℙ¹` is a full
  twist `Δ^{±2}` (by hand; consistent with the corpus large-circle check `(ab)³ = Δ⁻²`, same audit
  §4). So the braid of a loop on `B` is fixed only up to powers of the central full twist, i.e. up to
  the choice of lift of the loop from `ℙ¹` to the pair plane. **Under the space reading** that fibre
  is the common phase (the Reeb direction), and the integer is a number of Reeb turns.
- **The split.** The projection needs a 2+3 split of the five coordinates. There are `C(5,2) = 10`;
  `S₅` and `A₅` (3-transitive on five points) each act transitively, so they form **one orbit**, with
  stabiliser `S₂×S₃` in `S₅` and `S₃` in `A₅`. Every statement about loops made through a fixed split
  is `A₅`-equivariant only up to this orbit.
- **What it does not fix.** No loop class: `H₁(B) = 2W₄` has no trivial `A₅`-summand
  (`thm:hurwitz-dart-walk-and-chevalley-weil-a5` item 4), and the projection is not even
  `A₅`-equivariant. Deck transformations (`S₃`) move a loop to the image of its class, generally a
  different class. Compared with `π₃`: `π₃` is `A₅`-equivariant but not regular, and its fibres lie in
  a ruling line `ℙ¹`, so its braid monodromy lands in the spherical braid group `B₃(S²)` (by hand).

## Literature

- Orlik–Wagreich 1971 (`orlik-wagreich1971`): links of quasi-homogeneous surface singularities as
  Seifert bundles; cited by `rem:bring-cone-link-unit-tangent-bundle`.
- Moishezon, *Stable branch curves and braid monodromies* (1981): braid monodromy of plane curves
  (not ingested; `grep -rli "braid monodromy" library/*/sections library/*/ocr` found nothing). The
  corpus computation is the 2026-09-03 audit.
- Clebsch–Hurwitz equivalence of simple branched covers: classical (Fulton, Ann. Math. 1969), not
  ingested.
- Naturality of the Euler class; a finite birational map onto a normal variety is an isomorphism:
  classical (Milnor–Stasheff; Hartshorne II).
- Bring's curve: `s40879-023-00706-0`, `sigma12-065` (held; facts used are in corpus blocks).

Corpus search: `bun scripts/corpus-search.ts "monodromy" --limit 40` (40 seeds, 11 ingested) surfaced
`prop:colour-tube-monodromy-braided` and `def:colour-tube-casimir-monodromy`. A grep of `folio/` and
`docs/audits/` for "Hopf" together with the pair projection, and for a quotient `C(B)/S₃`, found
neither (i) nor (ii) on main; `rem:bring-cone-link-unit-tangent-bundle` says only the arithmetic of
the factor 6 is computed there.

## Verification

Lean 4.35.0 from the GitHub release, `LEAN_NUM_THREADS=1`, `lean -DautoImplicit=false -s 65536`
(lean-direct, no `lake`), against the restored `mathlib-v4-35-0` cache (9051 oleans). The file imports
Mathlib only. Exit 0; axioms as above.
