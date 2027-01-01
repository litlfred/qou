import { definition } from "../../schema/builders";

export default definition({
  label: "def:coulomb-radius-law-h",
  renamedFrom: ["conj:coulomb-radius-law-h"],
  title: "Coulomb radius law H: one density, read by its second moment",
  lean: { ref: "qou:QOU.Nuclear.QuartetK4Share.CoulombRadiusLawH" },
  uses: ["prop:folded-density-radius-law"],
  tags: ["nuclear-binding", "coulomb"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a choice of the model becomes a definition, and the accuracy rows that rest on it are Selected (rule of 2026-12-10). Kind conjecture -> definition; no number changed. Its form is no longer part of the choice: `prop:folded-density-radius-law` derives it from folding with one profile. What is chosen is the packing value of the core and the value at A = 3. Bean qou-h1e0. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-density/`." },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Tracked by bean qou-h1e0 (and qou-fcct). Probe computations/probes/one_radius_law/; quartet use in computations/probes/quartet_count_shape/ (PREREGISTRATION-law-h.md, commit 3c6eae516b). Choosing H or L2 for production is the owner's decision; neither is wired into production.",
    },
  ],
});
