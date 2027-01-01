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
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`ball_volume_eq_sites`) | Lean: class `UniformSphereFccCharge` in [`ConditionalRowConjectures.lean`](../../quantum-observable-universe/lean/QOU/Observations/ConditionalRowConjectures.lean). | Lean: class `UniformSphereFccCharge` and theorem `UniformSphereFccCharge.he3` in [`NuclearBindingConjectures.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NuclearBindingConjectures.lean). | A second Lean form of this conjecture (`QOU.Observations.ConditionalRowConjectures`) was moved to the Recycle Bin by the owner's card tap of 2026-12-04 (\"Keep tapped forms, bin the others\")." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-x5zq: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
