import { proof } from "../../schema/builders";

export default proof({
  label: "prf:five-term-not-rank-one",
  of: "prop:five-term-not-rank-one",
  title: "Proof: independent solutions from $x \\wedge (1 - x)$",
  lean: { ref: "qou:QOU.FiveTermNotRankOne.not_rank_one", validation: "leanok" },
  uses: ["prop:five-term-not-rank-one"],
  cites: ["bloch2000", "suslin1991"],
});
