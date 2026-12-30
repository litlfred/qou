import { proof } from "../../schema/builders";

export default proof({
  label: "prf:schur-weyl-eightfold",
  of: "prop:schur-weyl-eightfold",
  title: "Proof of the eightfold-way multiplets via quantum Schur--Weyl duality",
  uses: ["prop:schur-weyl-eightfold", "meqou-foundations:prop:quantum-schur-weyl-duality", "meqou-foundations:prop:weyl-module-dimension", "meqou-foundations:prop:a2-from-three-strands"],
  lean: { ref: "qou:QOU.SchurWeyl.QuantumGL.eightfold_channels" },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "(Superseded 2026-12-23.) Relocated from the block prose by the jargon/voice drain (2026-12-14): cited; its Lean statement is pending." },
  ],
});
