import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rank-divisible-by-four-withdrawn",
  title: "Lemma 3.6 (withdrawn)",
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "False as stated (erratum E3.1, adjudicated by the author 2026-12-04). Retired from a lemma to a remark on the owner's 2026-12-12 ruling. The counterexample is `lemma_3_6_false`; see `rem:erratum-e3-1-lean`." },
  ],
  lean: { ref: "fothleitner2003:FothLeitner2003.RankErratum.lemma_3_6_false", validation: "leanok" },
  uses: ["rank-of-quatrisson"],
  cites: ["fothleitner2003"],
});
