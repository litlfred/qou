import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Observations.MirrorConjugation.mirror_conjugation_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21214." },
    {
      kind: "status",
      date: "2026-12-15",
      body: "Restated at the owner's choice of option A, \"Restate on the unit circle\", on the card \"What should replace the false complex-chirality phase law?\" (tap 17:28:39Z 2026-12-15, thread \"Define and report the T3 braid conjectures\", issue #14939). The audited-false phase law, the O(θ²) estimate and their vacuous Lean are in fsh-guts at retired-blocks/t3-braid-pullback-2026-12-15. Lean: `eval_invert_unit_circle`, `mirror_same_modulus` (sorry-free; axioms propext, Classical.choice, Quot.sound). The mirror-equals-bar step is a hypothesis: it needs a bar-invariant trace normalisation. Dependent blocks cp-violation-spectral-form, cp-violation-evidence and trefoil-vortex-chirality-flip still read the old U(1)-rotation picture; this is recorded in the T3 report as a follow-up.",
    },
  ],
  label: "prop:mirror-conjugation-unit-circle",
  renamedFrom: ["conj:complex-chirality-rotation"],
  title: "On the unit circle, the mirror is complex conjugation",
  lean: {
    ref: "qou:QOU.Observations.MirrorConjugation.mirror_conjugation_every_item",
  },
  proofs: ["prf:mirror-conjugation-unit-circle"],
  uses: [
    "meqou-geometry-and-mass:prop:laurent-mirror-conjugation-unit-circle", "meqou-foundations:rem:complex-aether-interpretation",
    "rem:chirality-trefoil-electron-positron",
    "meqou-standard-model:def:antiparticle",
  ],
  tags: ["complex-q", "chirality", "CPT", "phase", "mirror", "bar-involution"],
});
