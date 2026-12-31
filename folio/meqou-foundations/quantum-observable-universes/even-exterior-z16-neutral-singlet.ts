import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:even-exterior-z16-neutral-singlet",
  title: "The $\\mathbb{Z}/16$ count of $\\Lambda^{\\mathrm{even}} R^5$ vanishes only with the neutral singlet $\\Lambda^0$",
  lean: {
    ref: "qou:QOU.StandardModel.HyperchargeZ16.nu_with_singlet",
    validation: "leanok",
  },
  uses: ["prop:odd-rank-exterior-chirality", "prop:levi-grading-fermat-cubic"],
  tags: ["exterior-algebra", "levi-grading", "z16-count", "neutral-singlet"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Promoted from Annex C (`prop:weyl-fermion-count-mod-sixteen`) under bean `qou-axp1` Tranche A4; particle-free modular count on the 16-state even exterior space `Lambda^even R^5` backed by `QOU.StandardModel.HyperchargeZ16.nu_with_singlet` (and companion `nu_without_singlet`, `generations_without_singlet`, `nu_sign_blind`).",
    },
  ],
});
