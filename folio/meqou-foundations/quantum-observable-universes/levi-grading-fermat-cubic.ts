import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:levi-grading-fermat-cubic",
  title: "Rational cubic balance on a $(3, 2)$ split exterior module reduces to Fermat's cubic",
  lean: {
    ref: "qou:QOU.StandardModel.AnomalyFreeHypercharge.hypercharge_fermat_cubic",
    validation: "leanok",
  },
  uses: ["prop:exclusion-channel-exterior-square"],
  proofs: ["prf:levi-grading-fermat-cubic"],
  cites: ["lohitsiri-tong2020-hypercharge-flt", "geng-marshak1989", "minahan-ramond-warner1990"],
  tags: ["levi-grading", "cubic-balance", "number-theory", "split-bundle"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Promoted from Annex C (`prop:hypercharge-fermat-cubic`) under bean `qou-axp1` Tranche A4; particle-free `[CommRing K]` / `ℚ` statement backed directly by `QOU.StandardModel.AnomalyFreeHypercharge.hypercharge_fermat_cubic`.",
    },
  ],
});
