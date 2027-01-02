import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:force-carrier-bring-uniqueness",
  title:
    "$(T_{2,9}, T_{3,5})$ is the unique pair of genus-$4$ torus knots",
  lean: {
    ref: "qou:QOU.BraidKnotOctonion.ForceCarrier.force_carrier_bring_every_item",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:prop:torus-knot-generators", "meqou-geometry-and-mass:lem:bring-map-euler-characteristic"],
  tags: [
    "force-carrier",
    "torus-knot",
    "genus-4",
    "brings-surface",
    "uniqueness",
    "number-theoretic",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BraidKnotOctonion.ForceCarrier.force_carrier_bring_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21264." },
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02, relayed by the swarm manager: \"Call T(2,9) and T(3,5) together 'the genus-four pair' instead of 'the force-carrier pair', on about 25 pages?\" \"Yes, genus-four pair (Recommended)\". The label and the Lean name keep the old word so that no reference breaks. Texts and reasons: docs/audits/2027-01-02-weak-vertex-repairs-and-genus-four-pair.md." },
  ],
});
