# Plan: a hyperbolic 3-space library in Lean, towards Thurston's gluing theorem and Casson–Rivin

Issue #14395 (stage 2). Owner choice "B" in the thread "Prove the cited topology behind
Vol(4₁)", 2026-12-14. This is a plan only. No Lean is written until the owner approves the
first math PR on a decision card.

## 1. Goal

Discharge, by proof, the cited inputs of `PuncturedTorusBundleCitations`
(`QOU/Transcendental/Observations/ConnectorVol41ChainReal.lean`, PR #14396) that are
hyperbolic geometry:

* **C5 (Casson–Rivin):** a positive angle structure that maximises the volume functional
  gives the complete hyperbolic structure, and the hyperbolic volume equals the maximum.
* the geometric half of `HyperbolicVolumeBridge`
  (`QOU/Transcendental/BraidKnotOctonion/ManifoldVolumeBridge.lean`): that a triangulation
  whose shapes solve the gluing equations *realises* a hyperbolic manifold whose volume is
  `Σ D(zᵢ)`.

Out of scope here (they stay cited, see §6): C2 (the `RL` bundle is `S³ ∖ 4₁`, a PL
topology fact), the C3 triangulation fact (PR #14396 narrows it), and Mostow–Prasad
rigidity.

## 2. Literature first

| Source | What we take |
|---|---|
| Thurston, *The geometry and topology of 3-manifolds* (1978), Ch. 4 and 7 | gluing and completeness equations; ideal tetrahedron volume via Λ |
| Milnor, *Hyperbolic geometry: the first 150 years* (1982) | `Vol Δ(α,β,γ) = Λ(α)+Λ(β)+Λ(γ)` |
| Ratcliffe, *Foundations of Hyperbolic Manifolds*, Ch. 4, 10.5, 11 | upper half-space model, Poincaré extension, metric, gluing of polyhedra |
| Purcell, *Hyperbolic Knot Theory* (AMS GSM 209, 2020), Ch. 4, 9 | the gluing theorem with the completeness criterion, in the form we formalise; Casson–Rivin proof |
| Futer–Guéritaud, *From angled triangulations to hyperbolic structures* (2011), Thm 1.2 | Casson–Rivin, critical point ⇒ complete structure |
| Neumann–Zagier (1985) | the symplectic form of the gluing matrix, cusp rows |
| Benedetti–Petronio, *Lectures on Hyperbolic Geometry*, E.6 | second proof of the gluing theorem |

Mathlib (pin `f897ebcf`) has the hyperbolic **plane** (`UpperHalfPlane`, its metric and
the `SL(2,ℝ)` action) but no hyperbolic 3-space.

**Correction (2026-12-14, after a fuller corpus grep).** The first version of this plan said
the corpus has no `ℍ³`. That was wrong: the corpus already has most of the geometric layer,
sorry-free, under `QOU/Core/` and `QOU/Transcendental/MassTheory/`:

| Plan item | Already in the corpus |
|---|---|
| H1 `ℍ³` and the `SL(2,ℂ)` action | `QOU/Core/QuaternionPoincareExtension.lean` (ring-first Poincaré extension, Bruhat induction `det_one_induction`, composition law, generators), `HyperbolicMobiusAction*` |
| H3 volume measure and its invariance | `HyperbolicVolumeMeasure`, `HyperbolicVolumeInversion`, `HyperbolicMobiusAction/*` (`hypVolume_poincareExt_image`) |
| H4 ideal tetrahedron volume | `HyperbolicVolumeFubini/*`, `OrthoschemeTiling.hypVolume_chimney_inscribedTriangle` (Milnor), `IdealTetVolumeChimneyBridge` (`= D(z)`), `GeodesicFaceH3`, `IdealBoundaryGeodesicPlane`, `IdealTetFromVertices/*` |
| H5 `ℍ³/Γ` and its volume | `HyperbolicManifoldVolume*` (`quotientVolume` = Mathlib covolume, independence of the domain, `= Σ Λ = Σ D(zᵢ)`), `HyperbolicQuotient` |
| hypotheses of Poincaré's theorem | `IdealPoincarePolyhedron.lean` (`PlacedIdealGluing`, `Conditions`: edges, cusps, connectedness), proved for the Riley gluings `D41`, `D52` in `KnotComplementPoincare/*` |

What is **not** proved is the conclusion: the named class `IdealPoincarePolyhedron`
(Poincaré's polyhedron theorem, ideal tetrahedral form). `Vol(4₁)` and `Vol(5₂)` on main are
conditional on it (`quotientVolume_figureEight_of_poincare`,
`fiveTwoTriangulation_of_poincare`).

Also already in the corpus:

* `IdealTetrahedron`, `IdealTriangulation`, the edge parameters `z, z′, z″` and both forms of
  the gluing equations (`QOU/Transcendental/BraidKnotOctonion/IdealTriangulation.lean`);
* `D(z) = Λ(α)+Λ(β)+Λ(γ)` and Kummer's identity (`MathlibExt/BlochWignerLobachevsky.lean`,
  `KummerRadial`): the **analytic** factor. The geometric factor is proved by `HypVolumeChimney` (above);
* the angle polytope, strict concavity and the m004 maximum (`RivinAffineSlice*`,
  `AngleStructureUniqueness`, `M004AngleStructure`);
* the critical-point half of Casson–Rivin for the edge equations
  (`NZVolumeCritical.logModulus_gluing`, `exists_nzSolution_of_isVolMax`).
  `GluingData` carries edge rows only, **no cusp rows**, so completeness is not yet covered.

## 3. Placement and rules

Two layers, following the transcendental boundary (`scripts/transcendental-boundary-audit.py`
flags metric, measure and limit APIs anywhere outside `QOU/Transcendental/`):

* **Layer A, algebraic, ring-first** (`qou-lean-rules` §7c): `MathlibExt/Hyperbolic/` with
  Mathlib-style namespaces, upstream tags in the docstrings. Shapes as units of a commutative
  ring, Möbius maps over a field only where a dimension or 3-transitivity argument needs it.
  No fractions: `z′ = (1 − z)⁻¹` is a unit inverse.
* **Layer H, analytic:** `QOU/Transcendental/MathlibExt/Hyperbolic3/`, one archimedean step
  named per module (§7e). The volume integral and the metric are T3 steps, here *proved*
  rather than cited.

Every module: BP001–BP008 lint, zero `sorry`, zero `axiom`, zero `QOU.*` model imports, no
measured value anywhere. A paper block is added only on an owner card.

## 4. Milestones (revised 2026-12-14)

**Done.** A1+A3 (PR #14426): ring-first shapes, brackets, cross-ratio, fourth vertex,
3-transitivity, the edge equation as closure of the development. H1, H3, H4, H5: already in
the corpus (§2). The plan's H2 (the distance function) is not needed for any target below
and is dropped unless a later step needs it.

**Priority** (owner decision in the batch-B drain thread, 2026-12-14 23:57Z, relayed to this
thread): make `Vol(4₁)` and `Vol(5₂)` unconditional by proving `IdealPoincarePolyhedron`.
This is the plan's H6, aimed at the existing class rather than a new statement. Its
conclusion (`AEDisjoint` pieces whose union is an `IsFundamentalDomain` for the pairing group,
for `hypVolume`) is exactly what H5's `quotientVolume` consumes, so the class is not
reshaped. The proof is general (every `PlacedIdealGluing` satisfying `Conditions`), so it
discharges `D41` and `D52` through the existing wiring at once. A proof for the two domains
only would still need the global step P4, so it saves little.

**Status 2026-12-19: P1–P5 are done and merged.** `IdealPoincarePolyhedron` has an instance
(`QOU.Archimedean.IdealPoincareGlobalStep.idealPoincarePolyhedron`), and
`quotientVolume_figureEight_proved` and `quotientVolume_fiveTwo_proved` are unconditional on
main. The PRs: P1+P2 #14506; P3 #14569; P4 foundations #14576; P4f #14587; P4g (3D tiling)
#14801; P4h (fundamental domain) #14921; P5 #14934. Beans qou-5gai, qou-8mtd and qou-b84o are
closed. The next steps toward C5 (A2, G, H7, H8 below) have not started and need an owner
card.

| # | Content | Size |
|---|---|---|
| **P1** | Face step: a pairing carries its face onto the partner face with the two tetrahedra on opposite sides (from `pair_vertex` and the odd vertex maps), so near an interior face point the two meet only along the face. | 600 |
| **P2** | Edge step: around an edge, the `N` translates met in the cycle fill a neighbourhood of each interior edge point and overlap only in faces (angle sum `2π`, cycle holonomy `1`; uses A3's development around an edge). | 1000 |
| **P3** | Cusp step: at each ideal vertex the cusp condition makes the stabiliser parabolic with a lattice of translations (`HorizontalTranslationGroup`), and a horoball neighbourhood is tiled by its translates of the truncated cusp pieces. | 1200 |
| **P4** | Global step (Ratcliffe §11.2, Epstein–Petronio): the translates `γ·Tᵢ` (`γ` in the pairing group) are locally finite. They cover a set that is open (P1–P3) and closed in the connected `ℍ³`, so they cover all of it. Distinct translates overlap in null sets, because the glued complex covers the simply connected `ℍ³` and so is one-sheeted. This is the hard step; Mathlib's `IsCoveringMap` and path lifting are checked first. | 2500 |
| **P5** | `instance : IdealPoincarePolyhedron`, which makes `Vol(4₁)` and `Vol(5₂)` unconditional on main. Update beans qou-5gai, qou-8mtd, qou-b84o, qou-w3eg, qou-ct0m, qou-p494, qou-sd8y, qou-1vu3, qou-w61k. | 200 |

**Then, towards C5.**

| # | Content | Size |
|---|---|---|
| **A2** | Cusp rows of the gluing matrix, completeness equations, the Neumann–Zagier identity with cusp rows, and the face-pairing holonomy. | 600 |
| **G** | Thurston's gluing theorem, via P. An abstract ideal triangulation with shapes solving the edge and completeness equations is placed in `ℍ³`, developing with A3's fourth vertex. The placement satisfies `Conditions`, and P then gives `M ≅ ℍ³/Γ` with `vol = Σ D(zᵢ)`. | 1200 |
| **H7** | Casson–Rivin: an interior maximiser satisfies the edge equations (`NZVolumeCritical`) and the completeness equations (A2), so G gives the complete structure, with volume equal to the maximum. | 700 |
| **H8** | Wire it in: an instance of `HyperbolicVolumeBridge`, and the `casson_rivin` field of `PuncturedTorusBundleCitations` becomes a theorem (D3). | 300 |

Dependencies: P1, P2, P3 → P4 → P5; A2 + P → G → H7 → H8.

## 5. Decisions for the owner

* **D0, first math PR.** Chosen: **A1 + A3** (done, #14426). Was recommended: (algebra only; it reuses and generalises the
  corpus's `z, z′, z″` and touches no strangler). Alternatives: H1 + H2 (the space and its
  metric first), or H4 (the volume formula first, the largest single gain).
* **D1, route.** (a) general theory, milestones in the order above; (b) an m004 vertical slice
  first, specialising H6 to the two-tetrahedron complex, then generalising. Recommended:
  (a). The m004 slice still needs a general argument (a local-homeomorphism and covering
  step, or Poincaré's polyhedron theorem), so the saving is small and the work is redone
  later.
* **D2, placement.** Recommended: the two layers of §3 under the existing roots. Alternative: a
  seventh Reservoir package `HyperbolicManifolds`, which needs a lakefile change and an
  admission past the transcendental-boundary ratchet.
* **D3, Mostow–Prasad.** `vol : M → ℝ` in the citation structure is a function of the manifold,
  which needs rigidity. Recommended: restate `vol` as the volume of a given complete structure
  (H5), and keep "every complete structure on `M` has the same volume" as one named
  citation [mostow1968, prasad1973]. Proving rigidity is a separate, larger project.

## 6. What stays cited after H8

* C2, the `RL` bundle is `S³ ∖ 4₁` [gueritaud2006 App. B]: PL topology, separate issue.
* C3, the layered complex triangulates its bundle [gueritaud2006 §3.2]: narrowed in #14396.
* Mostow–Prasad rigidity (if D3 is taken as recommended).

## 7. Risks

* H6 is the hard theorem (Purcell Ch. 4 is about 20 pages, with covering-space arguments).
  Mathlib has `IsCoveringMap` and path lifting; whether its simply-connected and lifting API
  is enough on the pin is checked at the start of H6, and a gap there becomes its own
  MathlibExt milestone.
* H4 needs Fubini and change of variables on unbounded regions with a singular density; the
  integrability lemmas are most of the work.
* §7e asks each transcendental module to name one archimedean step from T1/T2/T3. A proved
  geometric identification is not quite T3 ("cited"); the plan tags such modules T3 and asks
  the owner if a different tag is wanted when the first H PR is offered.
