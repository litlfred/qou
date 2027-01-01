import { remark } from "../../schema/builders";

export default remark({
  label: "rem:color-confinement-observation",
  title:
    "Color confinement as $q$-chromaticity: the Feynman negativity constraint",
  interprets: "meqou-standard-model:rem:q-chromaticity",
  tags: [
    "color",
    "confinement",
    "chromaticity",
    "observation",
    "QCD",
    "skein",
    "negativity",
  ],
  uses: ["meqou-standard-model:rem:q-chromaticity", "meqou-standard-model:prop:em-coupling-projection"],
  cites: ["feynman1963"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-8 integration of PR #21967 (QOU.MassTheory.DISBjorkenGLSAndCallanGrossSumRuleBridge; " +
        "witness dis-bjorken-gls-and-callan-gross.witness.json): Callan-Gross F_2 = 2 x F_1, " +
        "4-loop Bjorken (-0.10/+0.20 sigma), 4-loop GLS N_c = 3 (-0.32 sigma, ruling out N_c = 2, 4 " +
        "at 10 sigma), JLab MARATHON 3/7 (-0.71 sigma), and pion-cloud P_L matching NMC Gottfried " +
        "(-0.41 sigma) and E866 (-0.76 sigma).",
    },
  ],
});
