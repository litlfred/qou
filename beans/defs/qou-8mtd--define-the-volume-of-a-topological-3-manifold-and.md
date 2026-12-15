---
# qou-8mtd
$schema: bean/1.0.0
title: Define the volume of a topological 3-manifold and connect it to the triangulation volume
status: completed
type: task
priority: high
tags:
    - hyperbolic-volume
    - mathlib-gap
    - open-problem
    - reorg-2026-10-04
created_at: 2026-08-10T18:00:39Z
updated_at: 2026-12-15T17:40:00Z
parent: b9cj
---

**The gap the exposition arc made visible but did not narrow.**

`QOU/MathlibExt/IdealTriangulation.lean` now defines the volume **of a triangulation** —
`IdealTetrahedron.volume = D(z)`, `IdealTriangulation.volume = Σᵢ D(zᵢ)` — with
`volume_rotate` proving it independent of the edge labelling, so it is a property of the
tetrahedron rather than of the bookkeeping. All sorry-free and pinned in the axiom guard.

**What is still undefined: the volume of a topological 3-manifold.** Nothing connects an
`IdealTriangulation` to a knot complement. So the corpus can say "the volume of *this
triangulation* is `3·D(y₁)`" and cannot say "`Vol(5₂) = 3·D(y₁)`", because the left-hand
side has no referent. `VOL_5_2` is *defined* as `3·D(y₁)` (`FiveTwoVolumeConstant.lean`)
— a definition, not a computation of an invariant.

## What closing this requires

1. **A notion of hyperbolic 3-manifold** — Mathlib has none. Minimally a complete
   finite-volume hyperbolic structure, enough to state that a volume exists and is a
   number.
2. **Volume as a topological invariant** — Mostow rigidity. This is what makes "the
   volume of the complement" well-posed independently of any triangulation.
3. **The bridge: a triangulation *of* a manifold.** That an ideal triangulation whose
   shapes satisfy the gluing equations, all positively oriented, realises the complete
   structure — Thurston hyperbolisation. Only then does `Σᵢ D(zᵢ) = Vol(M)` become a
   theorem rather than a definition.

## Discipline (do not shortcut)

- **Do not axiomatise the bridge and call it discharged.** A `class` carrying
  `triangulationVolumeEqManifoldVolume` as a field, consumed downstream, is
  §"Axiomatization is NOT a Proof". The honest intermediate is a *conditional* result in
  the §3b-cond shape, with the hypothesis named and visible in the type.
- **Do not restate `VOL_5_2 := 3·D(y₁)` as evidence.** It is a definition; the numerical
  agreement with the literature (2.828122088330783) is evidence the definition was chosen
  well, not proof that it is the invariant.
- Numerical agreement at more knots is **not** progress on this bean. The gap is
  definitional, not quantitative.

## Realistic scoping

Step 1 alone is a Mathlib-scale project. A defensible smaller win: state the bridge as a
named conditional hypothesis (content-bearing class, no instance — the honest "open"
state per §3b-tax) so downstream statements can be *explicitly* conditional rather than
silently ambiguous about which volume they mean.

Surfaced by PR #4925 (`thm:ideal-tetrahedron-volume-well-defined`); the same caveat is
stated in every block of the gluing/volume arc.

### Status 2026-08-29 — this is now the arc's SOLE open item

The gluing/volume arc has landed on main: the exposition blocks, the strategy-matrix
probe and witness, the reach correction, and the axiom-guard pins (verified 27/27 clean
by proof term under `qou-0r4e`, which also found and fixed a guard bug that made a primed
declaration silently unverifiable).

Everything measurable in the arc is therefore done, and what remains is exactly the
definitional gap recorded above: **the volume of a topological 3-manifold is undefined,
so nothing connects an `IdealTriangulation` to a knot complement.** No amount of further
measurement moves it — the constraint is that Mathlib has no hyperbolic 3-manifolds.

Unchanged and worth re-reading before anyone starts: numerical agreement at more knots is
**not** progress here, and axiomatising the bridge as a class field is the
§"Axiomatization is NOT a Proof" failure. The honest smaller win remains a content-bearing
conditional class with no instance.

### DONE 2026-08-29 — the bridge is now stated as a conditional, with no instance

`QOU/MathlibExt/ManifoldVolumeBridge.lean`. The smaller win this bean scoped is
implemented, and the gap is unchanged: **the volume of a topological 3-manifold is still
undefined.** What changed is that downstream statements can now carry the dependence in
their type instead of being silently ambiguous.

**§1 is unconditional and real.** `volume_rotateAt` — relabelling any single tetrahedron
of a triangulation leaves the total volume unchanged. This lifts the arc's proved
one-tetrahedron `volume_rotate` to triangulations; no class involved.

