import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:categorical-lichnerowicz",
  label: "rem:categorical-lichnerowicz-dolbeault",
  title: "The Dolbeault reading of the categorical Dirac operator on Bring's surface",
  uses: [
    "prop:categorical-lichnerowicz",
    "def:categorical-dirac-operator",
  ],
  cites: ["huybrechts2005-complex-geometry"],
  tags: ["lichnerowicz", "dolbeault", "brings-surface", "categorical-dirac", "clifford"],
});
