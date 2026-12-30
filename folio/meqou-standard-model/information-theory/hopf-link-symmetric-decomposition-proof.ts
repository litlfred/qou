import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hopf-link-symmetric-decomposition",
  title: "Proof of the symmetric decomposition of the Hopf element",
  lean: { ref: "qou:QOU.HopfSymmetric.hopf_symmetric_every_item" },
  uses: ["prop:hopf-link-symmetric-decomposition"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): QOU.HopfSymmetric.hopf_symmetric_decomposition" },
  ],
});