**§2 is the hypothesis.** `class HyperbolicVolumeBridge M` carries `vol`, a `Realises`
relation, the transport `Realises T m → vol m = T.volume` (this is Thurston's theorem,
an INPUT), and non-triviality. **No instance is provided, and providing one would be a
defect** absent a real theory of hyperbolic 3-manifolds.

**§3 derives rather than projects** — the §3b-cond item 5 trap. `vol_eq_of_two_realisations`
applies transport twice and cancels; `vol_eq_rotateAt` composes it with §1's proved
invariance. Neither is `fun h => h.field`.

#### Two traps hit while writing it, both recorded in the module header

1. **A vacuous corollary, caught by the structure's own field.** "A triangulation of flat
   tetrahedra has volume zero" is *unstatable*: `IdealTetrahedron` carries
   `im_pos : 0 < shape.im`, so no such triangulation exists. The theorem would have been
   vacuously true over an empty hypothesis.
2. **The class was DEGENERATE on its first draft.** With three fields it admitted
   `Realises := fun _ _ => False` on `Unit`, under which transport holds vacuously and
   the class asserts nothing. That instance was written out and **typechecked** — which
   is why this is stated as fact, not suspicion. It is the same defect the corpus records
   for the birthday axioms. The `realisable` field closes it; the degenerate instance now
   fails with `Fields missing: realisable`.

Verified: `lean` exit 0; `#print axioms` on all six = `[propext, Classical.choice,
Quot.sound]`, zero `sorryAx`; pinned in the axiom guard; registered in `QOU.lean` so it
is not orphaned (this arc had 11 orphaned modules once).

**Still open, and unchanged:** steps 1–3 above — hyperbolic 3-manifolds in Mathlib,
Mostow rigidity, Thurston hyperbolisation. This bean stays open for those.

### 2026-08-29 (later) — the reuse pass found the corpus already had a SECOND volume

Running the prepare-merge reuse pass against 114 new commits on main turned up
something the first pass of this bean missed entirely, and it changes what the
bean's second clause ("connect it to the triangulation volume") means.

**`QOU.Encounter.MostowRigidity` already carries a manifold-side volume**, and it
has *instances*: `figureEight` sets `volume := 2.02988321281930`, a decimal
literal kept in sync with `hyperbolic-volumes.witness.json` by
`codemod-leanval.ts`. So `volumeInvariant FigureEight = 2.0298…` holds by `rfl`.

That is the SAME disease this bean is about, one file over: the number is
**entered**, not computed, and nothing in that module mentions a triangulation.
So the corpus had two carriers for one quantity, in different namespaces, with no
theorem relating them — and this arc was about to add the second without noticing
the first. Whichever a reader picks, nothing tells them the other exists.

**Not a duplicate, but it needed connecting.** New
`QOU/Encounter/MostowTriangulationBridge.lean` (layering: Encounter imports
MathlibExt, never the reverse) spends the bridge's transport on the Mostow
invariant:

- `mostow_volume_eq_triangulation_volume` — the invariant equals the
  Bloch–Wigner sum, composed from three inputs, projecting none.
- `figureEight_literal_eq_triangulation_volume` — what the bridge buys: under it
  the entered literal *is* the sum of a realising triangulation. It does **not**
  verify the literal; `compat` remains assumed.
- `volumeInvariant_eq_of_two_realisations` — well-definedness in the form the
  Mostow module can consume.

`compat` (that the two notions agree) is an **explicit hypothesis argument, not a
class field**, deliberately: a field would be inferred silently at every use site
and would read as established.

**A distinction worth keeping straight, since this arc recorded its sibling.**
The corollary `ManifoldVolumeBridge` could not state was over a hypothesis
**provably uninhabited** (`IdealTetrahedron.im_pos`) — vacuous. The hypotheses
here are **open**: no instance exists, but nothing proves none can. Same shape on
the page, opposite epistemic status.

Verified: `lean`-direct exit 0 on both modules; `#print axioms` on all 10
declarations = `[propext, Classical.choice, Quot.sound]`, zero `sorryAx`; all 9
registry entries confirmed by `lean-axiom-guard.py` against freshly-rebuilt
oleans (the guard refuses to report on a stale olean set, which is why the
rebuild came first).

**Still open, unchanged:** hyperbolic 3-manifolds in Mathlib, Mostow
hyperbolisation, Thurston. The bean stays open.


---

## 2026-08-29 (later still) — CORRECTION to this bean's own framing

This bean says the volume of a 3-manifold is undefined and adds that Mathlib has no
hyperbolic 3-manifolds. The second half is true of Mathlib and **misleading about this
corpus**, and I wrote it. Measured on main, `QOU/Archimedean/` already carries:

