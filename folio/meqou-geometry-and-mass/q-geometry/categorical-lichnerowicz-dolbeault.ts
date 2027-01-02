import { remark } from "../../schema/builders";

export default remark({
  interprets: "rem:categorical-lichnerowicz-reduction",
  label: "rem:categorical-lichnerowicz-dolbeault",
  title: "The Dolbeault reading of the categorical Dirac operator on Bring's surface",
  uses: [
    "meqou-foundations:prop:module-connection-twist",
    "rem:categorical-lichnerowicz-reduction",
    "meqou-foundations:def:categorical-dirac-operator",
    "prop:dolbeault-reading-square",
    "prop:twisted-dolbeault-square",
  ],
  cites: ["huybrechts2005-complex-geometry"],
  tags: ["lichnerowicz", "dolbeault", "brings-surface", "categorical-dirac", "clifford"],
});
