import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-e3-1-lean",
  title: "Erratum E3.1, formalised",
  interprets: "lem:rank-divisible-by-four",
  uses: ["lem:rank-divisible-by-four"],
  lean: { ref: "fothleitner2003:FothLeitner2003.RankErratum.rank_xi_not_dvd_four", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Lean-direct exit 0 with `-DautoImplicit=false -s 65536`; `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  tags: ["erratum", "lean"],
  cites: ["fothleitner2003"],
});
