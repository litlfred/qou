import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kuperberg-a2-spider-coend-and-qcd-scale-bridge",
  of: "thm:kuperberg-a2-spider-coend-and-qcd-scale-bridge",
  title:
    "Laurent square-minus-two positivity, two-basis planar web idempotent multiplication, polynomial coend identities in $\\mathbb{Z}[q, q^{-1}]$, and integer Casimir arithmetic",
  uses: [
    "thm:kuperberg-a2-spider-coend-and-qcd-scale-bridge",
    "prop:color-su3-from-g2",
  ],
  lean: {
    ref: "qou:QOU.EightfoldWay.KuperbergA2SpiderCoendAndQcdScaleBridge.kuperberg_end_v_vstar_and_v_v_projector_idempotents",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked clause-by-clause in `QOU/EightfoldWay/KuperbergA2SpiderCoendAndQcdScaleBridge.lean`: Clause 1 via `kuperberg_a2_spider_coherence_and_patch_positivity`; Clause 2 via `kuperberg_end_v_vstar_and_v_v_projector_idempotents`; Clause 3 via `eightfold_way_tensor_cube_adjoint_square_and_coend_filtration`; Clause 4 via `su3_beta_coefficients_from_kuperberg_a2_casimirs`.",
    },
  ],
});
