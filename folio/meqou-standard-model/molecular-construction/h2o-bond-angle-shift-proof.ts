import { proof } from "../../schema/builders";

export default proof({
  label: "prf:h2o-bond-angle-shift",
  title: "Proof of Bent angle as a quadratic-well shift",
  lean: { ref: "qou:QOU.Molecular.bond_angle_every_item" },
  uses: [
    "prop:h2o-bond-angle-shift",
    "prop:tetrahedral-hbond-directions",
    "def:h2o-molecular-braid",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Lean sibling proves this inequality over $\\mathbb{R}$." },
  ],
});
