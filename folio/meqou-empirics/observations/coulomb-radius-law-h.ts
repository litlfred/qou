import { conjecture } from "../../schema/builders";

/**
 * Coulomb radius law H, used by the conditional row binding_quartet_cell_law_h (owner tap
 * 2026-12-18 15:45Z). Axiomatised as a content-bearing Lean class with no instance. Production's
 * Coulomb cell c = q0^2 is unchanged.
 */
export default conjecture({
  label: "conj:coulomb-radius-law-h",
  title: "Coulomb radius law H: one density, read by its second moment",
  lean: { ref: "qou:QOU.Nuclear.QuartetK4Share.CoulombRadiusLawH" },
  uses: ["meqou-standard-model:conj:one-nuclear-density"],
  tags: ["nuclear-binding", "coulomb"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Tracked by bean qou-h1e0 (and qou-fcct). Probe computations/probes/one_radius_law/; quartet use in computations/probes/quartet_count_shape/ (PREREGISTRATION-law-h.md, commit 3c6eae516b). Choosing H or L2 for production is the owner's decision; neither is wired into production.",
    },
  ],
});
