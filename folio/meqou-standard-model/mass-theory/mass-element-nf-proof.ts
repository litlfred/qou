import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mass-element-nf",
  title: "Proof of the normal form of the transient Hecke mass element",
  uses: ["prop:mass-element-nf", "def:hecke-mass-element", "meqou-foundations:prop:descent-eigenspaces", "meqou-foundations:prop:hecke-standard-basis"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "The basis theorem for T_w is linked to prop:hecke-standard-basis, which proves it, instead of cited.",
    },
  ],
});
