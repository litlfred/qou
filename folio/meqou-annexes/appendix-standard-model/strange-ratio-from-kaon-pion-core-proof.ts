import { proof } from "../../schema/builders";

export default proof({
  label: "prf:strange-ratio-from-kaon-pion-core",
  of: "prop:strange-ratio-from-kaon-pion-core",
  title:
    "Proof that leading-order GMOR and the kaon--pion core give $2m_s = (2[3]_q[4]_q - 1)(m_u + m_d)$",
  uses: [
    "prop:strange-ratio-from-kaon-pion-core",
    "meqou-standard-model:thm:strange-fusion-pair-selection-and-dashen-shift",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.StrangeRatioFromKaonPionCore.gmor_n40_strange_law_of_regular",
    validation: "not_checked",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Follows `gmor_n40_strange_law`, `gmor_n40_strange_law_of_regular`, `gmor_n40charged_strange_law`, `n40_p7_incompatible` and `obstruction_at_one` in `QOU/StandardModel/StrangeRatioFromKaonPionCore.lean`. Not built in the authoring container (no toolchain).",
    },
  ],
});
