import { proof } from "../../schema/builders";

export default proof({
  of: "prop:sm-bond-from-colour",
  label: "prf:sm-bond-from-colour",
  title: "Proof of the statement on the $q$ of the bond",
  lean: { ref: "qou:QOU.StandardModel.BondFromColour.bond_from_colour", validation: "leanok" },
  uses: ["prop:sm-bond-from-colour", "prop:sm-isospin-from-strands"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 19:39:55Z, verbatim: \"work where the q in the nuclear bond comes from, and complete lists of terms for masses, binding, alpha decay and the fine-structure constant.\" Epic qou-x2v3." },
  ],
});
