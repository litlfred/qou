import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:specht-module-recognition",
  title: "Recognising a Specht module when $n!$ is invertible",
  proofs: ["prf:specht-module-recognition"],
  lean: { ref: "qou:QOU.BraidKnot.SpechtSign.iso_specht_of_signVec_ring", validation: "leanok" },
  uses: [],
  tags: ["specht-module", "symmetric-group", "commutative-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Added under the owner's rule of 2026-12-23 07:17:13Z, \"If a proof is over a field, reprove COMMRING r\". It replaces an argument through complete reducibility over a field of characteristic 0. Lean: `HeckeTemperleyLieb/SpechtRecognition.lean`; the version for free modules is `iso_specht_of_signVec_free`, the one over a field `iso_specht_of_signVec`. `#print axioms` shows only propext, Classical.choice, Quot.sound. The remark on $\\mathbb{Z}$ is not in Lean." },
  ],
});
