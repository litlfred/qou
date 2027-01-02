import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sm-isospin-from-strands",
  title: "What the three strands give of nuclear isospin",
  tags: ["isospin", "sector", "completeness", "nuclear-bond"],
  proofs: ["prf:sm-isospin-from-strands"],
  lean: { ref: "qou:QOU.StandardModel.IsospinFromStrands.isospin_from_strands", validation: "leanok" },
  uses: ["meqou-standard-model:def:nuclear-isospin", "meqou-standard-model:prop:sm-constituents-complete", "meqou-foundations:prop:sector-independence", "meqou-standard-model:def:standard-model"],
  cites: ["miller-nefkens-slaus1990"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap 2026-12-29 10:04:39Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMNJXSHRC9X2aa8gwBnNEVaa, \"Decide how nuclear isospin fits with the three strands of the Standard Model?\"), option \"Try to derive it from the three\". The weight is derived, the doublet symmetry is excluded as an exact one. Named choice N71 is unchanged. Epic qou-x2v3." },
  ],
});
