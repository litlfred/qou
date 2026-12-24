import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nilpotent-jordan-form-over-a-ring",
  title: "The Jordan form of a nilpotent endomorphism over any ring",
  proofs: ["prf:nilpotent-jordan-form-over-a-ring"],
  lean: { ref: "qou:QOU.Springer.nilpotent_classification", validation: "leanok" },
  uses: [],
  cites: ["szigeti2007jordan"],
  tags: ["nilpotent-orbit", "jordan-form", "commutative-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Added under the owner's rule of 2026-12-23 07:17:13Z, \"If a proof is over a field, reprove COMMRING r\". Lean: `HeckeTemperleyLieb/NilpotentOverRing.lean`; the decomposition itself is `exists_model`, the basis form is `exists_jordanBasis`. `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
});
