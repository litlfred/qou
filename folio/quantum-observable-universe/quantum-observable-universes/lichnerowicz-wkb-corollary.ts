import { remark } from "../../schema/builders";

export default remark({
  label: "rem:lichnerowicz-wkb-corollary",
  interprets: "prop:categorical-lichnerowicz",
  title: "Conditional reduction of the $\\Phi_q$-WKB conjecture by the Lichnerowicz identity",
  tags: ["lichnerowicz", "q-laplacian", "categorical-dirac", "wkb"],
  uses: [
    "prop:categorical-lichnerowicz",
    "conj:categorical-lichnerowicz",
    "def:categorical-instanton",
  ],
});
