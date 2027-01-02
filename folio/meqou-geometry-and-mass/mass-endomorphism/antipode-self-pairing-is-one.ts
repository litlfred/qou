import { remark } from "../../schema/builders";

export default remark({
  label: "rem:antipode-self-pairing-is-one",
  title:
    "The Frobenius self-pairing $\\tau(\\beta\\beta^{\\ast})/\\tau(1)$ with the antipode is $1$ for every braid",
  lean: {
    ref: "qou:QOU.BraidKnot.ChiralitySelfPairing.selfPairing_inverse",
    validation: "leanok",
  },
  uses: ["prop:chirality-self-pairing-values"],
  cites: ["jones1987"],
  tags: ["chirality", "frobenius", "self-pairing", "antipode"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "New remark holding the text def:frobenius-self-pairing-chirality carried before the chirality factor was redefined as the ribbon-framed writhe factor (owner card tap 2027-01-01 17:48Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM7cFfwrkMxCi6eSjW7UDVtt, option verbatim \"Redefine as the ribbon factor\"). The sibling `antipode-self-pairing-is-one.lean` is the old generic `frobenius-self-pairing-chirality.lean`, with its definition renamed from `chiralityFactor` to `antipodeSelfPairing`; the value 1 is `selfPairing_inverse` (prop:chirality-self-pairing-values item 1).",
    },
  ],
});
