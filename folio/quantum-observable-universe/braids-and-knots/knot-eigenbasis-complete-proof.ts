import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-eigenbasis-complete",
  title: "Proof of Completeness of the knot-type eigenbasis",
  of: "prop:knot-eigenbasis-complete",
  uses: ["prop:knot-eigenbasis-complete", "prop:quantum-schur-weyl-duality"],
  cites: ["jimbo1986", "wenzl1988"],
  lean: { ref: "qou:QOU.SchurWeyl.QuantumGL.tensor_tower_decomposition", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Until 2026-12-22 the general case was cited and Lean checked $n = 2$ only." },
  ],
});
