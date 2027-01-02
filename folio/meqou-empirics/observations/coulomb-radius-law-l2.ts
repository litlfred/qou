import { definition } from "../../schema/builders";

export default definition({
  label: "def:coulomb-radius-law-l2",
  renamedFrom: ["conj:coulomb-radius-law-l2"],
  title: "Coulomb radius law L2: a linear skin",
  lean: { ref: "qou:QOU.Nuclear.QuartetK4Share.CoulombRadiusLawL2" },
  uses: ["def:coulomb-radius-law-h", "prop:folded-density-radius-law"],
  tags: ["nuclear-binding", "coulomb"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a choice of the model becomes a definition, and the accuracy rows that rest on it are Selected (rule of 2026-12-10). Kind conjecture -> definition; no number changed. Corrected: the former text called the law the first-order form of law H in the skin. It is not: law H has no term of order A^(-1/3), and the two agree at no more than one mass number (`prop:folded-density-radius-law`). Bean qou-h1e0. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-density/`." },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Tracked by bean qou-h1e0. Probe computations/probes/coulomb_alpha_one_radius/ (PREREGISTRATION-c-of-A.md); quartet use in computations/probes/quartet_count_shape/. Choosing H or L2 for production is the owner's decision; neither is wired into production.",
    },
  ],
});
