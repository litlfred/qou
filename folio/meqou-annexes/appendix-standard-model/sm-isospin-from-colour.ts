import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sm-isospin-from-colour",
  title: "Isospin from colour, and the $q$ of the nuclear bond",
  tags: ["isospin", "colour", "nuclear-bond", "temperley-lieb"],
  proofs: ["prf:sm-isospin-from-colour"],
  lean: { ref: "qou:QOU.StandardModel.IsospinFromColour.isospin_from_colour", validation: "leanok" },
  uses: ["prop:sm-isospin-from-strands", "meqou-standard-model:def:nuclear-isospin"],
  cites: ["miller-nefkens-slaus1990"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 13:37Z, verbatim: \"Does phys have hints on isospin....\". Page approved by the owner card tap 14:39:11Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM7qiyu2KETVZMrtaxMQimyX), option \"Write it up and open it\". Named choice N71 is unchanged. Epic qou-x2v3." },
  ],
});
