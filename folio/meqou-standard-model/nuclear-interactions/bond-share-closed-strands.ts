import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bond-share-closed-strands",
  title: "The share of one bond on closed strands depends only on their number, and is one half for four",
  lean: {
    ref: "qou:BraidKnotOctonion.CupCapTrace.bond_share_closed_strands",
    validation: "leanok",
  },
  uses: [],
  cites: ["temperley-lieb1971", "jones1983", "kauffman1987"],
  tags: ["nuclear-binding", "temperley-lieb"],
  proofs: ["prf:bond-share-closed-strands"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 20:43:24Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM2FAhwwGx8bUpehhKPfvTBn), option \"Also rewrite the bond-share page\" on \"Open a math PR with the bond share 1/2 result?\". The ranks of the two modules are hypotheses in the Lean; an explicit cup and cap for four strands is `four_strands`. Audit: `docs/audits/2027-01-01-bond-choices-cut.md`." },
  ],
});
