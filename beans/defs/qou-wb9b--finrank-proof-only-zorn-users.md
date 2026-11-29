---
# qou-wb9b
$schema: bean/1.0.0
title: 'Slice B of qou-wb99: clear the finrank uses that sit only inside proofs'
status: todo
type: task
priority: normal
tags:
    - constructive
    - axioms
created_at: 2026-11-29T19:40:00Z
updated_at: 2026-11-29T19:40:00Z
parent: qou-wb99
---

The owner chose option A on 2026-11-29 ("A... but keep going on analysis and derivation").

Mathlib defines `Module.finrank` through `Cardinal`, so any declaration whose statement names `finrank` reaches Zorn whatever its proof does. Of the 184 algebraic Zorn roots through `Module.finrank`, 134 name it in the statement. Leave those as they are: restating them with basis counts is option B and needs the owner.

About 10 roots use `finrank` only inside the proof. Replace it there with `Fintype.card` of an explicit basis, following slices 1 and A (#10413, #10417):

- QOU/MassTheory/brings_euler_characteristic.lean: hochschildEulerChar, hochschild_euler_eq_two_sub_two_genus
- BraidKnotOctonion/OVTopAssembly.lean: snSpectralData
- BraidKnotOctonion/PieceASpechtCharacter.lean: trace_centralC2_regular_rep
- MathlibExt/MajStandardization.lean: SnWedderburnSpectralData.rank
- BraidKnotOctonion/SnIsotypicSpechtSplitInstance.lean: instSnIsotypicSpechtSplit, matrixSplit_centralC2, matrixSplit_centralC2_sub_eq_zero
- BraidKnotOctonion/OctonionicSu3RankObstruction.lean: no_faithful_generator_identification
- MathlibExt/EulerCharacteristic.lean: imRank

Then record `finrank` as the Zorn boundary in the strata report. The root list is /mnt/project-files/constructive-strata-2026-11-29/zorn-algebraic-roots.json. The build-and-measure tooling is in scripts/lean/axiom-strata/, and an import-cone driver is described in #10417.

## Done when
The proof-only roots above are S2 in an AxiomStrata scan, all affected cone modules build, and the PR is merged.
