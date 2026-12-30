---
# qou-mxk6
$schema: bean/1.0.0
title: 'Matrix to Module.End drain (Dec 26): files left on Matrix, with reasons'
status: in-progress
type: task
priority: normal
created_at: 2026-12-26T12:10:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-ifwe
---

Thread "Port the QuantumSl2 R-matrix chain to Module.End" (Carl: "Keep draining", Dec 26).
Rule (skills/local/matrix-to-end.md): port a file only when it can keep the same statements on
`Module.End` over a commutative ring. The files below stay on `Matrix` for now; each needs Matrix
itself or an upstream Matrix definition, so a port would change statements or force a large
upstream port first.

## Need Matrix itself (leave as is)

| File | Reason |
|---|---|
| QOU/Confinement/CollisionSDPStructure | positive semidefinite matrices over ℝ (SDP weak duality) |
| QOU/Transcendental/MassTheory/BridgeAColourSplit | normed ℂ matrix analysis (linfty op norm, fundamental solutions) |
| QOU/Core/fai_projector_coadjoint_orbit | ℂ unitary group conjugation, spectrum |
| MathlibExt/WeightedTraceCasimir | product of matrix algebras `∀ i, Matrix (J i) (J i) R` (Wedderburn form) |
| SDPStrongDuality, HeckeH4Semisimple, HeckeH4BlockMap*, FunctorialQOUModels | Matrix is the object of study |
| OctonionDerivationsUpperBound | `decide` over ℤ matrices |
| AnnularBlob | Sylvester determinant via fromBlocks |
| CellDiracBridge | Mathlib `Mat R` category |
| TLBlockCatalan | `PosSemidef` feasibility lemma over ℝ |

## Wait on an upstream Matrix definition or an open PR

| File | Blocker |
|---|---|
| QOU/Nuclear/PairMonodromySymmetry | upstream BlockSectorRestriction Matrix defs over a field |
| BorromeanRingColouredTrace, DrinfeldKohnoThree, BridgeADeligneTrivialCover | upstream Matrix defs (NucleonWeightSpaceQTrace, RMatrix/FormalBridgeA, BridgeADeligneGauge) |
| BondCubicY221Poly, BondCubicY2111Poly | need the operator bond-cubic lemmas of PR 19634 (TLHecke) |
| ChiralHolonomyChargeSymmetry | its chapter block .lean restates in Matrix |
| QBetaSixStrandHaarCatalanSynthesis | importer uses `.trace` dot notation |

## In progress

- ColourStructureConstantCommutator + importer Su3StructureConstants (joint port, coordinator 12:00Z).
