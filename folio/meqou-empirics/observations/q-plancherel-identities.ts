import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-plancherel-identities",
  title: "The $q$-Plancherel measure: conjugation, fake-degree form and total mass",
  tags: ["q-plancherel", "fake-degree", "molien", "hook-lengths", "lean"],
  lean: {
    ref: "qou:QOU.QPlancherelSymmetry.qPlancherel_identities",
    validation: "leanok",
  },
  cites: ["feray-meliot2012"],
  uses: ["meqou-geometry-and-mass:prop:q-plancherel-measure-conjugation-identities", "meqou-standard-model:prop:molien-weight-probability"],
  proofs: ["prf:q-plancherel-identities"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "Split out of conj:q-plancherel-asymptotic-skeleton, where items 1 and 2 were checked by computer for n ≤ 9. Lean: `lean/BraidKnotOctonion/QPlancherelSymmetry.lean` (`qPlancherel_inv_transpose`, `qPlancherel_sq_mul_qFact`, `sum_hookLength_eq`); item 3 is `QOU.QPlancherelProcess.feray_meliot_proposition_2_1`. The earlier check is `computations/probes/molien_feray_meliot_bridge_probe.py`. The two hook identities are Macdonald, Symmetric Functions and Hall Polynomials, I.1, Examples 2 and 3.",
    },
  ],
});
