import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quark-crossing-mixed-degeneracy",
  title: "Mixed eigenvalues of a product of two Hecke crossings coincide exactly for equal strand parameters, and then both are minus one",
  lean: { ref: "qou:QOU.StandardModel.JointVolumeCartanF8Bridge.quark_mixed_degeneracy_iff_eq" },
  uses: ["prop:fermi-pair-wedge"],
  tags: ["quark", "braiding", "hecke-algebra", "eigenvalues"],
  proofs: ["prf:quark-crossing-mixed-degeneracy"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster L part 2). Covers JointVolumeCartanF8Bridge. Any commutative ring with the two inverse relations; strictly ordered for parts 3 and 4. Sorry-free, no measured value." },
  ],
});
