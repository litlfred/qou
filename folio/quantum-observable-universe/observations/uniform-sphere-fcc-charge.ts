import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Stated 2026-12-04 (thread "Test the nuclear binding conjectures"); it was listed as
 * "not yet stated as a conjecture". Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:uniform-sphere-fcc-charge",
  title: "Uniform-sphere charge on the FCC cell volume",
  lean: { ref: "qou:QOU.Nuclear.NuclearBindingConjectures.UniformSphereFccCharge" },
  tags: ["coulomb", "nuclear-radius", "fcc"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-x5zq: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
