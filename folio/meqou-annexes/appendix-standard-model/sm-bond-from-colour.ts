import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sm-bond-from-colour",
  title: "The $q$ of the nuclear bond from the $q$ of colour",
  tags: ["isospin", "colour", "nuclear-bond", "skew-howe-duality", "exterior-algebra"],
  proofs: ["prf:sm-bond-from-colour"],
  lean: { ref: "qou:QOU.SkewHowe.BondFromColour.bond_from_colour", validation: "leanok" },
  uses: ["prop:sm-isospin-from-strands", "prop:sm-isospin-from-colour", "meqou-foundations:prop:quantum-skew-howe-duality", "meqou-standard-model:def:nuclear-isospin"],
  cites: ["cautis-kamnitzer-morrison2014", "kleinkreisler1996"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 19:39:55Z, verbatim: \"work where the q in the nuclear bond comes from, and complete lists of terms for masses, binding, alpha decay and the fine-structure constant.\" Named choice N71 is unchanged. Epic qou-x2v3." },
  ],
});