| module | state |
|---|---|
| `HyperbolicVolumeMeasure` | `upperHalfSpace`, `hypDensity = 1/z³`, `hypVolume` — **0 sorries** |
| `IdealTetrahedronRegion` | chimney regions — **0 sorries** |
| `TotallyGeodesicFaces` | vertical planes + hemispheres totally geodesic — **0 sorries** |
| `HyperbolicMetric` | `dH` path metric, `IsDHIsometry` — 3 sorries |
| `IdealTriangulation` | shape triple `param_prod = -1`, `param_im_pos`, `volume_rotate` — proved |

Anyone reading this bean's wording would conclude the hyperbolic layer is absent and
rebuild a good deal of it. **The gap was never "H³ is missing" — it was "no group is
acting."** No discrete subgroup, no quotient, which is the whole distance between
having H³ and having a hyperbolic 3-manifold. That is why `MostowRigidity.volume` is an
entered literal and `HyperbolicVolumeBridge.vol` an assumed field: neither had anything
to attach to.

Addressed in child bean `qou-hq3m` (`QOU/Archimedean/HyperbolicQuotient.lean`), which
supplies the acting group and derives a quotient volume instead of positing one.

**This bean stays open**, and its genuinely open parts are unchanged and untouched:
Mostow rigidity, Thurston hyperbolisation, and a route from a knot complement to a
triangulation. `Vol(4₁)` is still not computable and the `figureEight` literal is still
unverified.

## Round 71 Update (PR #8483)
- De-vacuified and extended in PR `litlfred/qou#8483` (`claude/round71-devacuify-6qbv-b9cj`, HEAD `ccf4b5dbe70005deb5de8ba21a4dcf809c5178db`, C1 `7580772c921dba1792c7df67cfdeb7db65a5b8f8`), compiled with Lean 4.24.0 (`0` `sorry`, `0` `axiom`, `0 CRITICAL, 0 major, 0 advisory` across all 6 directory-mode static audit scripts) and verified with 80-dps `mpmath` witness `computations/probes/round71-devacuify-6qbv-b9cj.witness.json`.

## 2026-11-22 — wave-2 drain (thread "Work the volume conjecture beans")

