import { conjecture } from "../../schema/builders";

/**
 * Coulomb radius law L2, used by the conditional row binding_quartet_cell_law_l2 (owner tap
 * 2026-12-18 15:45Z). Axiomatised as a content-bearing Lean class with no instance. Production's
 * Coulomb cell c = q0^2 is unchanged.
 */
export default conjecture({
  label: "conj:coulomb-radius-law-l2",
  title: "Coulomb radius law L2: a linear skin",
  lean: { ref: "qou:QOU.Nuclear.QuartetK4Share.CoulombRadiusLawL2" },
  uses: ["meqou-standard-model:conj:one-nuclear-density"],
  tags: ["nuclear-binding", "coulomb"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Tracked by bean qou-h1e0. Probe computations/probes/coulomb_alpha_one_radius/ (PREREGISTRATION-c-of-A.md); quartet use in computations/probes/quartet_count_shape/. Choosing H or L2 for production is the owner's decision; neither is wired into production.",
    },
  ],
});
