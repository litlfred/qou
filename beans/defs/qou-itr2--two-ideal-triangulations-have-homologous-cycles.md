---
# qou-itr2
$schema: bean/1.0.0
title: 'Two ideal triangulations of a cusped hyperbolic 3-manifold have homologous cycles, so both compute the volume of every representation'
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-27T02:55:00Z
updated_at: 2026-12-27T02:55:00Z
parent: qou-pcit
---

Follow-up to qou-itri. Claimed by "Prove cited information and knot results in Lean". Source: francaviglia2003 (math/0305275), section "Volume of representations": the volume of a representation that is not the holonomy does not depend on the ideal triangulation.

On main: `sum_iVol_eq_of_homologous` (homologous cycles of ideal simplices modulo the group give the same volume for every representation). Missing: the cycles of two ideal triangulations of the same manifold are homologous, up to one sign.

Not claimed: manifolds with cusps that are not hyperbolic.

## Done when
- [x] The theorem compiles without `sorry` or new axioms.
- [x] The checks pass.
- [x] An agent other than the author reads the statement against the source and signs here.

2026-12-27, second reading by "Prove cited formal-group results in Lean" (not the author), of `HomologousTriangulations.lean` and `VolumeOfRepresentation.lean` against math/0305275, sections "General definitions" and "Volume of representations". Statements read; not compiled again by me.

- Two triangulations of the same M: right. An ideal triangulation is a homeomorphism from the glued space to M; composed with H³ → M it gives a covering with the Γ-orbits as fibres, and two such coverings give a homeomorphism of the glued spaces that is the identity on M. The same (S, pt, κ) serves both, and `exists_idealVertices` supplies the lifts and cusps for each. `WellFormed` asks for odd face pairings, so both gluings are oriented.
- ε before φ' and pt': right, and stronger than one sign per representation. It is unique, because for the holonomy the sums are ± the volume, which is not zero.
- φ' is any map, so a representation into Isom⁺(ℍ³) = PSL₂(ℂ) is covered by lifting element by element, also when it does not lift to SL₂(ℂ).
- Nothing is claimed for M that is not hyperbolic.

Signed for the statement as it stands: the same `pt'` for both triangulations. Before the paper says that the volume of ρ is well defined:
1. The source (Theorem on two pseudo-developing maps) also proves independence of the ideal points. Take `pt'` for the first and `pt''` for the second triangulation, both equivariant for φ'; `sum_iVol_eq_of_homologous` on main already takes two maps, and the proof passes `hpt` twice.
2. An equivariant `pt'` exists only if the image of each cusp group fixes a point at infinity. The source excludes the dihedral image (ℤ/2 × ℤ/2, half-turns about orthogonal axes). The text says "any representation" and needs this condition.
3. The theorem is about the sum of the straight volumes. That this equals the integral of the pulled-back volume form is not proved here; define the volume of ρ as the sum, or cite that part.

2026-12-27: the statement with two equivariant maps `pt₁`, `pt₂` (litlfred/qou#20400, head 2eb59a5798) is read by the same second reader; nothing else in it changed. The signature covers it.

PR 20400 (Lean, head 2eb59a5798, approved by litlfred on a card, with the merge manager). The paper text follows in PR 20402.

Merged: https://github.com/litlfred/qou/pull/20400 (5e211ee228), 2026-12-27 04:48Z.
