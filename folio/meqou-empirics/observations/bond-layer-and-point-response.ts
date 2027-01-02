import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bond-layer-and-point-response",
  title: "The response summed over a layer of the lattice",
  lean: { ref: "qou:QOU.PreTranscription.T2BondWallResponse.bond_layer_response" },
  uses: ["prop:bond-fall-off-along-a-line", "conj:folded-yukawa-shell-term"],
  proofs: ["prf:bond-layer-and-point-response"],
  tags: ["nuclear-binding", "shell-structure", "fcc", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Owner card tap 2026-12-27 21:02:52Z, option \"Add proof and wording\" on \"Add the one-operator proof and update row F37?\". Issue #21006. Not in Lean: that the point response tends to e^(-r/a)/r at long distance, and the plane integral of that kernel; both are classical. Not proved: that a bond is a response of this operator, or that it reads a whole layer. No number changes." },
  ],
});
