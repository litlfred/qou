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
the `SL(2,ℝ)` action) but no hyperbolic 3-space, no `PSL(2,ℂ)` action on it, and no
hyperbolic volume. The corpus already has, sorry-free:

* `IdealTetrahedron`, `IdealTriangulation`, the edge parameters `z, z′, z″` and both forms of
  the gluing equations (`QOU/Transcendental/BraidKnotOctonion/IdealTriangulation.lean`);
* `D(z) = Λ(α)+Λ(β)+Λ(γ)` and Kummer's identity (`MathlibExt/BlochWignerLobachevsky.lean`,
  `KummerRadial`): the **analytic** factor. The **geometric** factor, that `Λ(α)+Λ(β)+Λ(γ)` is
  the volume of a region of `ℍ³`, is a definition today, not a theorem;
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

## 4. Milestones

One PR per milestone; each is useful on its own. Sizes are rough Lean line counts.

### Layer A: algebra (no analysis)

| # | Content | Size |
|---|---|---|
| **A1** | Shape algebra over `CommRing R`: a shape is `z` with `z` and `1 − z` units; `z′`, `z″`; `z z′ z″ = −1`; the 3-cycle and orientation reversal; edge parameters of all 12 vertex orderings (Klein four acts trivially). Cross-ratio of four distinct points of `ℙ¹(K)` and its `PGL(2,K)`-invariance. | 400 |
| **A2** | Gluing data with **cusp rows**: the cusp triangulation of each vertex link, holonomy of a normal curve as a monomial in the shapes, completeness equations. The Neumann–Zagier symplectic identity for edge and cusp rows together, extending `GluingData`. | 600 |
| **A3** | Möbius action of `SL(2,K)` on `ℙ¹(K)` (via Mathlib's `OnePoint`/`Projectivization`, checked on the pin), 3-transitivity, the "fourth vertex from three vertices and a shape" lemma, generation of `SL(2,K)` by upper-triangular matrices and `w`. Algebraic developing map: a solution of the edge equations gives a holonomy representation of the face-pairing groupoid into `PGL(2,K)`. | 700 |

### Layer H: geometry and analysis

| # | Content | Size |
|---|---|---|
| **H1** | Bruhat generation of `SL(2, K)` by upper-triangular elements and `S` (moved here from A3: it is needed only for the `ℍ³` action, and is matrix-bound). Upper half-space `ℍ³ = ℂ × ℝ_{>0}` (quaternion picture `z + t j`); Poincaré extension of the `SL(2,ℂ)` action, kernel `±1`, so `PSL(2,ℂ)` acts; extension to the sphere at infinity `ℂ̂` agreeing with A3. | 600 |
| **H2** | The metric `cosh d = 1 + (|z−w|² + (s−t)²)/(2st)`: metric space axioms (template: Mathlib's `UpperHalfPlane.Metric` proof, which goes through in dimension 3), `PSL(2,ℂ)` acts by isometries (checked on the generators of A3), geodesics, completeness and properness of `ℍ³`. | 900 |
| **H3** | The volume measure `t⁻³ dx dy dt` and its `PSL(2,ℂ)`-invariance (change of variables, on generators). | 500 |
| **H4** | **Ideal tetrahedron volume:** the convex hull of `0, 1, ∞, z` has measure `Λ(α)+Λ(β)+Λ(γ)` (Milnor's computation: integrate `t⁻³` over the prism above the hemisphere, split the base triangle at its circumcentre into six right triangles). Turns `IdealTetrahedron.volume` from a definition into a theorem. | 1200 |
| **H5** | Complete hyperbolic 3-manifolds as quotients `ℍ³/Γ` for `Γ ≤ PSL(2,ℂ)` discrete, acting freely and properly discontinuously; volume as the measure of a fundamental domain (Mathlib `IsFundamentalDomain`, quotient measure), independent of the domain. | 800 |
| **H6** | **Thurston's gluing theorem**, in Purcell's form: an ideal triangulation of `M` with shapes in the upper half plane satisfying the edge equations (product 1, angle sum `2π`) and the completeness equations gives a developing map `M̃ → ℍ³` that is a homeomorphism, so `M ≅ ℍ³/Γ`, and `vol = Σ D(zᵢ)`. Split H6a (local homeomorphism near edges and faces) and H6b (cusps: completeness ⇒ Euclidean cusp tori ⇒ horoball neighbourhoods ⇒ covering ⇒ homeomorphism, since `ℍ³` is simply connected). | 2500 |
| **H7** | **Casson–Rivin:** an interior maximiser of the volume functional on the angle polytope satisfies the edge equations (existing `NZVolumeCritical`) **and** the completeness equations (new, via the cusp rows of A2), hence by H6 gives the complete structure with volume equal to the maximum. | 700 |
| **H8** | Wire it in: give `HyperbolicVolumeBridge` its first instance and turn the `casson_rivin` field of `PuncturedTorusBundleCitations` into a theorem, with `vol` the volume of the structure from H6 (see D3). | 300 |

Dependencies: A1 → A2 → A3; A3 → H1 → H2 → H3 → H4; H2, H3 → H5; A2, A3, H4, H5 → H6; H6 + A2 → H7 → H8.
H4 does not need H5–H6 and can run in parallel with them.

**Status.** A1+A3 chosen by the owner (2026-12-14) and done in PR #14426: basis-free
(`Module.End R (R × R)`, no `Matrix`), ring-first; the field appears only in the `OnePoint K`
bridge. The full face-pairing holonomy moves to A2.

## 5. Decisions for the owner

* **D0, first math PR.** Recommended: **A1 + A3** (algebra only; it reuses and generalises the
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
