import { remark } from "../../schema/builders";

export default remark({
  label: "rem:lichnerowicz-wkb-corollary",
  interprets: "rem:categorical-lichnerowicz-reduction",
  title: "Conditional reduction of the $\\Phi_q$-WKB conjecture by the Lichnerowicz identity",
  tags: ["lichnerowicz", "q-laplacian", "categorical-dirac", "wkb"],
  uses: [
    "rem:categorical-lichnerowicz-reduction",
    "conj:categorical-lichnerowicz",
    "meqou-foundations:def:categorical-instanton",
  ],
});
