import { proof } from "../../schema/builders";

export default proof({
  label: "prf:confinement-lp",
  title: "Proof of what the confinement linear program decides",
  uses: ["prop:confinement-lp", "meqou-geometry-and-mass:prop:frobenius-gram-matrix", "meqou-foundations:def:hecke-normal-form"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"the Lean proof checks each one as such\" (each polynomial identity is checked in Lean)." },
  ],
});
