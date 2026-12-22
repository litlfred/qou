import { proof } from "../../schema/builders";

export default proof({
  label: "prf:feynman-eigenbasis-decomposition",
  title: "Proof of eigenbasis decomposition for the Feynman amplitude",
  uses: ["lem:feynman-eigenbasis-decomposition", "prop:knot-eigenbasis-complete", "prop:quantum-schur-weyl-duality"],
  cites: ["jimbo1986"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved from prose): formal counterpart of the remark is decomposition_proved_part" },
  ],
});
