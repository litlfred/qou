import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-reeb-spectral-dictionary",
  title: "Speculative Reeb-flow and explicit-formula analogies for the Riemann hypothesis",
  interprets: "conj:macroscopic-stability-equivalence",
  uses: [
    "conj:classical-riemann-hypothesis",
    "conj:adelic-critical-line-persistence",
    "conj:macroscopic-stability-equivalence",
    "conj:explicit-formula",
    "thm:hasse-weil-bound",
    "rem:unitary-stability",
  ],
  cites: ["weil1948", "rosen2002"],
  tags: ["riemann-hypothesis", "reeb", "explicit-formula", "dictionary"],
});