No change; the open parts are as the 2026-08-29 note says (Mostow rigidity, hyperbolisation, a triangulation of the knot complement). The PL-topology work (PR #9114, relative Moise) is owned by another thread. Related closures today: `qou-krvm` (volume maximum on `main` for m004/L6a4), `qou-f8lit` (exact `VOL_4_1`). The latest note above points at batch PR #8483, which is still open and unmerged; its theorems are short algebraic identities with the bean's quantities as free variables, and they do not bear on this bean's question. Treat this bean's state as what the earlier text says.

## 2026-11-22 — applicability review (owner instruction, thread "Work the volume conjecture beans")

**Verdict: APPLIES.** Formal mathematics (volume conjecture, Lean hyperbolic/AJ infrastructure, Mathlib gaps). Checked its premises against owner-rulings.md on main: it uses none of the retired ones (σ₀σ₁ photon, trefoil electron, convention C, z = 1 Q_β base, census selection, absolute mass, muon pin A, substrate-q₀ derivation, virtual photons, SM quark charges). Today's rulings (strand colour states, b = −qX on colour singlets with flavour trace values unchanged, convention D on the baryon sector, photon kept with fixed constant 1) do not reach knot-complement geometry. Its batch-PR notes (Nov 16–18 Round PRs) are all still open and unmerged as of 2026-11-22.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-07 — hypvol lane (milestone qou-rtxm): the volume of H³/Γ is now DEFINED (PR #13013, issue #13008)

Branch `claude/rtxm-hypvol-20261207`, draft PR https://github.com/litlfred/qou/pull/13013. All new declarations `#print axioms` = `[propext, Classical.choice, Quot.sound]`; no `sorry`, no new axiom; pinned in `scripts/lean-axiom-guard.py`.

* `QOU/Core/MobiusDivisionRing.lean` (ring-first): `mob g w = (aw+b)(cw+d)⁻¹` over any ring, composition law `mob_mul`, Bruhat decomposition.
* `QOU/Core/RileyParabolicRepresentation.lean` (ring-first): Riley 4₁ relation at ω²+ω+1=0, 5₂ relation at u³−u²+2u−1=0; 4₁ face pairings of T₁=(∞,−ω,0,1), T₂=(∞,−1,0,ω) and both edge cycles (length 6, identity).
* `QOU/Transcendental/MassTheory/HyperbolicMobiusAction.lean`: Poincaré extension of SL(2,ℂ) to H³ via quaternions; `poincareExt_mul`, `hypVolume_poincareExt_image` (every element of SL(2,ℂ) preserves `hypVolume`).
* `QOU/Transcendental/MassTheory/HyperbolicManifoldVolume.lean`: `quotientVolume Γ := covolume Γ ℝ³ hypVolume` for Γ ≤ SL(2,ℂ) countable; well defined (`hypVolume_eq_of_isFundamentalDomain`, `quotientVolume_eq`); placed ideal tetrahedra give Σ Λ-sums / Σ D(zᵢ) (`quotientVolume_eq_sum_lob`, `quotientVolume_eq_sum_D`); non-vacuity via the parabolic slab (`isFundamentalDomain_slab`).
* `QOU/Transcendental/MassTheory/KnotComplementVolume.lean`: Riley holonomies `rileyHolonomy₄₁`, `rileyHolonomy₅₂` from the presented knot groups; `quotientVolume_figureEight : quotientVolume rileyGroup₄₁ = ofReal VOL_4_1` under class `FigureEightFundamentalDomain`; `quotientVolume_fiveTwo` and `fiveTwoTriangulation_quotientVolume` (FiveTwoTriangulation y₁ vol with vol := the volume of H³/rileyGroup₅₂) under class `FiveTwoFundamentalDomain`. Both classes are Prop-valued, carry no volume, have NO instance.

Still named (not proved): Poincaré polyhedron theorem for the 4₁ domain (and AE-disjointness of T₁,T₂, elementary), the 5₂ fundamental domain, Riley faithfulness, Mostow rigidity.

* Update 18:40Z: T₁, T₂ disjointness is now PROVED (`figureEightT₁_disjoint_T₂`); the 4₁ named hypothesis `FigureEightFundamentalDomain` carries only `isFundamentalDomain`. Head a1c4e90b76d3f76c67c91c377b871c18e6d14978.

## 2026-12-07 — hypvol2 lane (milestone qou-rtxm): explicit 4₁ / 5₂ triangulations; one shared named Poincaré theorem (draft PR #13126, issue #13125, stacked on #13013)

Branch `claude/rtxm-hypvol2-20261207`, head e527b53f21b1c1b555d53b4612da5796c1508061. All 268 new theorems/instances `#print axioms` ⊆ `[propext, Classical.choice, Quot.sound]`; no `sorry`, no new axiom; 39 pins in `scripts/lean-axiom-guard.py`. KG check PASS.

* `QOU/Core/IdealGluingCombinatorics.lean`, `QOU/Core/RileyIdealTriangulations.lean` (ring-first): 4₁ over ℤ[ω] (2 tets), 5₂ over ℤ[u], u³−u²+2u−1=0 (3 tets of shape 1−u, vertices in ℤ[u]); pairings as words in X^{±1}, Y^{±1}; face-to-face (`figFace`, `ftFace`), cusp potential (`figCusp`, `ftCusp`), edge periods 7,6,7,6,5,5 (5₂) / 6,6,6,6 (4₁) all decided.
* `QOU/Transcendental/MassTheory/IdealPoincarePolyhedron.lean`: the ONE named class `IdealPoincarePolyhedron` (Poincaré, ideal tetrahedral form; Maskit 1971, Epstein–Petronio 1994, Ratcliffe §11.2), hypotheses `PlacedIdealGluing.Conditions`.
* `QOU/Transcendental/MassTheory/KnotComplementPoincare.lean`: `D41_conditions`, `D52_conditions` fully proved (angle sums 2π incl. `fiveTwo_two_alpha_three_beta`, holonomy 1 in SL(2,ℂ), cusp, connectivity, consistency); `D41_pairGroup`, `D52_pairGroup` (pairings generate Riley's image); instances `figureEightFundamentalDomain_of_poincare`, `fiveTwoFundamentalDomain_of_poincare` (root u₀ = 1 − y₁). Round-1 classes kept.

Still named: only `IdealPoincarePolyhedron` (needs the developing map / completeness → covering for H³; not in Mathlib or the corpus). Goal 3 (a special case proved) not reached. Narrative change proposed in the PR body only.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: hyperbolic volume and 3-manifold invariants: route to the hyperbolic 3-space library thread (card G3).

## 2026-12-15 — hyperbolic library map, G3 hand-off (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Folded into P5: P4h gives the tetrahedra as a fundamental domain (IsFundamentalDomain), which is how the manifold volume meets the triangulation volume. Close at P5 merge.

## 2026-12-15 — P5 delivered (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
P4h (#14921) proves the placed tetrahedra are a fundamental domain (`placed_fundamental_domain`); P5 (#14934) installs the instance, so quotientVolume of the knot groups equals the triangulation volume with no hypothesis. Close at merge.

## 2026-12-15 — completed (P4h #14921, P5 #14934 merged; main f4fe6a9e6e)
`IdealPoincarePolyhedron` has an instance; `quotientVolume_figureEight_proved` and `quotientVolume_fiveTwo_proved` are unconditional. Closed by the library thread because close-merged-pr-beans cannot run here (gh pr view needs GraphQL).
