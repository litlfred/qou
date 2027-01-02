import { remark } from "../../schema/builders";

/**
 * Reading behind the light-binding signs. It was the conjecture
 * kirchhoff-tellegen-port-reduction-hypothesis until 2027-01-01; the operator on the 3A strands is
 * not defined, so there is no statement to prove (owner's relabelling rule of 2027-01-01).
 */
export default remark({
  label: "rem:kirchhoff-tellegen-port-reduction-reading",
  renamedFrom: ["meqou-standard-model:rem:kirchhoff-tellegen-port-reduction-reading"],
  interprets: "prop:kirchhoff-tellegen-ckm-light-binding",
  lean: { ref: "qou:QOU.Nuclear.ReciprocalReductionSymmetric.gyrator_eq_zero" },
  title:
    "Reading the port matrix $\\mathcal{L}_A$ as what remains of the $3A$ quark strands",
  uses: [
    "prop:kirchhoff-tellegen-ckm-light-binding",
    "meqou-foundations:prop:sl3-web-port-budget-and-polylog-moment",
  ],
  tags: ["kirchhoff-networks", "tellegen-gyrator", "sl3-webs", "light-nuclei", "open-problem"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body:
        "Was the conjecture kirchhoff-tellegen-port-reduction-hypothesis. Lean: `reduced_symm`, `gyrator_eq_zero`, `gyrator_forces_q_sq` and `exists_reduction` in `QOU/Nuclear/ReciprocalReductionSymmetric.lean`. The class `KirchhoffTellegenPortReductionHypothesis` in `QOU/Nuclear/KirchhoffTellegenLightBinding.lean` stays as the premise of the light-binding signs; its rational instance `ratPortReductionModel` shows only that the premise is consistent. Audit `docs/audits/2027-01-01-conjecture-lot-bond-port-networks.md`; work item qou-bpn1.",
    },
  ],
});
