import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borromean-pure-braid-uniqueness-and-neutron-orientation",
  of: "thm:borromean-pure-braid-uniqueness-and-neutron-orientation",
  title:
    "Exhaustive freely-reduced $B_3$ linking census, Garside $\\Delta_3$ conjugacy, $2 \\times 2$ Burau Cayley--Hamilton trace contraction, and palindromic Laurent cone positivity",
  uses: [
    "thm:borromean-pure-braid-uniqueness-and-neutron-orientation",
    "def:borromean-baryon",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.BorromeanPureBraidUniquenessAndNeutronOrientationN26.zero_linking_pure_len_six_iff",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked clause-by-clause in `QOU/StandardModel/BorromeanPureBraidUniquenessAndNeutronOrientationN26.lean`.",
    },
  ],
});
