import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:rank-divisible-by-four",
  title: "Lemma 3.6",
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "False as stated (erratum E3.1, adjudicated by the author 2026-12-04). Its Lean is the statement as printed, kept with `sorry`; the corrected statement is `lemma_3_6_false`; see `rem:erratum-e3-1-lean`." },
  ],
  lean: { ref: "fothleitner2003:FothLeitner2003.RankErratum.lemma_3_6_as_printed" },
  uses: ["rank-of-quatrisson"],
  cites: ["fothleitner2003"],
});
