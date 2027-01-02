import { definition } from "../../schema/builders";

export default definition({
  label: "def:uniform-sphere-fcc-charge",
  renamedFrom: ["conj:uniform-sphere-fcc-charge"],
  title: "Uniform-sphere charge on the FCC cell volume",
  lean: { ref: "qou:QOU.Nuclear.NuclearBindingConjectures.UniformSphereFccCharge" },
  tags: ["coulomb", "nuclear-radius", "fcc"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a choice of the model becomes a definition, and the accuracy rows that rest on it are Selected (rule of 2026-12-10). Kind conjecture -> definition; no number changed. The Lean class is kept as the formal statement of the choice. That it differs from every placement on sites for A <= 10 is `prop:uniform-ball-against-separated-charges`. The previous text, which stated the same model twice, is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-coulomb-lattice/`." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`ball_volume_eq_sites`) | Lean: class `UniformSphereFccCharge` in [`ConditionalRowConjectures.lean`](../../quantum-observable-universe/lean/QOU/Observations/ConditionalRowConjectures.lean). | Lean: class `UniformSphereFccCharge` and theorem `UniformSphereFccCharge.he3` in [`NuclearBindingConjectures.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NuclearBindingConjectures.lean). | A second Lean form of this conjecture (`QOU.Observations.ConditionalRowConjectures`) was moved to the Recycle Bin by the owner's card tap of 2026-12-04 (\"Keep tapped forms, bin the others\")." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-x5zq: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
