import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:rank-divisible-by-four",
  title: "Lemma 3.6",
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "False as stated (erratum E3.1, adjudicated by the author 2026-12-04). The refutation is `fothleitner2003:FothLeitner2003.RankErratum.rank_xi_not_dvd_four`; see `rem:erratum-e3-1-lean`." },
  ],
  uses: ["rank-of-quatrisson"],
  cites: ["fothleitner2003"],
});
