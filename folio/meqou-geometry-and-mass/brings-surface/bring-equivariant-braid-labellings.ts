import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-equivariant-braid-labellings",
  renamedFrom: ["conj:bring-equivariant-braid-labellings"],
  lean: { ref: "qou:QOU.BringsSurface.ThirtyStrands.ten_and_thirty" },
  proofs: ["prf:bring-equivariant-braid-labellings"],
  title: "Ten and thirty strands for Bring's surface, from three facts about braids",
  uses: ["meqou-foundations:def:brings-surface", "meqou-foundations:def:braid-group", "prop:bring-braid-labellings-tubes"],
  cites: [
    "garside1969",
    "dehornoy2015",
    "ivanov1992",
    "birman-lubotzky-mccarthy1983",
    "gonzalez-meneses-wiest2004",
    "birman-gebhardt-gonzalez-meneses2007",
  ],
  tags: ["bring-surface", "braid-group", "equivariance"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Was conj:bring-equivariant-braid-labellings (beans qou-7h4w, qou-60sp). The braid facts are named hypotheses (T), (Z), (R) in the statement and in Lean (TorsionAndCentre, ReducesToTubes); the rest is Lean: QOU/BringsSurface/ThirtyStrands.lean, TriangleSubgroups.lean, MathlibExt/TriangleSmallRank.lean. To remove the hypotheses, the three facts would have to be proved in Lean for the braid groups. Audit: docs/audits/2027-01-02-thirty-strands-and-instanton.md." },
    { kind: "status", date: "2026-12-14", body: "Entered as a conjecture on owner instruction 2026-12-14 (\"That seems that we should put the block in conjecturally.\")." },
  ],
});
