import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sm-colour-triplet-identification",
  title: "Identification: the tower's colour triplet is the up-quark triplet",
  interprets: "conj:sm-colour-stabilizer-action",
  uses: ["conj:sm-colour-stabilizer-action"],
  cites: ["furey2016"],
  tags: ["appendix", "standard-model", "color", "octonion", "identification"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-13",
      body:
        "Owner card tap 2026-12-13 20:38Z, verbatim option: *\"A: Up quarks (3, sign -i)\"*. Identification, not a " +
        "theorem. The matching facts it rests on are proved in `QOU/EightfoldWay/FureyIdealTowerTest.lean` " +
        "(`colourSpan_eq_slEnd`, `eq_smul_one_of_commute_psi`, `intertwine_conj_eq_zero`, `fock_neg_tIdx`, " +
        "`extD_level2_expand`) and `QOU/StandardModel/ColourBridge.lean` (`eq_smul_one_of_commute_chev`). Bean `qou-z4wf`.",
      see: "https://github.com/litlfred/qou/pull/14194",
    },
  ],
});
