import { proof } from "../../schema/builders";

export default proof({
  label: "prf:schur-weyl-eightfold",
  title: "Proof of the eightfold-way multiplets via quantum Schur--Weyl duality",
  uses: ["prop:schur-weyl-eightfold", "prop:quantum-schur-weyl-duality", "prop:a2-from-three-strands"],
  cites: ["jimbo1986"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): cited; its Lean statement is pending." },
  ],
});
